{-# LANGUAGE OverloadedStrings #-}

-- | The documentation-area oracle executable.
--
-- It depends on no @amoebius@ library. It reads the projection the plan-decisions suite
-- wrote and prints a ledger derived from the literals below: one row per expectation,
-- @green@ or @red@ with the observed value. The process exits non-zero when any row is
-- red. Nothing here regenerates an expectation from the subject.
module Main (main) where

import Control.Monad (unless)
import Control.Exception (IOException, evaluate, throwIO, try)
import Crypto.Hash.SHA256 qualified as SHA256
import Data.ByteString qualified as ByteString
import Data.List (sort)
import Data.Map.Strict qualified as Map
import Data.Text (Text)
import Data.Text qualified as Text
import Data.Text.Encoding qualified as Encoding
import Data.Text.IO qualified as TextIO
import Numeric (showHex)
import Numeric.Natural (Natural)
import System.Directory (doesDirectoryExist, doesFileExist)
import System.Environment (getArgs)
import System.Exit (ExitCode (..), exitFailure, exitWith)
import System.IO (hFlush, hSetEncoding, hSetNewlineMode, noNewlineTranslation, stderr, stdout, utf8)
import System.IO.Error (isDoesNotExistError)

main :: IO ()
main = do
  supplied <- getArgs
  (invocation, arguments) <- invocationArguments supplied
  case invocation of
    Just _ -> do
      hSetEncoding stderr utf8
      hSetNewlineMode stderr noNewlineTranslation
    Nothing -> pure ()
  inventory <- inventoryRequest invocation arguments
  case inventory of
    Just challenge -> emitInventory challenge
    Nothing -> runJudgments invocation arguments

runJudgments :: Maybe Text -> [String] -> IO ()
runJudgments invocation arguments = do
  (input, findingsPath, negativesPath) <- case (invocation, arguments) of
    (Just _, [path]) -> do
      directory <- doesDirectoryExist path
      if directory
        then pure (path <> "/plan-decisions.tsv", Just (path <> "/findings.tsv"), Just (path <> "/negatives.tsv"))
        else invocationFailure "InvocationDirectoryRequired"
    (Just _, _) -> invocationFailure "InvocationArguments"
    (Nothing, [path]) -> do
      directory <- doesDirectoryExist path
      if directory
        then do
          findingsPresent <- doesFileExist (path <> "/findings.tsv")
          negativesPresent <- doesFileExist (path <> "/negatives.tsv")
          pure (path <> "/plan-decisions.tsv", if findingsPresent then Just (path <> "/findings.tsv") else Nothing, if negativesPresent then Just (path <> "/negatives.tsv") else Nothing)
        else pure (path, Nothing, Nothing)
    (Nothing, [path, findings]) -> pure (path, Just findings, Nothing)
    (Nothing, [path, findings, negatives]) -> pure (path, Just findings, Just negatives)
    (Nothing, _) -> pure (".build/runs/phase-00/plan-decisions.tsv", Nothing, Nothing)
  contents <- requiredRead invocation input
  findingRows <- maybe (pure Nothing) (fmap (Just . tsvRows) . requiredRead invocation) findingsPath
  negativeRows <- maybe (pure Nothing) (fmap (Just . tsvRows) . requiredRead invocation) negativesPath
  let ledger = judge (tsvRows contents) <> maybe [] judgeFindings findingRows <> maybe [] judgeNegatives negativeRows
  case invocation of
    Nothing -> do
      mapM_ (TextIO.putStrLn . renderRow) ledger
      unless (all rowGreen ledger) exitFailure
    Just challenge -> do
      let prefix = Text.unlines (map renderRow ledger)
          count = foldr (const (+ 1)) 0 ledger :: Natural
          green = all rowGreen ledger
      emitCompletion challenge prefix count (if green then "all-green" else "some-red") "-"
      exitWith (if green then ExitSuccess else ExitFailure 1)

-- Inventory is a separately selected, no-input declaration, not a semantic pass.
inventoryRequest :: Maybe Text -> [String] -> IO (Maybe Text)
inventoryRequest invocation arguments
  | "--oracle-inventory" `notElem` arguments = pure Nothing
  | otherwise = case invocation of
      Nothing -> invocationFailure "InvocationRequired"
      Just challenge -> case arguments of
        ["--oracle-inventory", profile]
          | profile == "--oracle-inventory" -> invocationFailure "InventoryArguments"
          | profile == "doc.full.v1" -> pure (Just challenge)
          | otherwise -> invocationFailure "InventoryProfileUnknown"
        _ -> invocationFailure "InventoryArguments"

emitInventory :: Text -> IO ()
emitInventory challenge = do
  let prefix = Text.unlines [name <> "\tgreen\tdeclared" | name <- docInventoryNames]
      count = foldr (const (+ 1)) 0 docInventoryNames :: Natural
  emitCompletion challenge prefix count "all-green" "-"
  exitWith ExitSuccess

-- These literals declare this oracle's complete required-input profile.
-- They are independent of judged inputs, optional-file discovery and GateSpec.
docInventoryNames :: [Text]
docInventoryNames =
  [ "phase.cardinality"
  , "phase.table"
  , "phase.resource-required"
  , "phase.paths"
  , "predecessor.10"
  , "predecessor.0"
  , "predecessor.1"
  , "successor.9"
  , "successor.55"
  , "role.DSL_BARRIER"
  , "role.BOOTSTRAP_HANDOFF"
  , "role.HOST_ENSURE"
  , "role.FIRST_HARDWARE"
  , "role.REGISTRY_BOUNDARY"
  , "domain"
  , "integrity.problems"
  , "legacy.cardinality"
  , "legacy.owners"
  , "decision.ids"
  , "frozen.paths"
  , "frozen.digests"
  , "frozen.decisions"
  , "frozen.amendments"
  , "frozen.amendment-digests"
  , "evidence-path.cardinality"
  , "evidence-path.results"
  , "evidence-parser.bundle-only"
  , "evidence-parser.void-only"
  , "evidence-parser.void-fields"
  , "doc.findings"
  , "doc.governed-count-observed"
  , "negative.discovery"
  , "negative.broken-link"
  , "negative.stale-backlink"
  , "negative.missing-status-line"
  , "negative.non-frontier-status-vector"
  , "negative.unauthorised-frozen-edit"
  , "negative.uncited-module-claim"
  , "negative.gate-spec-block-mismatch"
  , "negative.decision-log-out-of-order"
  , "negative.receipt-line-unexpected"
  ]

-- This flag opts into the full directory contract before legacy dispatch.
-- A marker is bookkeeping from this oracle, never a caller-issued gate proof.
invocationArguments :: [String] -> IO (Maybe Text, [String])
invocationArguments arguments = case arguments of
  "--oracle-invocation" : challenge : rest
    | "--oracle-invocation" `elem` rest -> invocationFailure "InvocationRepeated"
    | length challenge /= 64 || not (all lowerHex challenge) -> invocationFailure "InvocationMalformed"
    | otherwise -> pure (Just (Text.pack challenge), rest)
  ["--oracle-invocation"] -> invocationFailure "InvocationValueMissing"
  _ | "--oracle-invocation" `elem` arguments -> invocationFailure "InvocationPosition"
    | otherwise -> pure (Nothing, arguments)
 where lowerHex char = ('0' <= char && char <= '9') || ('a' <= char && char <= 'f')

invocationFailure :: String -> IO a
invocationFailure reason = do
  TextIO.hPutStrLn stderr ("oracle-doc: " <> Text.pack reason)
  exitWith (ExitFailure 2)

-- Only an actual named missing read earns the separate input-refusal marker.
-- Other IO failures propagate without a completion marker or invented rows.
requiredRead :: Maybe Text -> FilePath -> IO Text
requiredRead Nothing path = TextIO.readFile path
requiredRead (Just challenge) path = do
  attempted <- try (TextIO.readFile path >>= \body -> evaluate (Text.length body) >> pure body)
  case attempted of
    Right body -> pure body
    Left problem | isDoesNotExistError problem -> do
      TextIO.hPutStrLn stderr (Text.pack (show (problem :: IOException)))
      hFlush stderr
      emitCompletion challenge "" 0 "required-input-missing" (Text.pack (show (Text.pack path)))
      exitWith (ExitFailure 1)
    Left problem -> throwIO (problem :: IOException)

emitCompletion :: Text -> Text -> Natural -> Text -> Text -> IO ()
emitCompletion challenge prefix count purpose locus = do
  let digest = Text.pack (concatMap hexByte (ByteString.unpack (SHA256.hash (Encoding.encodeUtf8 prefix))))
      footer = Text.intercalate "\t"
        ["oracle.protocol.complete.v1", "green", "retained-text-utf8.v1", challenge,
         Text.pack (show count), digest, purpose, locus] <> "\n"
  _ <- evaluate (Text.length prefix)
  _ <- evaluate (Text.length footer)
  hSetEncoding stdout utf8
  hSetNewlineMode stdout noNewlineTranslation
  TextIO.hPutStr stdout prefix
  hFlush stdout
  TextIO.hPutStr stdout footer
  hFlush stdout
 where hexByte byte = let digits = showHex byte "" in if length digits == 1 then '0' : digits else digits

tsvRows :: Text -> [[Text]]
tsvRows contents = map (Text.splitOn "\t") (filter (not . Text.null) (Text.lines contents))

-- | The documentation checker's ledger over the governed corpus carries no finding.
judgeFindings :: [[Text]] -> [LedgerRow]
judgeFindings rows =
  [ expect "doc.findings" "0" (showText (length [() | ("finding" : _) <- rows]))
  , expect "doc.governed-count-observed" "present" (if any (\row -> take 2 row == ["observation", "governed-count"]) rows then "present" else "absent")
  ]

-- | Each rendered negative reports the finding named here, from these literals
-- and never from the renderer's own expectation column.
judgeNegatives :: [[Text]] -> [LedgerRow]
judgeNegatives rows =
  expect "negative.discovery" (Text.intercalate "," (sort (map fst expectedNegatives))) (Text.intercalate "," (sort [name | name : _ <- rows])) :
  [ expect ("negative." <> name) code (if code `elem` observedCodes name then code else "absent:" <> Text.intercalate "," (observedCodes name))
  | (name, code) <- expectedNegatives
  ]
 where
  observedCodes name = case [codes | (rowName : _ : codes : _) <- rows, rowName == name] of
    (codes : _) -> Text.splitOn "," codes
    [] -> []

expectedNegatives :: [(Text, Text)]
expectedNegatives =
  [ ("broken-link", "DOC-LINK-TARGET")
  , ("stale-backlink", "DOC-BACKLINK-STALE")
  , ("missing-status-line", "PLAN-PHASE-STATUS")
  , ("non-frontier-status-vector", "PLAN-STATUS-FRONTIER-RECORDED")
  , ("unauthorised-frozen-edit", "DOC-FROZEN-BODY-CHANGED")
  , ("uncited-module-claim", "DOC-HONESTY-MOOD")
  , ("gate-spec-block-mismatch", "DOC-GATE-SPEC-MISMATCH")
  , ("decision-log-out-of-order", "DOC-DECISION-LOG-ORDER")
  , ("receipt-line-unexpected", "PLAN-STATUS-RECEIPT-UNEXPECTED")
  ]

data LedgerRow = LedgerRow
  { rowName :: Text
  , rowGreen :: Bool
  , rowObserved :: Text
  }

renderRow :: LedgerRow -> Text
renderRow row =
  Text.intercalate "\t" [rowName row, if rowGreen row then "green" else "red", rowObserved row]

judge :: [[Text]] -> [LedgerRow]
judge rows =
  [ expect "phase.cardinality" (showText (length expectedPhases)) (showText (length phases))
  , expect "phase.table" (renderPairs expectedPhases) (renderPairs phases)
  , expect "phase.resource-required" (renderInts expectedResourceRequired) (renderInts resourceRequired)
  , expect "phase.paths" "exact" (if all pathExact phaseRows then "exact" else "drift")
  , expect "predecessor.10" "9" (lookupRow "predecessor" "10")
  , expect "predecessor.0" "none" (lookupRow "predecessor" "0")
  , expect "predecessor.1" "0" (lookupRow "predecessor" "1")
  , expect "successor.9" "10" (lookupRow "successor" "9")
  , expect "successor.55" "none" (lookupRow "successor" "55")
  , expect "role.DSL_BARRIER" "9" (lookupRow "role" "DSL_BARRIER")
  , expect "role.BOOTSTRAP_HANDOFF" "10" (lookupRow "role" "BOOTSTRAP_HANDOFF")
  , expect "role.HOST_ENSURE" "11" (lookupRow "role" "HOST_ENSURE")
  , expect "role.FIRST_HARDWARE" "12" (lookupRow "role" "FIRST_HARDWARE")
  , expect "role.REGISTRY_BOUNDARY" "16" (lookupRow "role" "REGISTRY_BOUNDARY")
  , expect "domain" "0..55" (Text.intercalate ".." (take 2 (drop 1 (firstRow "domain"))))
  , expect "integrity.problems" "0" (showText (length (rowsOf "integrity")))
  , expect "legacy.cardinality" (showText (length expectedLegacy)) (showText (length legacy))
  , expect "legacy.owners" (renderPairsText expectedLegacy) (renderPairsText legacy)
  , expect "decision.ids" (Text.intercalate "," expectedDecisions) (Text.intercalate "," decisions)
  , expect "frozen.paths" (Text.intercalate "," (sort expectedFrozen)) (Text.intercalate "," (sort frozenPaths))
  , expect "frozen.digests" "sha256-hex" (if all digestShaped frozenDigests then "sha256-hex" else "malformed")
  , expect "frozen.decisions" "known" (if all (`elem` expectedDecisions) frozenDecisions then "known" else "unknown")
  , expect "frozen.amendments" (renderPairsText expectedFrozenAmendments) (renderPairsText frozenAmendments)
  , expect "frozen.amendment-digests" (renderPairsText expectedFrozenAmendmentDigests) (renderPairsText frozenAmendmentDigests)
  , expect "evidence-path.cardinality" (showText (length expectedEvidencePaths)) (showText (length evidencePaths))
  , expect "evidence-path.results" (renderPairsText expectedEvidencePaths) (renderPairsText evidencePaths)
  , expect "evidence-parser.bundle-only" "True,False" (lookupRow "evidence-parser" "bundle")
  , expect "evidence-parser.void-only" "False,True" (lookupRow "evidence-parser" "void")
  , expect "evidence-parser.void-fields" ("aaaaaaaaaaaaaaaa,0," <> Text.replicate 64 "c" <> "," <> Text.replicate 64 "d") (lookupRow "evidence-parser" "void-fields")
  ]
 where
  rowsOf kind = [drop 1 row | row <- rows, take 1 row == [kind]]
  firstRow kind = case [row | row <- rows, take 1 row == [kind]] of
    (row : _) -> row
    [] -> []
  lookupRow kind key = case [value | (k : value : _) <- rowsOf kind, k == key] of
    [value] -> value
    _ -> "absent"
  phaseRows = rowsOf "phase"
  phases = [(readInt ordinal, capability) | (ordinal : capability : _) <- phaseRows]
  resourceRequired = [readInt ordinal | (ordinal : _ : _ : requirement : _) <- phaseRows, requirement == "required"]
  pathExact row = case row of
    (ordinal : capability : path : _) -> path == "DEVELOPMENT_PLAN/phase_" <> pad ordinal <> "_" <> capability <> ".md"
    _ -> False
  legacy = [(identifier, owner) | (identifier : owner : _) <- rowsOf "legacy"]
  decisions = [identifier | (identifier : _) <- rowsOf "decision"]
  frozenPaths = [path | (path : _) <- rowsOf "frozen"]
  frozenDigests = [digest | (_ : digest : _) <- rowsOf "frozen"]
  frozenDecisions = [identifier | (_ : _ : identifier : _) <- rowsOf "frozen"]
  frozenAmendments = [(path, identifier) | (path : _ : identifier : _) <- rowsOf "frozen", path `elem` map fst expectedFrozenAmendments]
  frozenAmendmentDigests = [(path, digest) | (path : digest : _) <- rowsOf "frozen", path `elem` map fst expectedFrozenAmendmentDigests]
  evidencePaths = [(name, result) | (name : _path : result : _) <- rowsOf "evidence-path"]

expect :: Text -> Text -> Text -> LedgerRow
expect name expected observed = LedgerRow name (expected == observed) observed

pad :: Text -> Text
pad ordinal = Text.justifyRight 2 '0' ordinal

readInt :: Text -> Int
readInt text = case reads (Text.unpack text) of
  [(value, "")] -> value
  _ -> -1

showText :: Int -> Text
showText = Text.pack . show

renderInts :: [Int] -> Text
renderInts = Text.intercalate "," . map showText . sort

renderPairs :: [(Int, Text)] -> Text
renderPairs pairs = Text.intercalate "," [showText ordinal <> "=" <> capability | (ordinal, capability) <- sort pairs]

renderPairsText :: [(Text, Text)] -> Text
renderPairsText pairs = Text.intercalate "," [key <> "=" <> value | (key, value) <- Map.toAscList (Map.fromList pairs)]

digestShaped :: Text -> Bool
digestShaped digest = Text.length digest == 64 && Text.all (`elem` ("0123456789abcdef" :: String)) digest

-- The literal expectations. Authored from the plan documents, never from the subject.

expectedPhases :: [(Int, Text)]
expectedPhases =
  [ (0, "documentation_suite"), (1, "toolchain_spike"), (2, "repository_layout_conformance")
  , (3, "typed_spine"), (4, "witness_manifests_capacity_storage"), (5, "substrates_lanes_image_recipe")
  , (6, "extension_admission_attested_scope"), (7, "child_clusters_obligation_teardown")
  , (8, "ui_program_language_binding"), (9, "dsl_barrier")
  , (10, "host_assert_cli"), (11, "host_ensure_kernel"), (12, "linux_engine_bringup")
  , (13, "apple_engine_bringup"), (14, "windows_engine_bringup"), (15, "bootstrap_coordinator_kind")
  , (16, "base_image_registry"), (17, "complementary_arch_child"), (18, "object_reconciler")
  , (19, "capacity_scheduler"), (20, "retained_storage"), (21, "vault_pki"), (22, "platform_backbone")
  , (23, "platform_services_2"), (24, "keycloak_ingress"), (25, "live_dsl_deploy"), (26, "app_tenancy")
  , (27, "pulsar_client"), (28, "user_tenant_isolation_live"), (29, "content_store_workflow")
  , (30, "ui_projection_runtime"), (31, "release_lifecycle"), (32, "ui_program_release")
  , (33, "network_fabric_wireguard"), (34, "multicluster_spawn_georepl"), (35, "gateway_migration_drills")
  , (36, "provider_deploy_checkpoint"), (37, "provider_child_bringup"), (38, "provider_ebs_credential")
  , (39, "provider_dynamic_nodes"), (40, "determinism_jitcache"), (41, "ui_single_tenant_live")
  , (42, "ui_multi_tenant_live"), (43, "ui_rollout_reconnect"), (44, "ui_ha_multizone")
  , (45, "offline_replay_receipts"), (46, "offline_blobs_isolation"), (47, "offline_release_evolution")
  , (48, "offline_multizone_continuity"), (49, "apple_metal_host_daemon"), (50, "test_topology_live")
  , (51, "infernix_rederivation"), (52, "infernix_ui_rederivation"), (53, "jitml_rederivation")
  , (54, "jitml_ui_rederivation"), (55, "webapp_rederivation")
  ]

expectedResourceRequired :: [Int]
expectedResourceRequired = 1 : [10 .. 55]

expectedLegacy :: [(Text, Text)]
expectedLegacy =
  [ ("LTD-SRC-000", "repository_layout_conformance"), ("LTD-SRC-001", "repository_layout_conformance")
  , ("LTD-SRC-002", "typed_spine"), ("LTD-SRC-003", "typed_spine"), ("LTD-SRC-004", "ui_program_language_binding")
  , ("LTD-SRC-005", "repository_layout_conformance"), ("LTD-SRC-006", "repository_layout_conformance")
  , ("LTD-SRC-007", "toolchain_spike"), ("LTD-SRC-008", "repository_layout_conformance")
  , ("LTD-SRC-009", "toolchain_spike"), ("LTD-META-001", "repository_layout_conformance")
  , ("LTD-VAL-001", "documentation_suite"), ("LTD-VAL-002", "documentation_suite")
  , ("LTD-VAL-003", "documentation_suite"), ("LTD-VAL-004", "documentation_suite")
  , ("LTD-VAL-005", "typed_spine"), ("LTD-VAL-006", "documentation_suite")
  , ("LTD-VAL-007", "host_assert_cli"), ("LTD-VAL-008", "host_assert_cli"), ("LTD-VAL-009", "toolchain_spike"), ("LTD-DOC-001", "typed_spine")
  , ("LTD-NAME-001", "repository_layout_conformance"), ("LTD-HOST-001", "host_ensure_kernel")
  , ("LTD-HOST-002", "host_ensure_kernel"), ("LTD-IMG-001", "base_image_registry")
  , ("LTD-RUN-001", "bootstrap_coordinator_kind"), ("LTD-SEED-001", "infernix_rederivation")
  , ("LTD-SEED-002", "jitml_rederivation"), ("LTD-BOOT-001", "toolchain_spike")
  , ("LTD-KRN-001", "documentation_suite"), ("LTD-KRN-002", "documentation_suite"), ("LTD-KRN-003", "documentation_suite")
  , ("LTD-DSL-001", "typed_spine"), ("LTD-DSL-002", "typed_spine"), ("LTD-DSL-003", "witness_manifests_capacity_storage")
  , ("LTD-DSL-004", "substrates_lanes_image_recipe"), ("LTD-DSL-005", "extension_admission_attested_scope")
  , ("LTD-DSL-006", "ui_program_language_binding"), ("LTD-DSL-007", "extension_admission_attested_scope")
  , ("LTD-DSL-008", "extension_admission_attested_scope"), ("LTD-DSL-009", "typed_spine")
  , ("LTD-LIB-001", "dsl_barrier"), ("LTD-LIB-002", "later-phases-track"), ("LTD-UI-001", "ui_program_release")
  , ("LTD-HELPER-001", "host_assert_cli")
  ]

expectedDecisions :: [Text]
expectedDecisions = ["DL-0001", "DL-0002", "DL-0003", "DL-0004", "DL-0005", "DL-0006", "DL-0007", "DL-0008", "DL-0009", "DL-0010", "DL-0011", "DL-0012", "DL-0013", "DL-0014", "DL-0015", "DL-0016", "DL-0017", "DL-0018", "DL-0019", "DL-0020", "DL-0021", "DL-0022", "DL-0023", "DL-0024", "DL-0025", "DL-0026", "DL-0027", "DL-0028", "DL-0029", "DL-0030", "DL-0031", "DL-0032", "DL-0033", "DL-0034", "DL-0035", "DL-0036", "DL-0037", "DL-0038", "DL-0039", "DL-0040", "DL-0041", "DL-0042", "DL-0043", "DL-0044", "DL-0045", "DL-0046", "DL-0047", "DL-0048", "DL-0049", "DL-0050", "DL-0051", "DL-0052", "DL-0053", "DL-0054", "DL-0055", "DL-0056", "DL-0057", "DL-0058", "DL-0059", "DL-0060", "DL-0061", "DL-0062", "DL-0063", "DL-0064", "DL-0065", "DL-0066", "DL-0067", "DL-0068", "DL-0069", "DL-0070", "DL-0071"]

expectedFrozenAmendments :: [(Text, Text)]
expectedFrozenAmendments =
  [ ("AGENTS.md", "DL-0048")
  , ("DEVELOPMENT_PLAN/development_plan_gate_integrity.md", "DL-0052")
  , ("DEVELOPMENT_PLAN/development_plan_phase_model.md", "DL-0052")
  , ("DEVELOPMENT_PLAN/development_plan_standards.md", "DL-0052")
  , ("DEVELOPMENT_PLAN/legacy_tracking_for_deletion.md", "DL-0071")
  , ("documents/documentation_standards.md", "DL-0047")
  , ("documents/engineering/README.md", "DL-0052")
  , ("documents/engineering/app_vs_deployment_doctrine.md", "DL-0053")
  , ("documents/engineering/apple_metal_headless_builds.md", "DL-0053")
  , ("documents/engineering/backup_recovery_doctrine.md", "DL-0053")
  , ("documents/engineering/bootstrap_sequence_doctrine.md", "DL-0053")
  , ("documents/engineering/capability_extension_doctrine.md", "DL-0053")
  , ("documents/engineering/chaos_failover_doctrine.md", "DL-0054")
  , ("documents/engineering/chaos_failover_second_axis.md", "DL-0054")
  , ("documents/engineering/chaos_failover_worked_examples.md", "DL-0054")
  , ("documents/engineering/cluster_lifecycle_doctrine.md", "DL-0054")
  , ("documents/engineering/cluster_topology_doctrine.md", "DL-0068")
  , ("documents/engineering/content_addressing_determinism.md", "DL-0055")
  , ("documents/engineering/content_addressing_doctrine.md", "DL-0055")
  , ("documents/engineering/daemon_topology_doctrine.md", "DL-0055")
  , ("documents/engineering/deterministic_simulation_doctrine.md", "DL-0055")
  , ("documents/engineering/dsl_doctrine.md", "DL-0068")
  , ("documents/engineering/extension_conformance_doctrine.md", "DL-0030")
  , ("documents/engineering/formal_model_doctrine.md", "DL-0056")
  , ("documents/engineering/gate_runner_doctrine.md", "DL-0056")
  , ("documents/engineering/gateway_migration_doctrine.md", "DL-0056")
  , ("documents/engineering/gateway_migration_model_doctrine.md", "DL-0056")
  , ("documents/engineering/generated_artifacts_doctrine.md", "DL-0056")
  , ("documents/engineering/host_cluster_comms_doctrine.md", "DL-0057")
  , ("documents/engineering/image_build_doctrine.md", "DL-0070")
  , ("documents/engineering/inforcespec_migration_doctrine.md", "DL-0057")
  , ("documents/engineering/lift_and_compose_doctrine.md", "DL-0057")
  , ("documents/engineering/low_code_ui_runtime_doctrine.md", "DL-0057")
  , ("documents/engineering/low_code_ui_workflow_lifting.md", "DL-0058")
  , ("documents/engineering/migration_doctrine.md", "DL-0058")
  , ("documents/engineering/monitoring_doctrine.md", "DL-0058")
  , ("documents/engineering/namespace_layout_doctrine.md", "DL-0058")
  , ("documents/engineering/network_fabric_doctrine.md", "DL-0058")
  , ("documents/engineering/platform_services_doctrine.md", "DL-0059")
  , ("documents/engineering/pulsar_client_doctrine.md", "DL-0059")
  , ("documents/engineering/pulumi_iac_doctrine.md", "DL-0069")
  , ("documents/engineering/readiness_ordering_doctrine.md", "DL-0059")
  , ("documents/engineering/release_lifecycle_doctrine.md", "DL-0059")
  , ("documents/engineering/repository_layout_doctrine.md", "DL-0060")
  , ("documents/engineering/resource_capacity_construction.md", "DL-0060")
  , ("documents/engineering/resource_capacity_doctrine.md", "DL-0068")
  , ("documents/engineering/resource_capacity_folds.md", "DL-0068")
  , ("documents/engineering/resource_capacity_sources.md", "DL-0060")
  , ("documents/engineering/resource_capacity_storage.md", "DL-0061")
  , ("documents/engineering/resource_capacity_types.md", "DL-0061")
  , ("documents/engineering/service_capability_doctrine.md", "DL-0067")
  , ("documents/engineering/single_logical_data_plane_doctrine.md", "DL-0061")
  , ("documents/engineering/storage_lifecycle_doctrine.md", "DL-0061")
  , ("documents/engineering/substrate_doctrine.md", "DL-0062")
  , ("documents/engineering/tenancy_doctrine.md", "DL-0062")
  , ("documents/engineering/testing_doctrine.md", "DL-0067")
  , ("documents/engineering/testing_failure_iteration.md", "DL-0046")
  , ("documents/engineering/testing_spoof_resistance.md", "DL-0062")
  , ("documents/engineering/ui_realtime_coordination_doctrine.md", "DL-0062")
  , ("documents/engineering/validation_frame_doctrine.md", "DL-0062")
  , ("documents/engineering/vault_pki_doctrine.md", "DL-0063")
  , ("documents/engineering/workflow_calculus_doctrine.md", "DL-0030")
  , ("documents/glossary.md", "DL-0046")
  , ("documents/illegal_state/illegal_state_capability_messaging.md", "DL-0063")
  , ("documents/illegal_state/illegal_state_catalog.md", "DL-0063")
  , ("documents/illegal_state/illegal_state_lifecycle.md", "DL-0063")
  , ("documents/illegal_state/illegal_state_ml_asset.md", "DL-0063")
  , ("documents/illegal_state/illegal_state_multicluster.md", "DL-0064")
  , ("documents/illegal_state/illegal_state_security.md", "DL-0064")
  , ("documents/illegal_state/illegal_state_storage.md", "DL-0064")
  , ("documents/illegal_state/illegal_state_techniques.md", "DL-0064")
  , ("documents/illegal_state/illegal_state_tenancy.md", "DL-0064")
  , ("documents/illegal_state/illegal_state_topology.md", "DL-0065")
  , ("documents/reading_order.md", "DL-0047")
  ]

-- These are independent exact expectations for every frozen body amended in
-- the current validation-record and toolchain decision series.
expectedFrozenAmendmentDigests :: [(Text, Text)]
expectedFrozenAmendmentDigests =
  [ ("AGENTS.md", "e99694d4dcf379c16fedd4181d7c8155aa7b5447895fca173d4aae34f3fe7e6b")
  , ("DEVELOPMENT_PLAN/development_plan_gate_integrity.md", "7f4d8acf3ee10d61abc61195c8e0b2f284cfeedc73bf2dce021d6e9b1bcd14b3")
  , ("DEVELOPMENT_PLAN/development_plan_phase_model.md", "5b0f960f8a7a684195e335a5e46b2a0ecf41ec18a23c41c3bcedd166d83297cb")
  , ("DEVELOPMENT_PLAN/development_plan_standards.md", "2aa02cd63cf474cf8820b8b103d5d7f553ee544bac0b4ff6c20246c6cb71d7a4")
  , ("DEVELOPMENT_PLAN/legacy_tracking_for_deletion.md", "ba8d0f476b9504686df3d6b668057bf92da2ff9c163ed9dffb738d988b7408a6")
  , ("documents/documentation_standards.md", "895dec75ab230dc3e60759479dbfb78b812c184d934df79dacbee32d30a78ed7")
  , ("documents/engineering/README.md", "698c7a2e4aaeeccc0a0e8d0893071842d40fc50e68c5eeb3bc31917eaf71c7da")
  , ("documents/engineering/app_vs_deployment_doctrine.md", "e6b32e6f71f16338c4132458bd610ba849a755146b009e79479ee856da6fcb06")
  , ("documents/engineering/apple_metal_headless_builds.md", "1a96df99c759ab44f0667b5c1d92003ca4cdd6da400311814721fa6ae638475f")
  , ("documents/engineering/backup_recovery_doctrine.md", "b1fd686764bbdb672db5299707105b6772b98bfbf8f86db7089e7ec19d8440f6")
  , ("documents/engineering/bootstrap_sequence_doctrine.md", "b6785cb93ad84b11fa8b871c606fb00cc9d86fc7ebf25ed5d4f9ade7781a46fe")
  , ("documents/engineering/capability_extension_doctrine.md", "07fd7a9ebfe84831461bb0d0f144589482d65fdfa7104265433410cf47081aeb")
  , ("documents/engineering/chaos_failover_doctrine.md", "a456bbf335dd32568e724b58e45fbf9725753aac27f66eb1c9b6ae07db92eadd")
  , ("documents/engineering/chaos_failover_second_axis.md", "24872c91a23322fa8b55143849c86371669cf4e2e82ebacd1a90668ae2b93080")
  , ("documents/engineering/chaos_failover_worked_examples.md", "e949b90ff2f0571d03e35d1076b05b6f2f5b5f99d592854fed5f175dc43b0549")
  , ("documents/engineering/cluster_lifecycle_doctrine.md", "3dba356a100a6b1c07279e2c3d816c44935380addd6611e78a8e945d2c7f1290")
  , ("documents/engineering/cluster_topology_doctrine.md", "419dceb051712132a0f2fcb28c91481a612d1544db56164cb7d8bd12c708b4eb")
  , ("documents/engineering/content_addressing_determinism.md", "3d36501fc1613beb80906268176aec70acb02f53f8a96217a8a0bcc0af6aa77e")
  , ("documents/engineering/content_addressing_doctrine.md", "b347ea9e583833a6568acff3a4c19bb33d5ab41663a29c756fea31ec10ef2ada")
  , ("documents/engineering/daemon_topology_doctrine.md", "8c8f8ce67d87d66fc5c94a961c1ec28d5efc23ab7b8e2f62014767bedfe06137")
  , ("documents/engineering/deterministic_simulation_doctrine.md", "ab1be2a0659454c0372388b39d2a2fa8ae7d58ef157957da2a13295b79e5fc62")
  , ("documents/engineering/dsl_doctrine.md", "bc9deb1bb66a0b178dcca8913d4bc01539b0d36ac3381cf858f78bde3143dcaa")
  , ("documents/engineering/extension_conformance_doctrine.md", "fff6ab90d9326aa71bf9a2132f1b45de1c573fe2975a9796b37cf000bd807980")
  , ("documents/engineering/formal_model_doctrine.md", "fef5d866d41cb5c497167c4ca6750979fa5a97a84956ba2271bf30145f7f8a88")
  , ("documents/engineering/gate_runner_doctrine.md", "1280d6ed252d6a0ebd858d1943524d07fa530b309a7c5998c9f80f8244369922")
  , ("documents/engineering/gateway_migration_doctrine.md", "1e57394281d1cd8c3d0468a799eb8f24eb5c65d630258073af2ce894bfd798a0")
  , ("documents/engineering/gateway_migration_model_doctrine.md", "92cea3e74cf975d0a0ff104bcbb26aee0af624c1dfede0a3bf3d6825a27331ee")
  , ("documents/engineering/generated_artifacts_doctrine.md", "ed884beacc690c0c66bd5c5b310f7b611a969a1aa3ea628e70b3c732a30a94fa")
  , ("documents/engineering/host_cluster_comms_doctrine.md", "344d1a7d284df123a9b92b292c0b1244cada60803e000f4437d3197e8b0164ca")
  , ("documents/engineering/image_build_doctrine.md", "f2064b12bb91a4cca92389b79f0ebde183590ca759cbdaf47e9f0c2930f024eb")
  , ("documents/engineering/inforcespec_migration_doctrine.md", "a7dfa2e79cc807d127d9ef5788fb731103a2c1db0932582ece54a294a122368b")
  , ("documents/engineering/lift_and_compose_doctrine.md", "14bf5f574d70c85e463156a317588674b86edf32218f0123c79f4c78520eacdf")
  , ("documents/engineering/low_code_ui_runtime_doctrine.md", "3ba0d6471b57634eb4eacce77fa82d2b9a7b64db435dc4400c693964bd24dbf0")
  , ("documents/engineering/low_code_ui_workflow_lifting.md", "85dd4256b07932a4476e50abc9e4f8a341138ee5cddc842c37777300230c71bd")
  , ("documents/engineering/migration_doctrine.md", "d788f15cd5c1595e512b227b4be575492ce2cda9acc9630ce50e4ae5389faeb7")
  , ("documents/engineering/monitoring_doctrine.md", "58dd53c4ce5c3b6544872c3625808f08769b7e3321839e9183a6d333121cef77")
  , ("documents/engineering/namespace_layout_doctrine.md", "05f4bc3d9c035266e9beef8f93a6e21401309e20bf8d3f0eb175406c8534bb8b")
  , ("documents/engineering/network_fabric_doctrine.md", "d736c1c6093feaf6cf51cd8c942c19686b215781ed045d555f253fa35e65e9cf")
  , ("documents/engineering/platform_services_doctrine.md", "6af93e6ecc94c3fca9550f263da4836e1aa2dd6a808174b5d35c97067414adb1")
  , ("documents/engineering/pulsar_client_doctrine.md", "b8a2e4d59032f813de33a640d920079b5328e741867eb18c6ebfc7fa9f4a41a5")
  , ("documents/engineering/pulumi_iac_doctrine.md", "a1e8d28ffee34d49beb1664d8cbba495005a20de858bc9d20b418bca60749a25")
  , ("documents/engineering/readiness_ordering_doctrine.md", "b02574bf8835fd8aa9c5d3bfd731d1ae863d1e552ace0abdcb5514c818ae689f")
  , ("documents/engineering/release_lifecycle_doctrine.md", "5906f3405841ce73a5472daa0b8ca2ef0a09026170f0d940b70fe59354460ae8")
  , ("documents/engineering/repository_layout_doctrine.md", "34d141a7ae7b006522b0af7469807344eec1d7d402cc11507f07d82b045d1ffe")
  , ("documents/engineering/resource_capacity_construction.md", "674b1ebd497cd0382b38b0a04fcdb5a8a4a90d453d9bb8ad29ffe8b25c8c0f89")
  , ("documents/engineering/resource_capacity_doctrine.md", "b5f5497fdc6f9aee18723d04076b36faaeae8e03ee01935048309d0104b7ac2f")
  , ("documents/engineering/resource_capacity_folds.md", "f3df27eca82927dbdb57c5bc681748d1121c9bc797427ae61f0115b1149a5287")
  , ("documents/engineering/resource_capacity_sources.md", "86ed60c9e47659782c1207a119d9a8d54fa13a2e69fbfb32e9f9fc18ea27035c")
  , ("documents/engineering/resource_capacity_storage.md", "2f8196603a45b3a454179bbace9737bbce0a8fb2c2381b1db3be7dc0133a9c55")
  , ("documents/engineering/resource_capacity_types.md", "1b9bae6cccc06701cf85325c02dae96b948c93b233c8983a31069f2722d7591f")
  , ("documents/engineering/service_capability_doctrine.md", "c92c2c2bacc460e4c8c81be823bb079aa342fb5a78889b9f3004095ea19e5a05")
  , ("documents/engineering/single_logical_data_plane_doctrine.md", "063d3ad25d55970c90c705545aedf30d49fe0e586951ed24112bf6abf97a338f")
  , ("documents/engineering/storage_lifecycle_doctrine.md", "3fc96dae95e111340de0b3d63f4353b40c891b90f543e83fe8422750285cf7da")
  , ("documents/engineering/substrate_doctrine.md", "08a84054e0adf457f8174ca30e5f87f9023cc9007260a4d07be88996a4c6fd31")
  , ("documents/engineering/tenancy_doctrine.md", "b4186531aab2dadb727e08ae629a8225db9fb69007ccc1e4c6a0bf28f8148bf4")
  , ("documents/engineering/testing_doctrine.md", "0961188bf6d7ddf0c27491d42d326fc1139acb03e1378b10018c66570a95615e")
  , ("documents/engineering/testing_failure_iteration.md", "7ffb6c73b06d5782d9cb728391512278ee438a5c6be0a426aafc815fdfbcba0f")
  , ("documents/engineering/testing_spoof_resistance.md", "66eb1e6ddb37911043564e187cd003868572d1580f9276206d5c1bbc1fbe18b8")
  , ("documents/engineering/ui_realtime_coordination_doctrine.md", "9fecf485ec7498ac6f5cec168c4832e03380f3ef036cfc7076c3c845accdfc1a")
  , ("documents/engineering/validation_frame_doctrine.md", "f9c277ead8e661ddd396e91c55abe809a6669e0dff8c8f442192e46c57cd64f8")
  , ("documents/engineering/vault_pki_doctrine.md", "68f754230ec2c14ae9a259387c24b69fb3a55a7c4685f54ee67ecb96707ad2f8")
  , ("documents/engineering/workflow_calculus_doctrine.md", "c39af56f17e3f7372817b0c2cbc0d044cd9f5cc7ac1a6d6c5a5c9768bbcd5cca")
  , ("documents/glossary.md", "a7f8575f3920ae1cf54af0eba42dfce7e7b600fdac6351fa545fa31840f6742f")
  , ("documents/illegal_state/illegal_state_capability_messaging.md", "dc2556a741a3e265676e262cbb64736102838a9fe569603ae8fca1d62d4c0e7c")
  , ("documents/illegal_state/illegal_state_catalog.md", "cab1abb0247b81fa72e2c34e8b98388675948f9f981ffa1f4b8bfce663f0c4e8")
  , ("documents/illegal_state/illegal_state_lifecycle.md", "2cb53c5041c3b28c3cc41cd2bf5c4ef714261fe6ef979f95a5af9bcc3073de11")
  , ("documents/illegal_state/illegal_state_ml_asset.md", "d5717c12cd062e79c740a0b003ece410ce4bdce55c7e8b75b7aa58aca30a5529")
  , ("documents/illegal_state/illegal_state_multicluster.md", "7978ca6085926861dd61d86648b14e9941a1f1467a34de9f21ea659402f7f885")
  , ("documents/illegal_state/illegal_state_security.md", "aae8629293fbf7de938f940e84c8f9b732aa1b18ef51d5b60c2969c1c15ceb77")
  , ("documents/illegal_state/illegal_state_storage.md", "a98c44bdf8734d150c672c277671e380af962351e876646ab3bc751d59ed7c56")
  , ("documents/illegal_state/illegal_state_techniques.md", "718ea31432d1aa94bdd2d1372d9f998ec5b86a91276add101c67fc5ee740610c")
  , ("documents/illegal_state/illegal_state_tenancy.md", "735f3ef6ddc7946352d0c38a5cafd1b97395942f75d5d18b37d6df93e27c1718")
  , ("documents/illegal_state/illegal_state_topology.md", "7b43fd498396d8a563a939ab47f6ad1328c4922a70ccadf02099a0c5fd41c2e6")
  , ("documents/reading_order.md", "2f78e6adafebcb9e79ae0de2f0ba0521499fb245635ee5690ded1255763a1b31")
  ]

-- Independent admission expectations for the narrow tracked evidence class.
-- In particular, a known generation and phase do not admit another filename.
expectedEvidencePaths :: [(Text, Text)]
expectedEvidencePaths =
  [ ("receipt", "admitted")
  , ("receipt-hash", "admitted")
  , ("candidate", "admitted")
  , ("kill-table", "admitted")
  , ("outcome", "admitted")
  , ("oracle-ledger", "admitted")
  , ("observer", "admitted")
  , ("last-phase", "admitted")
  , ("void", "admitted")
  , ("void-last-phase", "admitted")
  , ("void-missing-suffix", "refused")
  , ("void-sidecar", "refused")
  , ("void-markdown", "refused")
  , ("void-extra-child", "refused")
  , ("void-short-generation", "refused")
  , ("void-uppercase-generation", "refused")
  , ("void-short-target", "refused")
  , ("void-uppercase-target", "refused")
  , ("void-short-digest", "refused")
  , ("void-uppercase-digest", "refused")
  , ("void-unregistered-phase", "refused")
  , ("void-unpadded-phase", "refused")
  , ("void-traversal", "refused")
  , ("void-absolute", "refused")
  , ("void-backslash", "refused")
  , ("foreign-source", "refused")
  , ("sibling-tsv", "refused")
  , ("unknown-file", "refused")
  , ("markdown", "refused")
  , ("shell", "refused")
  , ("extra-child", "refused")
  , ("short-generation", "refused")
  , ("uppercase-generation", "refused")
  , ("short-digest", "refused")
  , ("uppercase-digest", "refused")
  , ("missing-bundle-digest", "refused")
  , ("short-bundle-digest", "refused")
  , ("uppercase-bundle-digest", "refused")
  , ("unregistered-phase", "refused")
  , ("unpadded-phase", "refused")
  , ("traversal", "refused")
  , ("absolute", "refused")
  , ("backslash", "refused")
  ]

-- | The frozen set of documentation_standards.md section 17: every governed document under
-- documents/ except the decision log, AGENTS.md, the three plan rulebooks, and the register.
expectedFrozen :: [Text]
expectedFrozen =
  [ "AGENTS.md"
  , "DEVELOPMENT_PLAN/development_plan_gate_integrity.md"
  , "DEVELOPMENT_PLAN/development_plan_phase_model.md"
  , "DEVELOPMENT_PLAN/development_plan_standards.md"
  , "DEVELOPMENT_PLAN/legacy_tracking_for_deletion.md"
  , "documents/README.md"
  , "documents/documentation_standards.md"
  , "documents/glossary.md"
  , "documents/reading_order.md"
  , "documents/engineering/README.md"
  , "documents/engineering/app_vs_deployment_doctrine.md"
  , "documents/engineering/apple_metal_headless_builds.md"
  , "documents/engineering/backup_recovery_doctrine.md"
  , "documents/engineering/behavioural_verification_doctrine.md"
  , "documents/engineering/bootstrap_sequence_doctrine.md"
  , "documents/engineering/browser_offline_runtime_doctrine.md"
  , "documents/engineering/capability_extension_doctrine.md"
  , "documents/engineering/chaos_failover_doctrine.md"
  , "documents/engineering/chaos_failover_second_axis.md"
  , "documents/engineering/chaos_failover_worked_examples.md"
  , "documents/engineering/cluster_lifecycle_doctrine.md"
  , "documents/engineering/cluster_topology_doctrine.md"
  , "documents/engineering/conformance_harness_doctrine.md"
  , "documents/engineering/consistency_pacelc_doctrine.md"
  , "documents/engineering/content_addressing_determinism.md"
  , "documents/engineering/content_addressing_doctrine.md"
  , "documents/engineering/daemon_topology_doctrine.md"
  , "documents/engineering/deterministic_simulation_doctrine.md"
  , "documents/engineering/diagram_conventions.md"
  , "documents/engineering/dsl_doctrine.md"
  , "documents/engineering/evidence_calculus_doctrine.md"
  , "documents/engineering/extension_conformance_doctrine.md"
  , "documents/engineering/extension_conformance_laws.md"
  , "documents/engineering/extension_conformance_security.md"
  , "documents/engineering/extension_conformance_transactions.md"
  , "documents/engineering/formal_model_doctrine.md"
  , "documents/engineering/gate_runner_doctrine.md"
  , "documents/engineering/gateway_migration_doctrine.md"
  , "documents/engineering/gateway_migration_model_doctrine.md"
  , "documents/engineering/generated_artifacts_doctrine.md"
  , "documents/engineering/host_cluster_comms_doctrine.md"
  , "documents/engineering/image_build_doctrine.md"
  , "documents/engineering/inforcespec_migration_doctrine.md"
  , "documents/engineering/jit_artifact_doctrine.md"
  , "documents/engineering/jit_budget_doctrine.md"
  , "documents/engineering/lift_and_compose_doctrine.md"
  , "documents/engineering/low_code_ui_runtime_doctrine.md"
  , "documents/engineering/low_code_ui_workflow_lifting.md"
  , "documents/engineering/manifest_generation_doctrine.md"
  , "documents/engineering/migration_doctrine.md"
  , "documents/engineering/monitoring_doctrine.md"
  , "documents/engineering/namespace_layout_doctrine.md"
  , "documents/engineering/network_fabric_doctrine.md"
  , "documents/engineering/platform_services_doctrine.md"
  , "documents/engineering/preflight_validation_doctrine.md"
  , "documents/engineering/pulsar_client_doctrine.md"
  , "documents/engineering/pulumi_ebs_credential_model.md"
  , "documents/engineering/pulumi_iac_doctrine.md"
  , "documents/engineering/readiness_ordering_doctrine.md"
  , "documents/engineering/release_lifecycle_doctrine.md"
  , "documents/engineering/repository_layout_doctrine.md"
  , "documents/engineering/resource_capacity_construction.md"
  , "documents/engineering/resource_capacity_doctrine.md"
  , "documents/engineering/resource_capacity_folds.md"
  , "documents/engineering/resource_capacity_schema.md"
  , "documents/engineering/resource_capacity_sources.md"
  , "documents/engineering/resource_capacity_storage.md"
  , "documents/engineering/resource_capacity_types.md"
  , "documents/engineering/service_capability_doctrine.md"
  , "documents/engineering/single_logical_data_plane_doctrine.md"
  , "documents/engineering/storage_lifecycle_doctrine.md"
  , "documents/engineering/substrate_doctrine.md"
  , "documents/engineering/substrate_node_inventory.md"
  , "documents/engineering/tenancy_doctrine.md"
  , "documents/engineering/test_derivation_analysis.md"
  , "documents/engineering/testing_doctrine.md"
  , "documents/engineering/testing_failure_iteration.md"
  , "documents/engineering/testing_spoof_resistance.md"
  , "documents/engineering/ui_realtime_coordination_doctrine.md"
  , "documents/engineering/validation_frame_doctrine.md"
  , "documents/engineering/vault_pki_doctrine.md"
  , "documents/engineering/workflow_calculus_doctrine.md"
  , "documents/illegal_state/README.md"
  , "documents/illegal_state/illegal_state_capability_messaging.md"
  , "documents/illegal_state/illegal_state_capacity.md"
  , "documents/illegal_state/illegal_state_catalog.md"
  , "documents/illegal_state/illegal_state_lifecycle.md"
  , "documents/illegal_state/illegal_state_ml_asset.md"
  , "documents/illegal_state/illegal_state_multicluster.md"
  , "documents/illegal_state/illegal_state_security.md"
  , "documents/illegal_state/illegal_state_storage.md"
  , "documents/illegal_state/illegal_state_techniques.md"
  , "documents/illegal_state/illegal_state_tenancy.md"
  , "documents/illegal_state/illegal_state_topology.md"
  ]
