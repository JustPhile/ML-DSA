{-# LANGUAGE DataKinds #-}

module Main (main) where

import Clash.Prelude
  ( Vec, Signal, System, bundle, clockGen, enableGen, fromList
  , resetGen, sampleN, toList
  )

import qualified Clash.Sized.Vector as Vec
import qualified Component.NTT as DUT
import qualified Component.NTTAxis as Axis
import Component.NTTCore (Coeff)
import qualified Component.NTTConstants as Constants

import Control.Monad (unless)
import Data.List (find)
import qualified Data.Vector as V
import qualified MLDSA.NTT as Ref
import System.Environment (getArgs)
import System.Exit (die)

type Poly = Vec 256 Coeff

-- ============================================================
-- Configuration
-- ============================================================

startCycle, maxCycles :: Int
startCycle = 3
maxCycles = 2048

input :: Poly
input =
  Vec.unsafeFromList [0 .. 255]

-- ============================================================
-- Software reference
-- ============================================================

expected :: V.Vector Integer
expected =
  Ref.ntt
    8380417
    zetas
    (V.fromList [0 .. 255])

  where
    zetas =
      V.fromList
        [ toInteger (DUT.montgomeryMul z 1)
        | z <- toList Constants.zetasMont
        ]

-- ============================================================
-- Original NTT simulation
-- ============================================================

outputs :: [(Bool, Poly)]
outputs =
  sampleN (startCycle + maxCycles + 1) output

  where
    start =
      fromList
        (replicate startCycle False
          ++ [True]
          ++ repeat False)

    (done, result) =
      DUT.topEntity
        clockGen
        resetGen
        enableGen
        start
        (pure input)

    output :: Signal System (Bool, Poly)
    output =
      bundle (done, result)

coreCycles :: IO ()
coreCycles =
  case find (fst . snd) (zip [0 :: Int ..] outputs) of

    Nothing ->
      die "NTT cycle benchmark: done timed out"

    Just (doneCycle, (_, result))
      | doneCycle <= startCycle ->
          die "NTT cycle benchmark: invalid done"

      | actual /= expected ->
          die "NTT cycle benchmark: incorrect result"

      | otherwise ->
          putStrLn
            ("NTT_CYCLES="
              ++ show (doneCycle - startCycle))

      where
        actual =
          V.fromList
            (map toInteger (toList result))

-- ============================================================
-- AXI4-Stream NTT simulation
-- ============================================================

axisCycles :: IO ()
axisCycles = do

  let resetN =
        fromList (False : False : repeat True)

      indices :: [Int]
      indices =
        replicate startCycle (-1)
          ++ scanl advance 0 (drop startCycle samples)

      advance i (ready, _, _, _) =
        if ready && i < 256
          then i + 1
          else i

      valid i =
        i >= 0 && i < 256

      (readyIn, word, validOut, lastOut) =
        Axis.topEntity
          clockGen
          resetN
          (fromList
            [ if valid i then fromIntegral i else 0
            | i <- indices
            ])
          (fromList (map valid indices))
          (fromList (map (== 255) indices))
          (pure True)

      samples =
        sampleN 4096
          (bundle (readyIn, word, validOut, lastOut))

      inputs =
        [ t
        | (t, i, (True, _, _, _)) <-
            zip3 [0 :: Int ..] indices samples
        , valid i
        ]

      outputsAccepted =
        [ (t, toInteger d, l)
        | (t, (_, d, True, l)) <-
            zip [0 :: Int ..] samples
        ]

      beats =
        [ (d, l)
        | (_, d, l) <- outputsAccepted
        ]

      expectedBeats =
        zip
          (V.toList expected)
          (replicate 255 False ++ [True])

  unless
    (length inputs == 256 && beats == expectedBeats)
    (die "NTTAxis: timeout, incorrect result, transfer count or TLAST")

  let (end, _, _) =
        last outputsAccepted

  putStrLn
    ("NTT_CYCLES="
      ++ show (end - head inputs + 1))

-- ============================================================
-- Entry point
-- ============================================================

main :: IO ()
main = do
  args <- getArgs

  case args of
    [] ->
      coreCycles

    ["--axis"] ->
      axisCycles

    _ ->
      die "usage: ntt-cycles [--axis]"