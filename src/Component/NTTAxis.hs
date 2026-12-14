{-# LANGUAGE DataKinds #-}
{-# LANGUAGE DeriveAnyClass #-}
{-# LANGUAGE DeriveGeneric #-}
{-# LANGUAGE NoImplicitPrelude #-}

module Component.NTTAxis (topEntity) where

import Clash.Explicit.Prelude
import Component.NTTCore (Coeff)
import qualified Component.NTT as NTT

type Poly = Vec 256 Coeff

-- AXI4-Stream controller
data Phase
  = Receive
  | Launch
  | Compute
  | Send
  | Discard
  deriving (Generic, NFDataX, Eq)

data State = State
  { phase      :: Phase
  , position   :: Index 256
  , polynomial :: Poly
  }
  deriving (Generic, NFDataX)

initial :: State
initial =
  State Receive 0 (repeat 0)

-- State transition
step
  :: State
  -> BitVector 32
  -> Bool
  -> Bool
  -> Bool
  -> Bool
  -> State
step s word accepted lastIn done sent =
  case phase s of

    Receive
      | accepted && lastIn && final ->
          State Launch 0 updated

      | accepted && lastIn ->
          s {position = 0}

      | accepted && final ->
          s {phase = Discard, position = 0}

      | accepted ->
          State Receive (i + 1) updated

    Discard
      | accepted && lastIn ->
          s {phase = Receive}

    Launch ->
      s {phase = Compute}

    Compute
      | done ->
          s {phase = Send}

    Send
      | sent && final ->
          s {phase = Receive, position = 0}

      | sent ->
          s {position = i + 1}

    _ -> s

  where
    i = position s

    final = i == maxBound

    updated =
      replace i
        (unpack (slice d22 d0 word))
        (polynomial s)

-- AXI4-Stream top entity
topEntity
  :: Clock System
  -> Signal System Bool
  -> Signal System (BitVector 32)
  -> Signal System Bool
  -> Signal System Bool
  -> Signal System Bool
  -> ( Signal System Bool
     , Signal System (BitVector 32)
     , Signal System Bool
     , Signal System Bool
     )

topEntity clk resetN inData inValid inLast outReady =
  (inReady, outData, outValid, outLast)

  where
    rst =
      unsafeFromActiveLow resetN

    -- Controller state register

    state =
      register clk rst enableGen initial next

    next =
      step
        <$> state
        <*> inData
        <*> accepted
        <*> inLast
        <*> done
        <*> sent

    -- AXI input handshake

    receiving s =
      phase s == Receive || phase s == Discard

    inReady =
      (&&) <$> resetN <*> (receiving <$> state)

    accepted =
      (&&) <$> inValid <*> inReady

    -- NTT execution

    launch =
      ((== Launch) . phase) <$> state

    (done, result) =
      NTT.topEntity
        clk
        rst
        enableGen
        launch
        (polynomial <$> state)

    -- AXI output handshake

    outValid =
      (&&)
        <$> resetN
        <*> (((== Send) . phase) <$> state)

    sent =
      (&&) <$> outValid <*> outReady

    outLast =
      (&&)
        <$> outValid
        <*> (((== maxBound) . position) <$> state)

    outData =
      (zeroExtend . pack)
        <$> ((!!) <$> result <*> (position <$> state))

-- HDL synthesis annotation
{-# ANN topEntity
  (Synthesize
    { t_name = "NTT256Axis"

    , t_inputs =
        [ PortName "aclk"
        , PortName "aresetn"
        , PortName "s_axis_tdata"
        , PortName "s_axis_tvalid"
        , PortName "s_axis_tlast"
        , PortName "m_axis_tready"
        ]

    , t_output = PortProduct ""
        [ PortName "s_axis_tready"
        , PortName "m_axis_tdata"
        , PortName "m_axis_tvalid"
        , PortName "m_axis_tlast"
        ]
    }) #-}