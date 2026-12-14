{-# LANGUAGE OverloadedStrings #-}

-- | Failure-driven iteration (DL-0046): the append-only iteration ledger, the
-- rerun plan and readiness. Readiness mirrors the gate's own aggregate over each
-- unit's latest outcome and licenses one full run; the verifier judges that run.
-- Nothing here mints evidence or reads a receipt.
module Amoebius.Validation.Runner.Iteration
  ( UnitKind (..)
  , renderUnitKind
  , UnitOutcome (..)
  , renderUnitOutcome
  , UnitRecord (..)
  , renderUnitRecords
  , parseUnitRecords
  , latestRecords
  , SelectedUnit (..)
  , ReadinessPolicy (..)
  , RerunPlan (..)
  , planRerun
  , readyForGate
  ) where

import Data.Char (isUpper, toLower)
import Data.List (nub)
import Data.Map.Strict (Map)
import Data.Map.Strict qualified as Map
import Data.Text (Text)
import Data.Text qualified as Text

data UnitKind = LegacyUnit | ControlUnit | MutantUnit | CleanUnit | BinaryUnit | SpineUnit
  deriving (Bounded, Enum, Eq, Ord, Show)

renderUnitKind :: UnitKind -> Text
renderUnitKind = Text.toLower . Text.dropEnd (Text.length "Unit") . Text.pack . show

data UnitOutcome = UnitGreen | UnitKilled | UnitSurvived | UnitStillbornAtLocus | UnitStillbornOffLocus | UnitRed | UnitErrored
  deriving (Bounded, Enum, Eq, Ord, Show)

renderUnitOutcome :: UnitOutcome -> Text
renderUnitOutcome = Text.drop 1 . Text.concatMap dashed . Text.drop (Text.length "Unit") . Text.pack . show
 where dashed c = if isUpper c then Text.pack ['-', toLower c] else Text.singleton c

-- | One observation of one unit. The ledger is append-only; the latest row for a
-- key wins.
data UnitRecord = UnitRecord
  { recordKey :: Text
  , recordKind :: UnitKind
  , recordStage :: Text
  , recordOutcome :: UnitOutcome
  , recordDetail :: Text
  , recordMode :: Text
  , recordSource :: Text
  , recordRun :: Text
  }
  deriving (Eq, Show)

renderUnitRecords :: [UnitRecord] -> Text
renderUnitRecords records = Text.unlines (map row records)
 where
  row record = Text.intercalate "\t" ["unit.v1", recordKey record, renderUnitKind (recordKind record), recordStage record, renderUnitOutcome (recordOutcome record), clean (recordDetail record), recordMode record, recordSource record, recordRun record]
  clean = Text.map (\c -> if c == '\t' || c == '\n' then ' ' else c)

parseUnitRecords :: Text -> Either Text [UnitRecord]
parseUnitRecords contents = traverse parse (filter (not . Text.null) (Text.lines contents))
 where
  parse line = case Text.splitOn "\t" line of
    ["unit.v1", key, kind, stage, outcome, detail, mode, source, run]
      | not (Text.null key), Just k <- lookup kind [(renderUnitKind v, v) | v <- [minBound .. maxBound]], Just o <- lookup outcome [(renderUnitOutcome v, v) | v <- [minBound .. maxBound]] ->
          Right (UnitRecord key k stage o detail mode source run)
    _ -> Left ("IterationLedgerRowMalformed: " <> line)

latestRecords :: [UnitRecord] -> Map Text UnitRecord
latestRecords records = Map.fromList [(recordKey record, record) | record <- records]

-- | A unit of the current selection, with the stage module a mutant belongs to.
data SelectedUnit = SelectedUnit
  { selectedKey :: Text
  , selectedKind :: UnitKind
  , selectedStage :: Text
  }
  deriving (Eq, Show)

-- | The gate's own matrix thresholds.
data ReadinessPolicy = ReadinessPolicy
  { policyKillRatio :: Rational
  , policyStages :: [Text]
  }
  deriving (Eq, Show)

data RerunPlan = RerunPlan
  { planFailed :: [Text]
  , planUnreached :: [Text]
  , planSuperseded :: [Text]
  }
  deriving (Eq, Show)

-- | Failed units are red, errored, refused off their locus, or the survivors that
-- leave a stage without a kill or the matrix below its ratio. Unreached units are
-- selected units with no recorded outcome. Superseded records name no selected unit.
planRerun :: ReadinessPolicy -> [SelectedUnit] -> Map Text UnitRecord -> RerunPlan
planRerun policy selection records = RerunPlan (nub (direct <> aggregate)) unreached superseded
 where
  recorded = [(unit, record) | unit <- selection, Just record <- [Map.lookup (selectedKey unit) records]]
  unreached = [selectedKey unit | unit <- selection, Map.notMember (selectedKey unit) records]
  superseded = [key | key <- Map.keys records, key `notElem` map selectedKey selection]
  direct = [selectedKey unit | (unit, record) <- recorded, recordOutcome record `elem` [UnitRed, UnitErrored, UnitStillbornOffLocus]]
  mutants = [(unit, record) | (unit, record) <- recorded, selectedKind unit == MutantUnit]
  killed = [unit | (unit, record) <- mutants, recordOutcome record == UnitKilled]
  survivors = [unit | (unit, record) <- mutants, recordOutcome record == UnitSurvived]
  viable = length killed + length survivors
  ratioShort = viable == 0 || toRational (length killed) < policyKillRatio policy * toRational viable
  unkilled = [stage | stage <- policyStages policy, stage `notElem` map selectedStage killed]
  aggregate
    | null mutants = []
    | ratioShort = map selectedKey survivors <> (if viable == 0 then [selectedKey unit | (unit, _) <- mutants] else [])
    | otherwise = [selectedKey unit | unit <- survivors, selectedStage unit `elem` unkilled]

-- | Every unit has a latest outcome that satisfies the gate's own aggregate.
readyForGate :: ReadinessPolicy -> [SelectedUnit] -> Map Text UnitRecord -> Bool
readyForGate policy selection records =
  null (planFailed plan) && null (planUnreached plan) && controlGreen && stagesKilled
 where
  plan = planRerun policy selection records
  controlGreen = and [maybe False ((== UnitGreen) . recordOutcome) (Map.lookup (selectedKey unit) records) | unit <- selection, selectedKind unit == ControlUnit]
  stagesKilled = not (any ((== MutantUnit) . selectedKind) selection) || and
    [ any (\unit -> selectedKind unit == MutantUnit && selectedStage unit == stage && maybe False ((== UnitKilled) . recordOutcome) (Map.lookup (selectedKey unit) records)) selection
    | stage <- policyStages policy ]
