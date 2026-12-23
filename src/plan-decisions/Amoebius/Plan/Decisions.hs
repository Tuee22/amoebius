{-# LANGUAGE OverloadedStrings #-}

-- | The frozen governance baseline: the closed set of documents whose bodies change
-- only through a decision-log entry, each with the SHA-256 of its bytes with the
-- @**Referenced by**:@ line removed and the entry that last amended it
-- (@documentation_standards.md@ section 17 and the decision log).
--
-- This module is data. Comparing the baseline with the tree, and refusing a body
-- change that lands without an entry, is the documentation checker's work.
module Amoebius.Plan.Decisions
  ( DecisionId (..)
  , FrozenRow (..)
  , allDecisionIds
  , decisionLogPath
  , frozenBaseline
  , frozenPaths
  , parseDecisionId
  , renderDecisionId
  ) where

import Data.Text (Text)

-- | Every entry of the decision log, in identifier order. The log is append-only, so
-- this enumeration only grows.
data DecisionId
  = DL0001
  | DL0002
  | DL0003
  | DL0004
  | DL0005
  | DL0006
  | DL0007
  | DL0008
  | DL0009
  | DL0010
  | DL0011
  | DL0012
  | DL0013
  | DL0014
  | DL0015
  | DL0016
  | DL0017
  | DL0018
  | DL0019
  | DL0020
  | DL0021
  | DL0022
  | DL0023
  | DL0024
  | DL0025
  | DL0026
  | DL0027
  | DL0028
  | DL0029
  | DL0030
  | DL0031
  | DL0032
  | DL0033
  | DL0034
  | DL0035
  | DL0036
  | DL0037
  | DL0038
  | DL0039
  | DL0040
  | DL0041
  | DL0042
  | DL0043
  | DL0044
  | DL0045
  | DL0046
  | DL0047
  | DL0048
  | DL0049
  | DL0050
  | DL0051
  | DL0052
  | DL0053
  | DL0054
  | DL0055
  | DL0056
  | DL0057
  | DL0058
  | DL0059
  | DL0060
  | DL0061
  | DL0062
  | DL0063
  | DL0064
  | DL0065
  | DL0066
  | DL0067
  | DL0068
  | DL0069
  | DL0070
  | DL0071
  deriving (Bounded, Enum, Eq, Ord, Show)

allDecisionIds :: [DecisionId]
allDecisionIds = [minBound .. maxBound]

renderDecisionId :: DecisionId -> Text
renderDecisionId identifier = case identifier of
  DL0001 -> "DL-0001"
  DL0002 -> "DL-0002"
  DL0003 -> "DL-0003"
  DL0004 -> "DL-0004"
  DL0005 -> "DL-0005"
  DL0006 -> "DL-0006"
  DL0007 -> "DL-0007"
  DL0008 -> "DL-0008"
  DL0009 -> "DL-0009"
  DL0010 -> "DL-0010"
  DL0011 -> "DL-0011"
  DL0012 -> "DL-0012"
  DL0013 -> "DL-0013"
  DL0014 -> "DL-0014"
  DL0015 -> "DL-0015"
  DL0016 -> "DL-0016"
  DL0017 -> "DL-0017"
  DL0018 -> "DL-0018"
  DL0019 -> "DL-0019"
  DL0020 -> "DL-0020"
  DL0021 -> "DL-0021"
  DL0022 -> "DL-0022"
  DL0023 -> "DL-0023"
  DL0024 -> "DL-0024"
  DL0025 -> "DL-0025"
  DL0026 -> "DL-0026"
  DL0027 -> "DL-0027"
  DL0028 -> "DL-0028"
  DL0029 -> "DL-0029"
  DL0030 -> "DL-0030"
  DL0031 -> "DL-0031"
  DL0032 -> "DL-0032"
  DL0033 -> "DL-0033"
  DL0034 -> "DL-0034"
  DL0035 -> "DL-0035"
  DL0036 -> "DL-0036"
  DL0037 -> "DL-0037"
  DL0038 -> "DL-0038"
  DL0039 -> "DL-0039"
  DL0040 -> "DL-0040"
  DL0041 -> "DL-0041"
  DL0042 -> "DL-0042"
  DL0043 -> "DL-0043"
  DL0044 -> "DL-0044"
  DL0045 -> "DL-0045"
  DL0046 -> "DL-0046"
  DL0047 -> "DL-0047"
  DL0048 -> "DL-0048"
  DL0049 -> "DL-0049"
  DL0050 -> "DL-0050"
  DL0051 -> "DL-0051"
  DL0052 -> "DL-0052"
  DL0053 -> "DL-0053"
  DL0054 -> "DL-0054"
  DL0055 -> "DL-0055"
  DL0056 -> "DL-0056"
  DL0057 -> "DL-0057"
  DL0058 -> "DL-0058"
  DL0059 -> "DL-0059"
  DL0060 -> "DL-0060"
  DL0061 -> "DL-0061"
  DL0062 -> "DL-0062"
  DL0063 -> "DL-0063"
  DL0064 -> "DL-0064"
  DL0065 -> "DL-0065"
  DL0066 -> "DL-0066"
  DL0067 -> "DL-0067"
  DL0068 -> "DL-0068"
  DL0069 -> "DL-0069"
  DL0070 -> "DL-0070"
  DL0071 -> "DL-0071"

parseDecisionId :: Text -> Maybe DecisionId
parseDecisionId rendered =
  case [identifier | identifier <- allDecisionIds, renderDecisionId identifier == rendered] of
    [identifier] -> Just identifier
    _ -> Nothing

-- | The log itself is exempt from whole-file comparison; its entries are digested one by one.
decisionLogPath :: FilePath
decisionLogPath = "documents/decision_log.md"

data FrozenRow = FrozenRow
  { frozenPath :: FilePath
  , frozenDigest :: Text
  , frozenDecision :: DecisionId
  }
  deriving (Eq, Ord, Show)

frozenPaths :: [FilePath]
frozenPaths = map frozenPath frozenBaseline

-- | One row per frozen path, in path order. The digest is the lowercase SHA-256 of the
-- file bytes with the single @**Referenced by**:@ line (and its newline) removed.
frozenBaseline :: [FrozenRow]
frozenBaseline =
  [ FrozenRow "documents/README.md" "52457a50a9e279d1190bf63ac5d6ff0097a4f4f4cdc1fb6f6a5d535333c0a32a" DL0006
  , FrozenRow "documents/documentation_standards.md" "895dec75ab230dc3e60759479dbfb78b812c184d934df79dacbee32d30a78ed7" DL0047
  , FrozenRow "documents/engineering/README.md" "698c7a2e4aaeeccc0a0e8d0893071842d40fc50e68c5eeb3bc31917eaf71c7da" DL0052
  , FrozenRow "documents/engineering/app_vs_deployment_doctrine.md" "e6b32e6f71f16338c4132458bd610ba849a755146b009e79479ee856da6fcb06" DL0053
  , FrozenRow "documents/engineering/apple_metal_headless_builds.md" "1a96df99c759ab44f0667b5c1d92003ca4cdd6da400311814721fa6ae638475f" DL0053
  , FrozenRow "documents/engineering/backup_recovery_doctrine.md" "b1fd686764bbdb672db5299707105b6772b98bfbf8f86db7089e7ec19d8440f6" DL0053
  , FrozenRow "documents/engineering/behavioural_verification_doctrine.md" "80054d24afbc2642a08023841a9a1e9abd29019ebff06d86957603ad0f78507b" DL0006
  , FrozenRow "documents/engineering/bootstrap_sequence_doctrine.md" "b6785cb93ad84b11fa8b871c606fb00cc9d86fc7ebf25ed5d4f9ade7781a46fe" DL0053
  , FrozenRow "documents/engineering/browser_offline_runtime_doctrine.md" "7af404f6c058114d2839e36dc6d6b2809b3c5ccbcb4c869ae83794b39c985202" DL0006
  , FrozenRow "documents/engineering/capability_extension_doctrine.md" "07fd7a9ebfe84831461bb0d0f144589482d65fdfa7104265433410cf47081aeb" DL0053
  , FrozenRow "documents/engineering/chaos_failover_doctrine.md" "a456bbf335dd32568e724b58e45fbf9725753aac27f66eb1c9b6ae07db92eadd" DL0054
  , FrozenRow "documents/engineering/chaos_failover_second_axis.md" "24872c91a23322fa8b55143849c86371669cf4e2e82ebacd1a90668ae2b93080" DL0054
  , FrozenRow "documents/engineering/chaos_failover_worked_examples.md" "e949b90ff2f0571d03e35d1076b05b6f2f5b5f99d592854fed5f175dc43b0549" DL0054
  , FrozenRow "documents/engineering/cluster_lifecycle_doctrine.md" "3dba356a100a6b1c07279e2c3d816c44935380addd6611e78a8e945d2c7f1290" DL0054
  , FrozenRow "documents/engineering/cluster_topology_doctrine.md" "419dceb051712132a0f2fcb28c91481a612d1544db56164cb7d8bd12c708b4eb" DL0068
  , FrozenRow "documents/engineering/conformance_harness_doctrine.md" "b9c0044ae6cd81b00a31edb803504c3f0c8e33aba0258d4f25612099e6e94b9d" DL0007
  , FrozenRow "documents/engineering/consistency_pacelc_doctrine.md" "18afce4ff586ee57ba39b4f74ad003dbec4bb3ff6ea67086a21937d312ad0ae7" DL0006
  , FrozenRow "documents/engineering/content_addressing_determinism.md" "3d36501fc1613beb80906268176aec70acb02f53f8a96217a8a0bcc0af6aa77e" DL0055
  , FrozenRow "documents/engineering/content_addressing_doctrine.md" "b347ea9e583833a6568acff3a4c19bb33d5ab41663a29c756fea31ec10ef2ada" DL0055
  , FrozenRow "documents/engineering/daemon_topology_doctrine.md" "8c8f8ce67d87d66fc5c94a961c1ec28d5efc23ab7b8e2f62014767bedfe06137" DL0055
  , FrozenRow "documents/engineering/deterministic_simulation_doctrine.md" "ab1be2a0659454c0372388b39d2a2fa8ae7d58ef157957da2a13295b79e5fc62" DL0055
  , FrozenRow "documents/engineering/diagram_conventions.md" "ad8b81272a04ad13a89bfb9c9b50bae8189929daa7725e2f4ef97a9f9a16137f" DL0006
  , FrozenRow "documents/engineering/dsl_doctrine.md" "bc9deb1bb66a0b178dcca8913d4bc01539b0d36ac3381cf858f78bde3143dcaa" DL0068
  , FrozenRow "documents/engineering/evidence_calculus_doctrine.md" "cacbe3ead801e4096d86381c2af4d9fe72e7606733cc70e04b388cec29132f83" DL0006
  , FrozenRow "documents/engineering/extension_conformance_doctrine.md" "fff6ab90d9326aa71bf9a2132f1b45de1c573fe2975a9796b37cf000bd807980" DL0030
  , FrozenRow "documents/engineering/extension_conformance_laws.md" "338f3b6d363ddbd7fd23f1ce6d472a7153f99d6e64c5325fdd0d85d171685ff5" DL0006
  , FrozenRow "documents/engineering/extension_conformance_security.md" "fd89f3716a43409bd4f7e2042929c83c79f1c4ada2d8a7bdb81c86e5ec389521" DL0006
  , FrozenRow "documents/engineering/extension_conformance_transactions.md" "2f8290034758aaee3ded83ee09b2bcbd4d8696fe5915de57e20ac1eb92321f81" DL0006
  , FrozenRow "documents/engineering/formal_model_doctrine.md" "fef5d866d41cb5c497167c4ca6750979fa5a97a84956ba2271bf30145f7f8a88" DL0056
  , FrozenRow "documents/engineering/gate_runner_doctrine.md" "1280d6ed252d6a0ebd858d1943524d07fa530b309a7c5998c9f80f8244369922" DL0056
  , FrozenRow "documents/engineering/gateway_migration_doctrine.md" "1e57394281d1cd8c3d0468a799eb8f24eb5c65d630258073af2ce894bfd798a0" DL0056
  , FrozenRow "documents/engineering/gateway_migration_model_doctrine.md" "92cea3e74cf975d0a0ff104bcbb26aee0af624c1dfede0a3bf3d6825a27331ee" DL0056
  , FrozenRow "documents/engineering/generated_artifacts_doctrine.md" "ed884beacc690c0c66bd5c5b310f7b611a969a1aa3ea628e70b3c732a30a94fa" DL0056
  , FrozenRow "documents/engineering/host_cluster_comms_doctrine.md" "344d1a7d284df123a9b92b292c0b1244cada60803e000f4437d3197e8b0164ca" DL0057
  , FrozenRow "documents/engineering/image_build_doctrine.md" "f2064b12bb91a4cca92389b79f0ebde183590ca759cbdaf47e9f0c2930f024eb" DL0070
  , FrozenRow "documents/engineering/inforcespec_migration_doctrine.md" "a7dfa2e79cc807d127d9ef5788fb731103a2c1db0932582ece54a294a122368b" DL0057
  , FrozenRow "documents/engineering/jit_artifact_doctrine.md" "6c07a4517944625ac92a1fdd1d311175927b68aa1b0970b29f9be52671aee07c" DL0006
  , FrozenRow "documents/engineering/jit_budget_doctrine.md" "b02911d3c3b6c6ea1d6567c4c0d67ae6a75bef585524b081c24f2dfd26d5e9f4" DL0006
  , FrozenRow "documents/engineering/lift_and_compose_doctrine.md" "14bf5f574d70c85e463156a317588674b86edf32218f0123c79f4c78520eacdf" DL0057
  , FrozenRow "documents/engineering/low_code_ui_runtime_doctrine.md" "3ba0d6471b57634eb4eacce77fa82d2b9a7b64db435dc4400c693964bd24dbf0" DL0057
  , FrozenRow "documents/engineering/low_code_ui_workflow_lifting.md" "85dd4256b07932a4476e50abc9e4f8a341138ee5cddc842c37777300230c71bd" DL0058
  , FrozenRow "documents/engineering/manifest_generation_doctrine.md" "9c6222f20d067109709edb17f6a92b26feb797c5999d8274aefd3e546e348de8" DL0011
  , FrozenRow "documents/engineering/migration_doctrine.md" "d788f15cd5c1595e512b227b4be575492ce2cda9acc9630ce50e4ae5389faeb7" DL0058
  , FrozenRow "documents/engineering/monitoring_doctrine.md" "58dd53c4ce5c3b6544872c3625808f08769b7e3321839e9183a6d333121cef77" DL0058
  , FrozenRow "documents/engineering/namespace_layout_doctrine.md" "05f4bc3d9c035266e9beef8f93a6e21401309e20bf8d3f0eb175406c8534bb8b" DL0058
  , FrozenRow "documents/engineering/network_fabric_doctrine.md" "d736c1c6093feaf6cf51cd8c942c19686b215781ed045d555f253fa35e65e9cf" DL0058
  , FrozenRow "documents/engineering/platform_services_doctrine.md" "6af93e6ecc94c3fca9550f263da4836e1aa2dd6a808174b5d35c97067414adb1" DL0059
  , FrozenRow "documents/engineering/preflight_validation_doctrine.md" "978279404051b3747d73e4e49ec738e809749796819af5f23b00635a27ee1a2a" DL0006
  , FrozenRow "documents/engineering/pulsar_client_doctrine.md" "b8a2e4d59032f813de33a640d920079b5328e741867eb18c6ebfc7fa9f4a41a5" DL0059
  , FrozenRow "documents/engineering/pulumi_ebs_credential_model.md" "430e63f62e24e5cd2476a7e0c061b3807a370cbfef370d1a093972e2c966c7eb" DL0006
  , FrozenRow "documents/engineering/pulumi_iac_doctrine.md" "a1e8d28ffee34d49beb1664d8cbba495005a20de858bc9d20b418bca60749a25" DL0069
  , FrozenRow "documents/engineering/readiness_ordering_doctrine.md" "b02574bf8835fd8aa9c5d3bfd731d1ae863d1e552ace0abdcb5514c818ae689f" DL0059
  , FrozenRow "documents/engineering/release_lifecycle_doctrine.md" "5906f3405841ce73a5472daa0b8ca2ef0a09026170f0d940b70fe59354460ae8" DL0059
  , FrozenRow "documents/engineering/repository_layout_doctrine.md" "34d141a7ae7b006522b0af7469807344eec1d7d402cc11507f07d82b045d1ffe" DL0060
  , FrozenRow "documents/engineering/resource_capacity_construction.md" "674b1ebd497cd0382b38b0a04fcdb5a8a4a90d453d9bb8ad29ffe8b25c8c0f89" DL0060
  , FrozenRow "documents/engineering/resource_capacity_doctrine.md" "b5f5497fdc6f9aee18723d04076b36faaeae8e03ee01935048309d0104b7ac2f" DL0068
  , FrozenRow "documents/engineering/resource_capacity_folds.md" "f3df27eca82927dbdb57c5bc681748d1121c9bc797427ae61f0115b1149a5287" DL0068
  , FrozenRow "documents/engineering/resource_capacity_schema.md" "e07bcc3a766265773fb7885815ddf753937c1e8b94aa67674ad46aad695a65e6" DL0006
  , FrozenRow "documents/engineering/resource_capacity_sources.md" "86ed60c9e47659782c1207a119d9a8d54fa13a2e69fbfb32e9f9fc18ea27035c" DL0060
  , FrozenRow "documents/engineering/resource_capacity_storage.md" "2f8196603a45b3a454179bbace9737bbce0a8fb2c2381b1db3be7dc0133a9c55" DL0061
  , FrozenRow "documents/engineering/resource_capacity_types.md" "1b9bae6cccc06701cf85325c02dae96b948c93b233c8983a31069f2722d7591f" DL0061
  , FrozenRow "documents/engineering/service_capability_doctrine.md" "c92c2c2bacc460e4c8c81be823bb079aa342fb5a78889b9f3004095ea19e5a05" DL0067
  , FrozenRow "documents/engineering/single_logical_data_plane_doctrine.md" "063d3ad25d55970c90c705545aedf30d49fe0e586951ed24112bf6abf97a338f" DL0061
  , FrozenRow "documents/engineering/storage_lifecycle_doctrine.md" "3fc96dae95e111340de0b3d63f4353b40c891b90f543e83fe8422750285cf7da" DL0061
  , FrozenRow "documents/engineering/substrate_doctrine.md" "08a84054e0adf457f8174ca30e5f87f9023cc9007260a4d07be88996a4c6fd31" DL0062
  , FrozenRow "documents/engineering/substrate_node_inventory.md" "1ad803874233ddb00b712d199293e9662f26404cdf44f1f4629de736fabfc4e1" DL0006
  , FrozenRow "documents/engineering/tenancy_doctrine.md" "b4186531aab2dadb727e08ae629a8225db9fb69007ccc1e4c6a0bf28f8148bf4" DL0062
  , FrozenRow "documents/engineering/test_derivation_analysis.md" "a1e66c2df7273a5b180a2b8fa79c89e68cc9a04a539070bcd76a1a05f7338583" DL0006
  , FrozenRow "documents/engineering/testing_doctrine.md" "0961188bf6d7ddf0c27491d42d326fc1139acb03e1378b10018c66570a95615e" DL0067
  , FrozenRow "documents/engineering/testing_failure_iteration.md" "7ffb6c73b06d5782d9cb728391512278ee438a5c6be0a426aafc815fdfbcba0f" DL0046
  , FrozenRow "documents/engineering/testing_spoof_resistance.md" "66eb1e6ddb37911043564e187cd003868572d1580f9276206d5c1bbc1fbe18b8" DL0062
  , FrozenRow "documents/engineering/ui_realtime_coordination_doctrine.md" "9fecf485ec7498ac6f5cec168c4832e03380f3ef036cfc7076c3c845accdfc1a" DL0062
  , FrozenRow "documents/engineering/validation_frame_doctrine.md" "f9c277ead8e661ddd396e91c55abe809a6669e0dff8c8f442192e46c57cd64f8" DL0062
  , FrozenRow "documents/engineering/vault_pki_doctrine.md" "68f754230ec2c14ae9a259387c24b69fb3a55a7c4685f54ee67ecb96707ad2f8" DL0063
  , FrozenRow "documents/engineering/workflow_calculus_doctrine.md" "c39af56f17e3f7372817b0c2cbc0d044cd9f5cc7ac1a6d6c5a5c9768bbcd5cca" DL0030
  , FrozenRow "documents/glossary.md" "a7f8575f3920ae1cf54af0eba42dfce7e7b600fdac6351fa545fa31840f6742f" DL0046
  , FrozenRow "documents/illegal_state/README.md" "b3bd7f21b077e7d549f8e2bb749648b77de1323e769908949571de2a95d900bc" DL0006
  , FrozenRow "documents/illegal_state/illegal_state_capability_messaging.md" "dc2556a741a3e265676e262cbb64736102838a9fe569603ae8fca1d62d4c0e7c" DL0063
  , FrozenRow "documents/illegal_state/illegal_state_capacity.md" "0b783412648e4fe93615bbc8f836832c323ce2b7718eae69d0b2d1cd984159a2" DL0006
  , FrozenRow "documents/illegal_state/illegal_state_catalog.md" "cab1abb0247b81fa72e2c34e8b98388675948f9f981ffa1f4b8bfce663f0c4e8" DL0063
  , FrozenRow "documents/illegal_state/illegal_state_lifecycle.md" "2cb53c5041c3b28c3cc41cd2bf5c4ef714261fe6ef979f95a5af9bcc3073de11" DL0063
  , FrozenRow "documents/illegal_state/illegal_state_ml_asset.md" "d5717c12cd062e79c740a0b003ece410ce4bdce55c7e8b75b7aa58aca30a5529" DL0063
  , FrozenRow "documents/illegal_state/illegal_state_multicluster.md" "7978ca6085926861dd61d86648b14e9941a1f1467a34de9f21ea659402f7f885" DL0064
  , FrozenRow "documents/illegal_state/illegal_state_security.md" "aae8629293fbf7de938f940e84c8f9b732aa1b18ef51d5b60c2969c1c15ceb77" DL0064
  , FrozenRow "documents/illegal_state/illegal_state_storage.md" "a98c44bdf8734d150c672c277671e380af962351e876646ab3bc751d59ed7c56" DL0064
  , FrozenRow "documents/illegal_state/illegal_state_techniques.md" "718ea31432d1aa94bdd2d1372d9f998ec5b86a91276add101c67fc5ee740610c" DL0064
  , FrozenRow "documents/illegal_state/illegal_state_tenancy.md" "735f3ef6ddc7946352d0c38a5cafd1b97395942f75d5d18b37d6df93e27c1718" DL0064
  , FrozenRow "documents/illegal_state/illegal_state_topology.md" "7b43fd498396d8a563a939ab47f6ad1328c4922a70ccadf02099a0c5fd41c2e6" DL0065
  , FrozenRow "documents/reading_order.md" "2f78e6adafebcb9e79ae0de2f0ba0521499fb245635ee5690ded1255763a1b31" DL0047
  , FrozenRow "AGENTS.md" "e99694d4dcf379c16fedd4181d7c8155aa7b5447895fca173d4aae34f3fe7e6b" DL0048
  , FrozenRow "DEVELOPMENT_PLAN/development_plan_standards.md" "2aa02cd63cf474cf8820b8b103d5d7f553ee544bac0b4ff6c20246c6cb71d7a4" DL0052
  , FrozenRow "DEVELOPMENT_PLAN/development_plan_phase_model.md" "5b0f960f8a7a684195e335a5e46b2a0ecf41ec18a23c41c3bcedd166d83297cb" DL0052
  , FrozenRow "DEVELOPMENT_PLAN/development_plan_gate_integrity.md" "7f4d8acf3ee10d61abc61195c8e0b2f284cfeedc73bf2dce021d6e9b1bcd14b3" DL0052
  , FrozenRow "DEVELOPMENT_PLAN/legacy_tracking_for_deletion.md" "ba8d0f476b9504686df3d6b668057bf92da2ff9c163ed9dffb738d988b7408a6" DL0071
  ]
