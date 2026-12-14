{-# LANGUAGE DataKinds #-}
{-# LANGUAGE DeriveAnyClass #-}
{-# LANGUAGE DeriveGeneric #-}
{-# LANGUAGE NoImplicitPrelude #-}

module Component.NTTAxis (topEntity) where

import Clash.Prelude

import Component.NTT
  ( datapath
  )

import Component.NTTCoeffController
  ( IssueIndex
  , CoeffControl(..)
  , makeCoeffControl
  )

import Component.NTTCoeffMem
  ( PhysicalAddress(..)
  , ReadAddresses
  , ReadResults
  , WriteCommands
  , initialAddress
  , nextBase
  , physicalRamIndex
  , physicalRow
  )

import Component.NTTCore
  ( Coeff
  )

-- Controller state
data Phase
  = Receive
  | Discard
  | Issue
  | Drain
  | Prime
  | Send
  deriving (Generic, NFDataX, Eq)

data State = State
  { phase    :: Phase
  , position :: Index 256
  , stage    :: Index 8
  , issue    :: IssueIndex
  , base     :: Unsigned 6
  }
  deriving (Generic, NFDataX)

initial :: State
initial =
  State Receive 0 0 0 0

-- Controller transition
step
  :: State
  -> Bool
  -> Bool
  -> Bool
  -> Bool
  -> State

step s accepted lastIn finished sent =
  case phase s of

    -- Receive AXI coefficients
    Receive
      | accepted && lastIn && final ->
          initial {phase = Issue}
      | accepted && lastIn ->
          initial
      | accepted && final ->
          initial {phase = Discard}
      | accepted ->
          s {position = position s + 1}
    -- Recover malformed packets
    Discard
      | accepted && lastIn ->
          initial
    -- Issue butterfly operations
    Issue
      | issue s == maxBound ->
          s
            { phase = Drain
            , issue = 0
            }
      | otherwise ->
          s {issue = issue s + 1}
    -- Drain pipeline
    Drain
      | finished && stage s == maxBound ->
          s
            { phase = Prime
            , base = nextBase (base s)
            }

      | finished ->
          s
            { phase = Issue
            , base = nextBase (base s)
            , stage = stage s + 1
            }
    -- First synchronous memory read
    Prime ->
      s {phase = Send}
    -- AXI output
    Send
      | sent && final ->
          initial
      | sent ->
          s {position = position s + 1}
    _ ->
      s
  where
    final =
      position s == maxBound

-- Direct AXI input to coefficient memory
loadBeat
  :: State
  -> Bool
  -> BitVector 32
  -> Maybe WriteCommands

loadBeat s accepted word
  | phase s == Receive && accepted =
      Just
        (replace
          (physicalRamIndex addr)
          (Just (addressRow addr, value))
          (repeat Nothing))
  | otherwise =
      Nothing
  where
    addr =
      initialAddress (position s)
    value =
      unpack (slice d22 d0 word)

-- Coefficient memory read address generation
readRows
  :: State
  -> Bool
  -> CoeffControl
  -> ReadAddresses

readRows s sent control
  | phase s == Prime || phase s == Send =
      repeat
        (physicalRow
          (base s)
          (fromIntegral
            (addressRow
              (initialAddress target))))
  | otherwise =
      ccReadAddresses control
  where
    target
      | sent && position s /= maxBound =
          position s + 1
      | otherwise =
          position s

-- Select output coefficient
selectResult
  :: State
  -> ReadResults
  -> BitVector 32
selectResult s values =
  zeroExtend (pack value)
  where
    value :: Coeff
    value =
      values !!
        physicalRamIndex
          (initialAddress (position s))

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
    -- State register
    state =
      withClockResetEnable clk rst enableGen
        (register initial next)
    next =
      step
        <$> state
        <*> accepted
        <*> inLast
        <*> finished
        <*> sent
    -- AXI input handshake
    receiving s =
      phase s == Receive || phase s == Discard
    inReady =
      (&&) <$> resetN <*> (receiving <$> state)
    accepted =
      (&&) <$> inValid <*> inReady
    -- NTT coefficient controller
    control s =
      makeCoeffControl
        (phase s == Issue)
        (stage s)
        (base s)
        (issue s)
    commands =
      control <$> state
    -- Memory read and write
    reads =
      readRows
        <$> state
        <*> sent
        <*> commands
    writes =
      loadBeat
        <$> state
        <*> accepted
        <*> inData
    -- Shared computation datapath
    (finished, values) =
      withClockResetEnable clk rst enableGen
        (datapath commands reads writes)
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
      selectResult <$> state <*> values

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