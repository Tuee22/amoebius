{-# LANGUAGE OverloadedStrings #-}

-- | Subject observations for the bounded cold-unit matrix and failure-driven
-- iteration (LTD-VAL-009, DL-0045, DL-0046). Every row exercises the shipped
-- runner helpers on fixtures; the separately authored runner oracle judges them.
-- These rows are component observations, never gate evidence.
module MatrixIteration (matrixIterationRows, iterationCustodyRows) where

import Amoebius.Validation.Custody (CommandOutcome (..), defaultCustodyConfig, diagnosePhase, gateSelectorRefusal, ratchetAfterRaise, runnerConfig)
import Amoebius.Validation.Runner (CapturedSource, captureSource, capturedSourceFiles, defaultRunnerConfig, materializeSource, mergeUnitScopes, newNativeScope, recordScopeFact, scopeFactValues, unitKeysAligned, RunnerConfig (..), observe, ObservedRun (..))
import Amoebius.Validation.Runner.Iteration
import Amoebius.Validation.Runner.Matrix
import Amoebius.Validation.Runner.WarmTree (SyncAction (..), planSync)
import Control.Concurrent.Class.MonadSTM (atomically, modifyTVar', newTVarIO, readTVar, readTVarIO, writeTVar)
import Control.Monad (unless, when)
import Control.Monad.Class.MonadThrow (throwIO)
import Control.Monad.Class.MonadTimer (threadDelay)
import Control.Monad.IOSim (IOSim, runSimOrThrow)
import Data.Map.Strict qualified as Map
import Data.Text (Text)
import Data.Text qualified as Text
import Data.Text.IO qualified as TextIO
import System.Directory (createDirectoryIfMissing, doesPathExist, makeAbsolute, removePathForcibly)
import System.Exit (ExitCode (..))
import System.FilePath ((</>))

-- | The matrix-iteration subject: one positive and one negative observation per
-- case, plus the helper controls.
matrixIterationRows :: FilePath -> IO [[Text]]
matrixIterationRows output = do
  root <- makeAbsolute (output </> "matrix-iteration-fixture")
  exists <- doesPathExist root
  when exists (removePathForcibly root)
  createDirectoryIfMissing True root
  let wide = runSimOrThrow (peakInFlight 3 [5, 1, 4, 2, 3, 1])
      narrow = runSimOrThrow (peakInFlight 1 [5, 1, 4, 2, 3, 1])
      (ordered, completion) = runSimOrThrow (resultOrders [6, 1, 5, 2, 4, 3])
  scopeRows <- scopeOrderRows root
  diagnosticRows <- diagnoseRows root
  treeRows <- freshTreeRows root
  captureRows <- diagnosticCaptureRows root
  pure $
    [ ["serial-matrix", "positive", Text.pack (show wide)]
    , ["serial-matrix", "negative", Text.pack (show narrow)]
    , ["completion-ordered-results", "positive", Text.intercalate "," (map (Text.pack . show) ordered)]
    , ["completion-ordered-results", "negative", Text.pack (show (completion /= ordered))]
    , ["unchecked-unit-keys", "positive", Text.pack (show (unitKeysAligned ["a", "b", "c"] ["a", "b", "c"]))]
    , ["unchecked-unit-keys", "negative", Text.pack (show (unitKeysAligned ["a", "b", "c"] ["a", "c"] || unitKeysAligned ["a", "b"] ["b", "a"]))]
    , ["width-override", "positive", Text.intercalate "," (map (Text.pack . show . widthValue . matrixWidth) [Just (HostCapacity 16 (40 * gib) (Just (500 * gib))), Just (HostCapacity 4 (40 * gib) Nothing), Just (HostCapacity 16 (10 * gib) Nothing), Just (HostCapacity 16 (40 * gib) (Just (20 * gib)))])]
    , ["width-override", "negative", Text.intercalate "," (map (Text.pack . show . widthValue . matrixWidth) [Just (HostCapacity 64 (512 * gib) Nothing), Nothing])]
    ]
      <> scopeRows <> diagnosticRows <> treeRows <> captureRows
 where
  gib = 1024 * 1024

-- | Runner-helper controls the reopened receipt-custody qualification observes.
helperRows :: [[Text]]
helperRows =
         [ ["helper", "readiness-survivors", Text.pack (show (readyForGate policy selection (records [("m1", UnitKilled), ("m2", UnitKilled), ("m3", UnitKilled), ("m4", UnitSurvived)])))]
         , ["helper", "readiness-ratio", Text.pack (show (readyForGate policy selection (records [("m1", UnitKilled), ("m2", UnitSurvived), ("m3", UnitSurvived), ("m4", UnitSurvived)])))]
         , ["helper", "readiness-offlocus", Text.pack (show (readyForGate policy selection (records [("m1", UnitKilled), ("m2", UnitKilled), ("m3", UnitKilled), ("m4", UnitStillbornOffLocus)])))]
         , ["helper", "rerun-plan", renderPlan (planRerun policy selection (Map.delete "m4" (records [("m1", UnitKilled), ("m2", UnitRed), ("m3", UnitKilled), ("m4", UnitKilled)])))]
         , ["helper", "sync-plan", Text.intercalate "," (map renderAction (planSync [("a", False, "1"), ("b", True, "2"), ("c", False, "3")] [("a", False, "1"), ("b", False, "2"), ("d", False, "4")]))]
         , ["helper", "meminfo", maybe "absent" (Text.pack . show) (parseMemInfoKiB "MemAvailable" "MemTotal:       65700000 kB\nMemAvailable:   42400000 kB\n")]
         , ["helper", "df", maybe "absent" (Text.pack . show) (parseDfAvailableKiB "Filesystem 1024-blocks Used Available Capacity Mounted on\n/dev/x 960000000 308000000 604000000 34% /\n")]
         , ["helper", "admission-progress", Text.pack (show (runSimOrThrow refusingAdmission))]
         , ["helper", "contained", runSimOrThrow containedFailure]
         ]
 where
  policy = ReadinessPolicy (3 / 5) ["A", "B"]
  selection = SelectedUnit "control" ControlUnit "" : [SelectedUnit key MutantUnit stage | (key, stage) <- [("m1", "A"), ("m2", "B"), ("m3", "A"), ("m4", "B")]]
  records outcomes = Map.fromList (("control", unit "control" ControlUnit UnitGreen) : [(key, unit key MutantUnit outcome) | (key, outcome) <- outcomes])
  unit key kind outcome = UnitRecord key kind (maybe "" id (lookup key [("m1", "A"), ("m2", "B"), ("m3", "A"), ("m4", "B")])) outcome "" "warm" "source" "run"
  renderPlan plan = "failed=" <> Text.intercalate "," (planFailed plan) <> ";unreached=" <> Text.intercalate "," (planUnreached plan)
  renderAction action = case action of
    WriteEntry path mode _ -> "write:" <> Text.pack path <> (if mode then "+x" else "")
    RemoveEntry path -> "remove:" <> Text.pack path

-- | The most units the executor holds in flight for the given width.
peakInFlight :: Int -> [Int] -> IOSimPeak s
peakInFlight width delays = do
  current <- newTVarIO (0 :: Int)
  peak <- newTVarIO (0 :: Int)
  _ <- runUnits (widthOf width) openAdmission delays $ \delay -> do
    atomically (modifyTVar' current (+ 1) >> readTVar current >>= \now -> readTVar peak >>= \before -> writeTVar peak (max now before))
    threadDelay (fromIntegral delay)
    atomically (modifyTVar' current (subtract 1))
  readTVarIO peak

-- | The returned order and the completion order for units of different durations.
resultOrders :: [Int] -> IOSimPeakOrders s
resultOrders delays = do
  finished <- newTVarIO []
  results <- runUnits (widthOf 3) openAdmission (zip [1 :: Int ..] delays) $ \(index, delay) -> do
    threadDelay (fromIntegral delay)
    atomically (modifyTVar' finished (index :))
    pure index
  completion <- reverse <$> readTVarIO finished
  pure ([index | Right index <- results], completion)

-- | An admission that always refuses still lets every unit run, one at a time.
refusingAdmission :: IOSimPeak s
refusingAdmission = do
  done <- newTVarIO (0 :: Int)
  _ <- runUnits (widthOf 2) (Admission (pure False) (threadDelay 1)) [1 :: Int, 2, 3, 4] $ \_ -> threadDelay 2 >> atomically (modifyTVar' done (+ 1))
  readTVarIO done

-- | A throwing unit is contained while its siblings finish.
containedFailure :: IOSimText s
containedFailure = do
  results <- runUnits (widthOf 2) openAdmission [1 :: Int, 2, 3, 4] $ \index -> do
    threadDelay 1
    when (index == 2) (throwIO (userError "unit two failed"))
    pure index
  pure (Text.intercalate ";" [either (const ("Left@" <> Text.pack (show index))) (const ("Right@" <> Text.pack (show index))) result | (index, result) <- zip [1 :: Int ..] results])

type IOSimPeak s = IOSim s Int
type IOSimPeakOrders s = IOSim s ([Int], [Int])
type IOSimText s = IOSim s Text

openAdmission :: Monad m => Admission m
openAdmission = Admission (pure True) (pure ())

-- | A width for a fixture host with enough memory and the given processor count.
widthOf :: Int -> Width
widthOf width = matrixWidth (Just (HostCapacity (width + 2) (64 * 1024 * 1024 * 1024) Nothing))

-- | Unit scopes merged in selection order keep each unit's events together.
scopeOrderRows :: FilePath -> IO [[Text]]
scopeOrderRows root = do
  source <- fixtureSource root
  parent <- newNativeScope root source
  first <- newNativeScope root source
  second <- newNativeScope root source
  recordScopeFact parent "fact" "P1"
  recordScopeFact first "fact" "A1"
  recordScopeFact second "fact" "B1"
  recordScopeFact first "fact" "A2"
  mergeUnitScopes parent [first, second]
  merged <- scopeFactValues parent
  shared <- newNativeScope root source
  mapM_ (recordScopeFact shared "fact") ["P1", "A1", "B1", "A2"]
  interleaved <- scopeFactValues shared
  pure [["shared-unit-scope", "positive", Text.intercalate "," merged], ["shared-unit-scope", "negative", Text.intercalate "," interleaved]]

-- | The diagnostic refuses the seed gate and hardware-bearing units before any
-- work, and leaves no archive or certification store behind.
diagnoseRows :: FilePath -> IO [[Text]]
diagnoseRows root = do
  let config = defaultCustodyConfig root
  seed <- diagnosePhase config 0 "list"
  hardware <- diagnosePhase config 12 "pending"
  archive <- doesPathExist (root </> "validation-records")
  store <- doesPathExist (root </> ".build" </> "certification")
  let first outcome = Text.takeWhile (/= ':') (Text.concat (take 1 (outcomeLines outcome)))
  pure [["minting-diagnostic", "positive", first seed <> "|" <> Text.pack (show (archive || store))], ["minting-diagnostic", "negative", first hardware]]

-- | A gate unit tree must be fresh; an occupied destination refuses.
freshTreeRows :: FilePath -> IO [[Text]]
freshTreeRows root = do
  source <- fixtureSource root
  let target = root </> "units" </> "fresh"
  created <- materializeSource source target
  occupied <- materializeSource source target
  pure [["warm-gate-unit", "positive", either id (const "materialized") created], ["warm-gate-unit", "negative", either id (const "materialized") occupied]]

-- | Source capture never admits the diagnostic root, which lies beneath an ignored
-- build root; without the ignore rule the same file would be captured.
diagnosticCaptureRows :: FilePath -> IO [[Text]]
diagnosticCaptureRows root = do
  ignored <- captureWith (root </> "capture-ignored") True
  visible <- captureWith (root </> "capture-visible") False
  pure [["gate-reads-diagnostics", "positive", ignored], ["gate-reads-diagnostics", "negative", visible]]
 where
  captureWith tree ignore = do
    createDirectoryIfMissing True (tree </> ".build" </> "diagnostics" </> "phase-01")
    TextIO.writeFile (tree </> "Main.hs") "module Main where\nmain = pure ()\n"
    TextIO.writeFile (tree </> ".gitignore") (if ignore then ".build/\n" else "")
    TextIO.writeFile (tree </> ".build" </> "diagnostics" </> "phase-01" </> "ledger.tsv") "unit.v1\n"
    initialized <- observe tree "git" ["init", "--quiet"]
    unless (runExit initialized == ExitSuccess) (fail "capture fixture initialization failed")
    captured <- captureSource tree
    pure (either id (\snapshot -> if any (".build/diagnostics" `Text.isPrefixOf`) (map Text.pack (capturedSourceFiles snapshot)) then "included" else "excluded") captured)

-- | A small captured source for scope and tree fixtures.
fixtureSource :: FilePath -> IO CapturedSource
fixtureSource root = do
  let tree = root </> "source-fixture"
  present <- doesPathExist tree
  unless present $ do
    createDirectoryIfMissing True tree
    TextIO.writeFile (tree </> "Main.hs") "module Main where\nmain = pure ()\n"
    TextIO.writeFile (tree </> ".gitignore") ".build/\n"
    initialized <- observe tree "git" ["init", "--quiet"]
    unless (runExit initialized == ExitSuccess) (fail "source fixture initialization failed")
  captureSource tree >>= either (fail . Text.unpack) pure

-- | Receipt-custody observations for the reactivated LTD-VAL-003 cases.
iterationCustodyRows :: FilePath -> IO [[Text]]
iterationCustodyRows root = do
  let custody = runnerConfig (defaultCustodyConfig root) 1
      limited = (defaultRunnerConfig root 1) {runnerMutantLimit = Just 1}
      raise = "DL-0045"
      earlier = "2026-11-01 00:00:00 UTC"
      reset = "2026-11-27 00:00:00 UTC"
      later = "2026-11-28 00:00:00 UTC"
      raised = ratchetAfterRaise [(earlier, Right 3352), (reset, Left (Just raise)), (later, Right 3900)]
      pending = ratchetAfterRaise [(earlier, Right 3352), (reset, Left (Just raise))]
      unanchored = ratchetAfterRaise [(earlier, Right 3352), (reset, Left (Just "DL-0039")), (later, Right 3900)]
  pure $
    [ ["gate-subset-selector", "positive", maybe "unlimited" (Text.pack . ("limited:" <>) . show) (runnerMutantLimit custody) <> "|" <> maybe "admitted" id (gateSelectorRefusal custody)]
    , ["gate-subset-selector", "negative", maybe "admitted" (Text.takeWhile (/= ':')) (gateSelectorRefusal limited)]
    , ["unanchored-ratchet-raise", "positive", maybe "budget" (Text.pack . show) raised <> "|" <> maybe "budget" (Text.pack . show) pending]
    , ["unanchored-ratchet-raise", "negative", maybe "budget" (Text.pack . show) unanchored]
    ] <> helperRows
