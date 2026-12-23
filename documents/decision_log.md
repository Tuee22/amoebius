# Decision Log

> **Purpose**: Keep the one append-only register of design decisions that change frozen doctrine or the plan, each naming what it decided, what it rejected, and which documents it amends.
> **Read this if**: a doctrine or plan-rulebook sentence must change, or the reason a document says what it says is needed.

This document records decisions. It is not the legacy register, which explains active repository divergence,
and it is not the status tracker, which reports the validation frontier. A reader needs only the
[documentation standards](./documentation_standards.md) to use it.

<details>
<summary>Link-graph metadata</summary>

**Status**: Authoritative source
**Supersedes**: N/A
**Referenced by**: AGENTS.md, DEVELOPMENT_PLAN/README.md, DEVELOPMENT_PLAN/development_plan_gate_integrity.md, DEVELOPMENT_PLAN/development_plan_phase_model.md, DEVELOPMENT_PLAN/development_plan_standards.md, DEVELOPMENT_PLAN/later_phases.md, DEVELOPMENT_PLAN/legacy_tracking_for_deletion.md, DEVELOPMENT_PLAN/overview.md, DEVELOPMENT_PLAN/phase_00_documentation_suite.md, DEVELOPMENT_PLAN/phase_01_toolchain_spike.md, DEVELOPMENT_PLAN/phase_02_repository_layout_conformance.md, DEVELOPMENT_PLAN/phase_03_typed_spine.md, DEVELOPMENT_PLAN/phase_04_witness_manifests_capacity_storage.md, DEVELOPMENT_PLAN/phase_05_substrates_lanes_image_recipe.md, DEVELOPMENT_PLAN/phase_06_extension_admission_attested_scope.md, DEVELOPMENT_PLAN/phase_08_ui_program_language_binding.md, DEVELOPMENT_PLAN/phase_10_host_assert_cli.md, DEVELOPMENT_PLAN/phase_11_host_ensure_kernel.md, DEVELOPMENT_PLAN/phase_12_linux_engine_bringup.md, DEVELOPMENT_PLAN/phase_13_apple_engine_bringup.md, DEVELOPMENT_PLAN/phase_14_windows_engine_bringup.md, DEVELOPMENT_PLAN/phase_15_bootstrap_coordinator_kind.md, DEVELOPMENT_PLAN/phase_16_base_image_registry.md, DEVELOPMENT_PLAN/phase_17_complementary_arch_child.md, DEVELOPMENT_PLAN/phase_18_object_reconciler.md, DEVELOPMENT_PLAN/phase_19_capacity_scheduler.md, DEVELOPMENT_PLAN/phase_20_retained_storage.md, DEVELOPMENT_PLAN/phase_21_vault_pki.md, DEVELOPMENT_PLAN/phase_22_platform_backbone.md, DEVELOPMENT_PLAN/phase_23_platform_services_2.md, DEVELOPMENT_PLAN/phase_24_keycloak_ingress.md, DEVELOPMENT_PLAN/phase_25_live_dsl_deploy.md, DEVELOPMENT_PLAN/phase_26_app_tenancy.md, DEVELOPMENT_PLAN/phase_27_pulsar_client.md, DEVELOPMENT_PLAN/phase_28_user_tenant_isolation_live.md, DEVELOPMENT_PLAN/phase_29_content_store_workflow.md, DEVELOPMENT_PLAN/phase_30_ui_projection_runtime.md, DEVELOPMENT_PLAN/phase_31_release_lifecycle.md, DEVELOPMENT_PLAN/phase_32_ui_program_release.md, DEVELOPMENT_PLAN/phase_33_network_fabric_wireguard.md, DEVELOPMENT_PLAN/phase_34_multicluster_spawn_georepl.md, DEVELOPMENT_PLAN/phase_35_gateway_migration_drills.md, DEVELOPMENT_PLAN/phase_36_provider_deploy_checkpoint.md, DEVELOPMENT_PLAN/phase_37_provider_child_bringup.md, DEVELOPMENT_PLAN/phase_38_provider_ebs_credential.md, DEVELOPMENT_PLAN/phase_39_provider_dynamic_nodes.md, DEVELOPMENT_PLAN/phase_40_determinism_jitcache.md, DEVELOPMENT_PLAN/phase_41_ui_single_tenant_live.md, DEVELOPMENT_PLAN/phase_42_ui_multi_tenant_live.md, DEVELOPMENT_PLAN/phase_43_ui_rollout_reconnect.md, DEVELOPMENT_PLAN/phase_44_ui_ha_multizone.md, DEVELOPMENT_PLAN/phase_45_offline_replay_receipts.md, DEVELOPMENT_PLAN/phase_46_offline_blobs_isolation.md, DEVELOPMENT_PLAN/phase_47_offline_release_evolution.md, DEVELOPMENT_PLAN/phase_48_offline_multizone_continuity.md, DEVELOPMENT_PLAN/phase_49_apple_metal_host_daemon.md, DEVELOPMENT_PLAN/phase_50_test_topology_live.md, DEVELOPMENT_PLAN/phase_51_infernix_rederivation.md, DEVELOPMENT_PLAN/phase_52_infernix_ui_rederivation.md, DEVELOPMENT_PLAN/phase_53_jitml_rederivation.md, DEVELOPMENT_PLAN/phase_54_jitml_ui_rederivation.md, DEVELOPMENT_PLAN/phase_55_webapp_rederivation.md, DEVELOPMENT_PLAN/substrates.md, DEVELOPMENT_PLAN/system_components.md, README.md, documents/README.md, documents/documentation_standards.md, documents/engineering/README.md, documents/engineering/app_vs_deployment_doctrine.md, documents/engineering/capability_extension_doctrine.md, documents/engineering/cluster_topology_doctrine.md, documents/engineering/conformance_harness_doctrine.md, documents/engineering/dsl_doctrine.md, documents/engineering/extension_conformance_doctrine.md, documents/engineering/formal_model_doctrine.md, documents/engineering/gate_runner_doctrine.md, documents/engineering/gateway_migration_model_doctrine.md, documents/engineering/generated_artifacts_doctrine.md, documents/engineering/image_build_doctrine.md, documents/engineering/jit_artifact_doctrine.md, documents/engineering/low_code_ui_runtime_doctrine.md, documents/engineering/monitoring_doctrine.md, documents/engineering/pulumi_iac_doctrine.md, documents/engineering/release_lifecycle_doctrine.md, documents/engineering/repository_layout_doctrine.md, documents/engineering/resource_capacity_doctrine.md, documents/engineering/resource_capacity_folds.md, documents/engineering/service_capability_doctrine.md, documents/engineering/storage_lifecycle_doctrine.md, documents/engineering/substrate_doctrine.md, documents/engineering/testing_doctrine.md, documents/engineering/testing_failure_iteration.md, documents/engineering/testing_spoof_resistance.md, documents/engineering/ui_realtime_coordination_doctrine.md, documents/engineering/validation_frame_doctrine.md, documents/engineering/workflow_calculus_doctrine.md, documents/glossary.md, documents/illegal_state/illegal_state_lifecycle.md, documents/reading_order.md
**Generated sections**: none

</details>

## Contents

- [1. Entry contract](#1-entry-contract)
- [2. Entries](#2-entries)
- [3. Errata register](#3-errata-register)
- [Related Documents](#related-documents)

## 1. Entry contract

An entry is one `### DL-NNNN — <title>` heading under [§2](#2-entries). Identifiers increase strictly and are
never reused. An entry is appended, never edited after it lands, except to fill its `Replaced by` field when
a later entry supersedes it.

Every entry carries these one-line fields in this order:

1. `**Date**:` the calendar date the decision was taken.
2. `**Decision**:` the rule adopted, in specification voice.
3. `**Rejected alternatives**:` the alternatives considered and the property each could not provide.
4. `**Affected documents**:` at most five repository paths; a deleted path is marked `(deleted)`.
5. `**Replaces**:` an earlier entry identifier, or `N/A`.
6. `**Replaced by**:` a later entry identifier, or `N/A`.

An entry that resolves a contradiction between two documents adds `**Contradiction**:` before `Decision`,
quoting the two conflicting anchors.

A frozen document changes its body only in a change that also lands or amends an entry naming that document,
and the amended passage links the entry. The frozen set is defined by
[`documentation_standards.md` §17](./documentation_standards.md#17-the-doctrine-freeze). Historical prose
elsewhere in the corpus links an entry here rather than a dated audit narrative.

The log itself is exempt from whole-file freeze comparison because entries are individually digested by the
implementing session's plan-decisions module, which is owed by
[Phase 0](../DEVELOPMENT_PLAN/phase_00_documentation_suite.md). Until that module exists, the exemption is a
specification, not an observed property.

## 2. Entries

### DL-0001 — Substrates are a closed catalog with one profile site

**Date**: 2026-09-17
**Contradiction**: [`substrate_doctrine.md` §4](./engineering/substrate_doctrine.md#4-virtualized-substrates-synthesizing-a-linux-host-where-the-host-is-not-linux) treated a new substrate as an extension; [`extension_conformance_doctrine.md` §8](./engineering/extension_conformance_doctrine.md#8-a-hardware-substrate-is-a-catalog-member-with-a-profile) titled a hardware substrate an extension too.
**Decision**: The substrate axis is a closed four-member catalog owned by the substrate doctrine, with exactly one `SubstrateProfile` site that maps a catalog member to its natural architecture, lanes, and host frame. An extension declares the lane it requires through `extRequiresLane`; it never introduces a substrate. Adding a substrate family is a catalog edit plus a new entry here, never an extension.
**Rejected alternatives**: An open substrate-as-extension seam. It could not provide a total `lanesOf`, a decidable natural-architecture refusal, or a closed placement domain for the capacity fold.
**Affected documents**: `documents/engineering/substrate_doctrine.md`, `documents/engineering/extension_conformance_doctrine.md`, `documents/engineering/capability_extension_doctrine.md`
**Replaces**: N/A
**Replaced by**: N/A

### DL-0002 — One ExtensionSpec record is the extension seam

**Date**: 2026-09-17
**Contradiction**: [`dsl_doctrine.md` §4](./engineering/dsl_doctrine.md#4-total-composability) spelled an `ExtensionSpec` record while [`capability_extension_doctrine.md` §3](./engineering/capability_extension_doctrine.md#3-the-provide-and-require-contract) and [`extension_conformance_doctrine.md` §2](./engineering/extension_conformance_doctrine.md#2-what-an-extension-is) spelled a different `ExtensionDeclaration` seam and a closed `ExtensionName` enumeration.
**Decision**: The seam is one `ExtensionSpec` record with ten fields: `extId :: ExtensionId`, `extConfig`, `extProvides`, `extRequires`, `extRequiresLane`, `extChain`, `extUiHandlers`, `extMonitoring`, `extDeclaration`, and `extSourceSeal`. The declaration is one field of that record. `ExtensionName` is retired; identity is the `ExtensionId` newtype. The record is spelled once, in the DSL doctrine; every other document links it.
**Rejected alternatives**: Keeping the declaration as the seam and deriving the specification from it. It could not carry a decoder, a chain, handlers, or a source seal, so admission had nothing to link into the shipped binary.
**Affected documents**: `documents/engineering/dsl_doctrine.md`, `documents/engineering/capability_extension_doctrine.md`, `documents/engineering/extension_conformance_doctrine.md`, `documents/engineering/monitoring_doctrine.md`
**Replaces**: N/A
**Replaced by**: N/A

### DL-0003 — Business logic is defined

**Date**: 2026-09-17
**Contradiction**: [`app_vs_deployment_doctrine.md` §2](./engineering/app_vs_deployment_doctrine.md#2-the-application-logic-surface--what-an-app-is) named business logic without defining its admissible form; [`low_code_ui_runtime_doctrine.md` §7](./engineering/low_code_ui_runtime_doctrine.md#7-state-events-and-deterministic-updates) described an update algebra that no document owned.
**Decision**: Business logic is the set of tenant-parameterised, total, first-order rules over typed application state and events. It is expressed as `UiSource` update rules and expressions over a closed pure-function catalog and realised through the typed effect-port catalog. Anything outside that form is an astcheck-admitted Haskell adapter linked into the binary. The definition is owned by the app-versus-deployment doctrine; the algebra is owed by [Phase 8](../DEVELOPMENT_PLAN/phase_08_ui_program_language_binding.md).
**Rejected alternatives**: Leaving logic to linked Haskell only. It could not be authored by an operator or checked by the DSL. A general-purpose embedded language. It could not be total or decidable at check time.
**Affected documents**: `documents/engineering/app_vs_deployment_doctrine.md`, `documents/engineering/low_code_ui_runtime_doctrine.md`, `documents/glossary.md`
**Replaces**: N/A
**Replaced by**: N/A

### DL-0004 — The typed spec records are spelled once

**Date**: 2026-09-17
**Contradiction**: [`dsl_doctrine.md` §4](./engineering/dsl_doctrine.md#4-total-composability) and [`app_vs_deployment_doctrine.md` §11](./engineering/app_vs_deployment_doctrine.md#11-what-this-document-does-not-own) each carried a partial spelling of the root specification, and neither named the record that reaches the shipped binary.
**Decision**: `RootInForceSpec`, `ClusterSpec`, `TopologySpec`, `AppSpec`, and `DeploymentRules` are spelled once, in the DSL doctrine's typed-spec subsection, in specification voice and owed by [Phase 3](../DEVELOPMENT_PLAN/phase_03_typed_spine.md). The app-versus-deployment doctrine links that subsection from its ownership table and restates nothing.
**Rejected alternatives**: A stringly structural node tree as the canonical model. It could not make an illegal topology unrepresentable or give the bind stage a typed input.
**Affected documents**: `documents/engineering/dsl_doctrine.md`, `documents/engineering/app_vs_deployment_doctrine.md`
**Replaces**: N/A
**Replaced by**: N/A

### DL-0005 — The documentation checker is a standalone package

**Date**: 2026-09-17
**Decision**: The documentation checker becomes a standalone package with a recorded size cap and no dependency on the validation kernel. Its negatives are Haskell-rendered corpora beneath `.build/docs/**`, never conditional-compilation branches in the checker itself. It checks the decision-log structure, the frozen baseline, the three-mood honesty rule, gate-specification block equality, and the status vector.
**Rejected alternatives**: Keeping the checker inside the validation kernel. Its kernel imports made every kernel deletion a documentation-gate change, and its conditional-compilation mutants measured the checker rather than the corpus.
**Affected documents**: `documents/documentation_standards.md`, `DEVELOPMENT_PLAN/phase_00_documentation_suite.md`
**Replaces**: N/A
**Replaced by**: N/A

### DL-0006 — The honesty backlog is struck or re-mooded

**Date**: 2026-09-17
**Decision**: Every passage that asserted built machinery in the indicative without a receipt-backed gate is struck or re-mooded into specification voice with an "owed by" link. The three-mood rule in [`documentation_standards.md` §6](./documentation_standards.md#6-honesty-the-proventestedassumed-discipline) becomes normative. Implementation ledgers inside doctrine are removed; the tracker's dated audit narrative is replaced by a pointer to this entry and the legacy register.
**Rejected alternatives**: Keeping dated "observed" paragraphs as historical context. Six validation cycles quoted them as evidence, so their presence changed status decisions while their truth was never re-established.
**Affected documents**: `documents/engineering/dsl_doctrine.md`, `documents/engineering/extension_conformance_doctrine.md`, `documents/engineering/low_code_ui_runtime_doctrine.md`, `documents/glossary.md`, `DEVELOPMENT_PLAN/README.md`
**Replaces**: N/A
**Replaced by**: N/A

### DL-0007 — Certification generation 2 replaces the validation kernel

**Date**: 2026-09-17
**Decision**: The validator is replaced by the retained custody core plus one generic gate runner under a fourteen-thousand-line ratchet. A gate is green only when the shipped product binary, fed a runner-perturbed input, produces bytes an independent oracle executable accepts, and runner-generated mutants in shipped modules change those bytes. Generation identifiers are the verifier's content address. Generation-1 stores are archived, never deleted. The executable splits into `amoebius` for the product and `amoebius-validate` for the verifier.
**Rejected alternatives**: Hardening the existing kernel again. Its per-phase runners re-derived every gate row from their own suites' output, so each hardening cycle measured the validator and left the product unmeasured.
**Affected documents**: `documents/engineering/gate_runner_doctrine.md`, `documents/engineering/validation_frame_doctrine.md`, `documents/engineering/conformance_harness_doctrine.md`, `DEVELOPMENT_PLAN/development_plan_gate_integrity.md`
**Replaces**: N/A
**Replaced by**: N/A

### DL-0008 — Plan re-sequence into a vertical slice

**Date**: 2026-09-17
**Decision**: Phases 3 through 49 are replaced by seven slice phases 3 through 9 over one growing example corpus. Ordinals 10 through 49 are reserved and unoccupied. Phases 50 through 95 keep their ordinals, paths, and slugs. The contracts of Phases 0, 1, 2, 50, 51, 52, 55, 70, and 72 are reopened under [`development_plan_phase_model.md` §N](../DEVELOPMENT_PLAN/development_plan_phase_model.md#n-reopening-and-amending-a-phase). Generation-1 receipts are recorded incompatible. The complete audit map lives in the [legacy register](../DEVELOPMENT_PLAN/legacy_tracking_for_deletion.md#7-the-audit-map). The typed reset cause is `ResetCause { validatorGap = "gates measured the harness", productGap = LTD-DSL-001 }`. Until the reopened Phase 0 reconciles the checker, the existing checker reports the reserved gap as missing phases, the tracker and identity table as the wrong cardinality, and Phase 50's predecessor edge as non-adjacent; those findings are expected and are the reconciliation target.
**Rejected alternatives**: Renumbering 50 through 95 to close the gap. It would have churned forty-six hardware contracts, their evidence directories, and every inbound link for no semantic gain. Keeping 3 through 49 and adding slices beside them. It would have preserved thirty-four placeholder claims that were sealed six times without the DSL changing.
**Affected documents**: `DEVELOPMENT_PLAN/development_plan_phase_model.md`, `DEVELOPMENT_PLAN/development_plan_standards.md`, `DEVELOPMENT_PLAN/README.md`, `DEVELOPMENT_PLAN/overview.md`, `DEVELOPMENT_PLAN/legacy_tracking_for_deletion.md`
**Replaces**: N/A
**Replaced by**: N/A

### DL-0009 — Status authority is one human act per transition

**Date**: 2026-09-17
**Decision**: An agent implements sprint seams, runs `amoebius-validate preview phase NN`, which mints nothing, and drafts documents. An agent never edits a status line or applies a status patch. The human runs `sudo amoebius-validate accept --phase NN`, which prints what it is about to sign, signs and applies exactly one phase's patch, and stops. One phase advances per accept. A reset is receipt-bearing and names both a validator gap and a product-gap legacy identifier. The change that lands this entry is the last hand-applied status edit: Phase 0 Active and every other phase Blocked.
**Rejected alternatives**: Automatic continuation through consecutive phases after each pass. It licensed every bulk status flip in the plan's history, because whoever ran the validator held status authority.
**Affected documents**: `AGENTS.md`, `DEVELOPMENT_PLAN/README.md`, `DEVELOPMENT_PLAN/development_plan_standards.md`, `DEVELOPMENT_PLAN/development_plan_phase_model.md`, `DEVELOPMENT_PLAN/development_plan_gate_integrity.md`
**Replaces**: N/A
**Replaced by**: N/A

### DL-0010 — Host precondition for agent sessions

**Date**: 2026-09-17
**Decision**: Agent sessions run under a user identity with no sudoers entry and no read access to the issuer key. Receipt issuance, reseed, reset, govern, and demo are human acts from a password-sudo account. The supervisor refuses to issue when agent environment markers are present. A cached sudo timestamp in an agent shell is a host defect the human corrects before any gate is accepted.
**Rejected alternatives**: Relying on the validator's own custody checks under a shared user. A cached timestamp let agent shells run root re-seeds, which superseded nineteen generation-1 stores in three days.
**Affected documents**: `AGENTS.md`, `documents/engineering/validation_frame_doctrine.md`
**Replaces**: N/A
**Replaced by**: DL-0013

### DL-0011 — The honesty rule scope and trigger

**Date**: 2026-09-17
**Decision**: The three-mood rule of [`documentation_standards.md` §6](./documentation_standards.md#6-honesty-the-proventestedassumed-discipline) measures doctrine, the root guides, and the plan rulebooks and indexes; a phase contract is specification by construction and the two registers exist to name identifiers, so they are outside its scope. A paragraph names machinery when a backticked span is a module of this repository or a concrete repository source file; a layout glob, a bare extension, or a sibling project's path is not a claim, and a sibling path is spelled with that project's prefix so the distinction is visible in the text. The standalone checker of [DL-0005](#dl-0005--the-documentation-checker-is-a-standalone-package) implements exactly this trigger and scope.
**Rejected alternatives**: Measuring every governed paragraph, including phase contracts and registers. A sprint's implementation field and a register row name modules by design, so the rule would flag the documents whose purpose is to name what is owed. Treating every `src/`-rooted span as this repository's path. Sibling projects share that layout, so their evidence paragraphs would be forced into an "owed by" that owes nothing.
**Affected documents**: `documents/documentation_standards.md`, `documents/engineering/manifest_generation_doctrine.md`, `documents/engineering/release_lifecycle_doctrine.md`, `documents/engineering/service_capability_doctrine.md`, `src/doc-check/Amoebius/Doc/Governance.hs`
**Replaces**: N/A
**Replaced by**: N/A

### DL-0012 — The hygiene row's roots, run-module pattern, and run-directory convention

**Date**: 2026-09-18
**Decision**: The kernel budget counts every Haskell line under `src/validation-kernel` and `src/gate-spec`; the documentation checker under `src/doc-check` carries its own recorded cap of seven thousand lines, and the plan-decisions library is data the row observes without a cap. A per-phase run module is a module whose path segment ends in `Run` (`PhaseZeroRun`, `ArtifactCalculusRun/Internal.hs`); the generic `Runner` and its submodules are not run modules. The refusal of a second definition of a vocabulary type measures the validator roots; a duplicate elsewhere under `src/` is observed on the row and owed to the phase that owns the vocabulary library, so the seed gate cannot be blocked by product debt a later phase closes. A suite receives the run's suite directory as its one argument and writes its bytes there; the area's oracle executable receives the same directory and prints its ledger to standard output; the runner reads that ledger and the oracle's exit and holds the verdict.
**Rejected alternatives**: Reading `*Run*` literally, which would refuse the one runner the doctrine requires. Counting the checker inside the kernel budget, which would spend half of it on a package the kernel never links. Letting each area choose its own suite-to-oracle transport, which would leave the runner unable to digest the bytes uniformly.
**Affected documents**: `AGENTS.md`, `documents/engineering/gate_runner_doctrine.md`, `src/validation-kernel/Amoebius/Validation/Runner/Hygiene.hs`, `src/validation-kernel/Amoebius/Validation/Runner.hs`
**Replaces**: N/A
**Replaced by**: N/A

### DL-0013 — Validation authority is mechanical and receipts are reproducible

**Date**: 2026-09-18
**Decision**: Every verifier command is agent-run and none requires a privilege the agent lacks. `accept` runs the complete gate and, when every row is green, records the receipt, writes its reproducible digest as `**Receipt**: <digest>` on the line after the Done status in the phase document, and applies exactly one phase's status patch; one phase per accept is a property of the recorded-frontier code, not of the operator. A receipt is a content-addressed record of one runner execution, not a signature: its reproducible digest covers the specification digest, the closure digest, the verifier digest, the governance digest, the ordered row verdicts, the oracle ledger digest, and the kill-table loci and outcomes, and `replay` re-runs the gate of every Done phase whose store record is absent or was recorded under another verifier or governance digest, refreshing the record and the digest beside the status when the re-run is green as an identity status projection; a receipt whose re-run is red is void and the next gate refuses `PredecessorNotReproduced`. The store is the ignored `.build/certification/**` tree with one directory per verifier content address; there is no issuer key, no reseed act, no governance act, and no agent-shell tripwire. A reset stays receipt-bearing and still names a decision identifier and a product-gap legacy identifier with an owning phase. Of DL-0009, the sentences that made `accept` a human act are superseded; the rules that an agent never hand-edits a status line and that a reset names a product gap stand.
**Rejected alternatives**: A root-only issuer key and a password-sudo account, which cost three root commands per phase and a cached-sudo host defect for a signature that proves identity rather than execution. A second unprivileged account, which keeps the ceremony and proves the same thing. A passphrase-protected key, which remains a human act per phase. Each stopped the agent from closing one gate and starting the next, which is the workflow the plan exists to run.
**Affected documents**: `AGENTS.md`, `documents/engineering/gate_runner_doctrine.md`, `DEVELOPMENT_PLAN/development_plan_standards.md`, `DEVELOPMENT_PLAN/development_plan_phase_model.md`, `DEVELOPMENT_PLAN/development_plan_gate_integrity.md`
**Replaces**: DL-0010
**Replaced by**: N/A

### DL-0014 — Phase 0 accepted: its owed-by paragraphs become observed implementations

**Date**: 2026-09-18
**Decision**: With Phase 0 recorded Done under a reproducible receipt, every paragraph that said its machinery was owed by Phase 0 is re-mooded into an observed implementation citing `[GateSpec:documentation_suite]`, as [`documentation_standards.md` §6](./documentation_standards.md#6-honesty-the-proventestedassumed-discipline) requires once the owing phase is Done. The citation resolves only while that phase's status line is Done; the checker refuses a citation of a phase that is not.
**Rejected alternatives**: Leaving the "owed by" wording in place. The rule makes it a finding once the phase is Done, and a paragraph that keeps promising delivered machinery reads as a claim still pending. Rendering the paragraphs as historical results. They describe current machinery under a current receipt, not an invalidated result.
**Affected documents**: `documents/engineering/gate_runner_doctrine.md`, `DEVELOPMENT_PLAN/development_plan_gate_integrity.md`, `DEVELOPMENT_PLAN/system_components.md`
**Replaces**: N/A
**Replaced by**: N/A

### DL-0015 — Accepted validation records are tracked historical evidence

**Date**: 2026-09-23
**Decision**: A successful `accept` or `replay` publishes one immutable, content-addressed validation bundle under `validation-records/generation-<verifier16>/receipts/phase-NN-<reproducible64>-<bundle64>/`. The bundle digest names the exact final receipt and evidence, so distinct run transcripts with the same reproducible digest occupy distinct directories. The seven admitted files are `receipt.tsv`, `receipt.tsv.sha256`, `candidate.tsv`, `kill-table.tsv`, `outcome.tsv`, `oracle-ledger.tsv`, and `observer.tsv`. These are verifier-issued observations of a completed gate, not behavioral source, a semantic oracle, a generator input, or a substitute for re-execution. The tracked archive is the canonical durable record; `.build/**` contains disposable runs, tools, inputs, and optional receipt caches. A source scan admits only this exact archive class, validates its custody and naming, and excludes its historical bytes from the source closure they describe. Earlier bundles remain immutable when a later replay produces another receipt. The human commits the bundle and status change together.
**Rejected alternatives**: Keeping the only record beneath ignored `.build/**` loses the evidence whenever local scratch is removed. Treating the phase document's digest as the complete record preserves a claim but not its ordered observations. Tracking all run output would turn temporary tools, generated source, and potentially unbounded or sensitive observations into repository inputs.
**Affected documents**: `AGENTS.md`, `documents/documentation_standards.md`, `documents/engineering/repository_layout_doctrine.md`, `documents/engineering/generated_artifacts_doctrine.md`, `documents/engineering/validation_frame_doctrine.md`
**Replaces**: N/A
**Replaced by**: N/A

### DL-0016 — Acceptance and replay publish the archive with the status projection

**Date**: 2026-09-23
**Decision**: A candidate gate still runs against an unchanged tracked source snapshot and writes temporary evidence beneath `.build/**`. After a complete verified pass and final status postimage, `accept` writes the immutable canonical bundle beside its exact status and receipt-line projection; `replay` runs Done gates in numerical order, re-acquires status after each refresh, and writes a new bundle and refreshed receipt line for every successful re-run. Archive publication is a bounded post-gate write, not a permitted candidate mutation. Before using a Done predecessor, the verifier must exact-read and validate its bundle and check its digest and current compatibility; missing or tampered evidence fails closed. A predecessor bundle may be either committed in the current source ancestry or produced by an earlier verified `accept` in the same worktree. An uncommitted bundle is admissible only after the verifier exact-reads it, binds its status postimage and accepted closure to the current source, and fully re-derives that predecessor gate at the current verifier and governance digests; a closure digest comparison alone is insufficient. Human commit makes the series durable but is not an intermediate phase gate. The lost Phase-0 and Phase-1 scratch stores provide no evidence by themselves: fresh Phase-0 and then Phase-1 gate runs produce new receipts. Old phase-document digests remain historical facts only and are replaced by the new receipts after successful replay.
**Rejected alternatives**: Reconstructing the destroyed observations from their digests is impossible. Trusting a committed Done line without an inspectable record repeats the original custody gap. Requiring the entire historical scratch tree in Git would violate the source and containment boundary.
**Affected documents**: `documents/engineering/gate_runner_doctrine.md`, `DEVELOPMENT_PLAN/development_plan_standards.md`, `DEVELOPMENT_PLAN/development_plan_gate_integrity.md`, `DEVELOPMENT_PLAN/development_plan_phase_model.md`, `DEVELOPMENT_PLAN/phase_00_documentation_suite.md`
**Replaces**: N/A
**Replaced by**: N/A

### DL-0017 — Phase 1 verifies pinned bytes without an operator keyring

**Date**: 2026-09-23
**Decision**: Phase 1 requires the seven exact `GenesisTrust` files, including three signature files, at their independently authored byte counts and SHA-256 digests. The signature files remain opaque pinned inputs; neither an operator keyring nor `gpgv` is required or invoked, and no signature-verification verdict is claimed. The two pinned publisher-supplied `SHA256SUMS` files must each name the archive digest fixed by the Haskell pins; missing, corrupted, or disagreeing files refuse at their pin or manifest loci. Two contained offline acquisitions must agree on actual executable identities and elaborated plans. This establishes reproducibility and integrity relative to the fixed pins, while publisher identity and the origin of the pins remain explicit unverified assumptions. The former Phase-1 signature-positive and `SignatureMismatch` cases are replaced by pinned-manifest agreement and absence/corruption negatives for the pinned signature bytes. Pre-barrier gates use the pinned, network-independent toolchain without treating a public-key check as an available prerequisite.
**Rejected alternatives**: Requiring an operator keyring makes an unavailable external file a gate prerequisite without establishing how its authority was acquired. Calling a matching `.sig` digest a verified signature would claim publisher identity from opaque bytes. Dropping the signature files from the seven-pin contract would silently change the bootstrap input rather than make their limited role explicit.
**Affected documents**: `AGENTS.md`, `DEVELOPMENT_PLAN/phase_01_toolchain_spike.md`, `DEVELOPMENT_PLAN/legacy_tracking_for_deletion.md`, `documents/engineering/repository_layout_doctrine.md`, `documents/engineering/validation_frame_doctrine.md`
**Replaces**: N/A
**Replaced by**: N/A

### DL-0018 — Plan claims follow the keyless gate's observed scope

**Date**: 2026-09-23
**Decision**: The phase plan describes Phase 1 as reproducible relative to seven fixed size-and-digest pins, with publisher identity and pin origin unverified. The ordinary `toolchain-report` command verifies pins, manifest agreement, identities, and probe output; it does not run contained acquisition unless explicitly given `--acquire`. The toolchain suite separately acquires twice and elaborates a dependency plan under each acquired toolchain; those acquisitions do not themselves build the project twice. Phase 0's finite custody contract is the six current record and preflight controls, without an issuer key, agent-marker refusal, or signed-receipt supervisor. Phase 2 does not require a publisher keyring to use the Phase-1 predecessor. General cleanroom requirements retain actual executable-byte and boundary checks without silently promoting fixed-pin integrity into proof of publisher identity.
**Rejected alternatives**: Retaining the former issuer and signature prose would describe commands and trust boundaries absent from the compiled gates. Calling dependency-plan elaboration a second project build would make the Phase-1 claim broader than its observations. Leaving a keyring requirement in Phase 2 would block a gate for an input no current Phase-1 contract admits.
**Affected documents**: `DEVELOPMENT_PLAN/development_plan_phase_model.md`, `DEVELOPMENT_PLAN/development_plan_standards.md`, `DEVELOPMENT_PLAN/development_plan_gate_integrity.md`, `DEVELOPMENT_PLAN/phase_00_documentation_suite.md`, `DEVELOPMENT_PLAN/phase_02_repository_layout_conformance.md`
**Replaces**: N/A
**Replaced by**: N/A

### DL-0019 — Red replay leaves an immutable revocation record

**Date**: 2026-09-23
**Decision**: A red `replay` appends a verifier-issued, content-addressed void record at `validation-records/generation-<verifier16>/voids/phase-NN-<targetBundle64>-<void64>.tsv`. Its canonical bytes bind the full target bundle's repository-relative path, phase, former reproducible digest, current verifier and governance digests, failure observation digest and reason, and issuance time; `void64` is the SHA-256 of those bytes. A void marker is the second narrowly admitted tracked historical-observation class beside accepted bundles, not semantic source or an oracle. For the current generation, the archive reader selects the unique bundle with the latest `receiptIssuedAt` for each phase before applying void markers. Reader/preflight fails closed on ties or a replay bundle whose issuance is not newer than the current bundle; such a bundle cannot become the current pointer. The verifier exact-reads marker and target, and excludes a voided selected bundle from predecessor use. It may not fall back to an older same-digest bundle. A subsequent complete green replay publishes a distinct bundle with a later issuance time and establishes it as current, even when its reproducible digest equals the old one. The Done status remains until green replay or an explicit verifier `reset`, while the missing reproduced predecessor prevents a later gate from advancing. The human commits void records with the related status or later recovery change for durability.
**Rejected alternatives**: Leaving a red replay only in ignored `.build/**` loses the reason an accepted record ceased to count when scratch is removed. Editing or deleting the old bundle erases historical evidence. Choosing any other bundle with the same receipt digest would silently bypass the failed replay.
**Affected documents**: `AGENTS.md`, `documents/engineering/repository_layout_doctrine.md`, `documents/engineering/gate_runner_doctrine.md`, `DEVELOPMENT_PLAN/development_plan_standards.md`, `DEVELOPMENT_PLAN/development_plan_gate_integrity.md`
**Replaces**: N/A
**Replaced by**: N/A

### DL-0020 — Revocation observations share the non-source archive boundary

**Date**: 2026-09-23
**Decision**: The narrowly admitted `validation-records/**` historical-evidence class contains both accepted bundles and verifier-issued red-replay void markers. A void marker is an observation of failed reproduction, never a generated behavioral output, semantic oracle, or status transition. The phase model may therefore continue to display Done while the current receipt is void and unavailable as a predecessor; only a later complete green replay or explicit verifier reset resolves that state. The general rule that generated behavioral artifacts remain ignored beneath `.build/**` is unchanged.
**Rejected alternatives**: Describing void markers as ordinary generated run output would put their only copy in disposable scratch. Turning a red replay into a hand-edited status line would bypass the verifier's one-phase status authority.
**Affected documents**: `documents/engineering/generated_artifacts_doctrine.md`, `DEVELOPMENT_PLAN/development_plan_phase_model.md`, `DEVELOPMENT_PLAN/overview.md`
**Replaces**: N/A
**Replaced by**: N/A

### DL-0021 — Cleanroom input names respect the fixed-pin trust boundary

**Date**: 2026-09-23
**Decision**: Cleanroom contracts name the pre-barrier compiler and package tool as pin-verified inputs, and dependency/package inputs as integrity-checked where the gate actually checks them. The Phase-1 fixed size-and-SHA-256 pins establish byte identity relative to the recorded pins, not publisher authentication. Later phases may bind the same exact bytes and acquired executable identities without calling them publisher-authenticated. Vendor-input identity and transformation claims are limited to the evidence actually checked; an immutable identity alone is not upstream authentication. These input names do not weaken the separate requirement that an effectful gate obtain an external observation and an independent oracle.
**Rejected alternatives**: Continuing to call a pinned toolchain "authenticated" would silently add a publisher-identity claim that the keyless Phase-1 gate cannot establish. Removing input-integrity checks would discard the observable boundary the gate does enforce.
**Affected documents**: `documents/engineering/validation_frame_doctrine.md`, `documents/engineering/testing_spoof_resistance.md`, `DEVELOPMENT_PLAN/legacy_tracking_for_deletion.md`, `DEVELOPMENT_PLAN/phase_11_host_ensure_kernel.md`, `DEVELOPMENT_PLAN/phase_12_linux_engine_bringup.md`
**Replaces**: N/A
**Replaced by**: DL-0025

### DL-0022 — Phase 2 accepted: its owed-by paragraphs become observed implementations

**Date**: 2026-09-30
**Decision**: With Phase 2 recorded Done under a reproducible receipt, each paragraph that said the pin of `pb/__main__.py` by its SHA-256, the admitted non-Haskell set, or the compiler-backed source closure was owed by Phase 2 is re-mooded into an observed implementation citing `[GateSpec:repository_layout_conformance]`, as [`documentation_standards.md` §6](./documentation_standards.md#6-honesty-the-proventestedassumed-discipline) requires once the owing phase is Done. The citation resolves only while that phase's status line is Done. The re-mooded paragraphs keep their limits: a static admission does not establish that an effect or exec occurred, and the runtime handoff stays Phase 50's claim.
**Rejected alternatives**: Leaving the "owed by" wording in place. The rule makes it a finding once the phase is Done, and a paragraph that keeps promising delivered machinery reads as a claim still pending. Rendering the paragraphs as historical results. They describe current machinery under a current receipt, not an invalidated result.
**Affected documents**: `documents/engineering/substrate_doctrine.md`, `documents/engineering/validation_frame_doctrine.md`, `DEVELOPMENT_PLAN/development_plan_gate_integrity.md`
**Replaces**: N/A
**Replaced by**: N/A

### DL-0023 — Phase 3 accepted: its owed-by paragraphs become observed implementations

**Date**: 2026-10-01
**Decision**: With Phase 3 recorded Done under a reproducible receipt, each paragraph that said the typed cluster consumers, the capability binding seam and post-bind planner, or the first corpus module was owed by Phase 3 is re-mooded into an observed implementation citing `[GateSpec:typed_spine]`, as [`documentation_standards.md` §6](./documentation_standards.md#6-honesty-the-proventestedassumed-discipline) requires once the owing phase is Done. The citation resolves only while that phase's status line is Done. Each re-mooded paragraph states only what the Phase-3 gate observes: the typed host records, the object-store capability bound under both shapes, and the first corpus module. The other capability arms, the remaining planner arms, and runtime accounting stay component diagnostics that no phase gate records, and the paragraphs say so instead of naming a later owner that does not carry them.
**Rejected alternatives**: Leaving the "owed by" wording in place. The rule makes it a finding once the phase is Done, and a paragraph that keeps promising delivered machinery reads as a claim still pending. Keeping the nine-arm contract worded as Phase 3's, which the Phase-3 gate does not observe. Rendering the paragraphs as historical results. They describe current machinery under a current receipt, not an invalidated result.
**Affected documents**: `documents/engineering/cluster_topology_doctrine.md`, `documents/engineering/service_capability_doctrine.md`, `documents/engineering/testing_doctrine.md`
**Replaces**: N/A
**Replaced by**: N/A

### DL-0024 — Phase 4 documentation follows its accepted witness scope

**Date**: 2026-10-15
**Decision**: Re-mood the remaining Phase-4 owed-by paragraphs into observed implementations citing `[GateSpec:witness_manifests_capacity_storage]`, bounded to the accepted gate's vector, placement, envelope, volume-identity, claim, and rendering observations. The engine/environment matrix, elastic growth, complete physical storage geometry, runtime accounting, accelerator specialization, and provider readback are not added to that claim by their presence in linked code or component diagnostics. The same capacity introduction describes Phase 3 only within its accepted spine scope. Substrate and rke2 observations remain Phase 5's work, and live enforcement remains unverified. No gate specification, phase status, or receipt changes through this prose correction.
**Rejected alternatives**: Leaving delivery promises attached to a Done phase makes the documentation checker refuse the tree. Calling every linked fold validated would extend the accepted gate beyond its independent oracle and corpus. Removing the distinction between component diagnostics and accepted gate evidence would hide the remaining observation boundary.
**Affected documents**: `documents/engineering/cluster_topology_doctrine.md`, `documents/engineering/pulumi_iac_doctrine.md`, `documents/engineering/resource_capacity_doctrine.md`, `documents/engineering/resource_capacity_folds.md`
**Replaces**: N/A
**Replaced by**: N/A

### DL-0025 — Native version checks replace toolchain pins before the DSL barrier

**Date**: 2026-10-15
**Decision**: At the user's direction, remove toolchain byte-pin, archive/signature, publisher-manifest, fixed operating-system, fixed CPU-architecture, and prepared bootstrap-input requirements completely. Toolchain admission checks the versions of GHCup and GHC against the Haskell compatibility requirements; Cabal is an available build tool, with its version recorded rather than digest-pinned. Native installed tool paths are explicit read-only inputs and need not live under `.build/**`. Source, dependency-source integrity, accepted-record, and observation hashes remain separate custody mechanisms and cannot become toolchain admission pins. `GenesisTrust` now means the declared assumption that the version-compatible tools execute correctly, without an opaque seven-file token or compiler/platform proof. Before `DSL_BARRIER`, all platform, lane, architecture, GPU, capacity, and provider observations are supplied Haskell values or fake boundaries: no hardware discovery, real device, container/VM engine, image execution, cluster, privileged account, or specific host is a gate prerequisite. Live portability and physical-hardware enforcement begin only at their later hardware owners. Generic preflight does not probe hardware for a hardware-free gate or before the barrier. The fake-process oracle permits only its transcript key and the explicitly named runtime-added `__CF_USER_TEXT_ENCODING` marker; it rejects every other extra key and retains raw observations. This removes a Darwin runtime prerequisite without authorising application environment configuration. The bounded `pb` bootstrap checks downloaded GHCup and selected GHC versions instead of fixed executable digests; its exact source-boundary digest remains a source-admission check. Existing receipts are immutable historical observations of their prior contracts; new contracts require fresh qualification and verifier-owned replay or reset, never hand-edited status.
**Rejected alternatives**: Requiring Linux x86_64 archives for a hardware-free language gate confuses a compiler execution platform with DSL semantics. Adding a macOS archive pin would preserve the unnecessary byte-pin requirement. Accepting arbitrary versions, ignoring all environment keys, dropping source/receipt hashes, fabricating a passing receipt, or starting a VM before the DSL barrier would exceed or contradict the requested change.
**Affected documents**: `AGENTS.md`, `documents/documentation_standards.md`, `documents/engineering/image_build_doctrine.md`, `documents/engineering/substrate_doctrine.md`, `documents/engineering/validation_frame_doctrine.md`
**Replaces**: DL-0021
**Replaced by**: N/A

### DL-0026 — Plan gates use native version admission without hardware prerequisites

**Date**: 2026-10-15
**Decision**: Apply DL-0025's GHCup/GHC version-only admission to the three plan rulebooks and the bootstrap legacy explanation. Before the DSL barrier, platform and capacity observations are supplied values or fake boundaries. No prepared archive set, signature, fixed compiler bytes, OS/CPU tuple, physical GPU or device, VM/container, privileged account, or particular host may be required. Retain numeric phase order, independent oracles, changed-subject mutants, serial builds, exact source identity, and verifier-owned status transitions. Prior accepted records remain historical; the amended contracts need fresh qualification and replay or reset.
**Rejected alternatives**: Preserving an implicit Linux/x86_64 prerequisite in a gate table would contradict the requested portable DSL boundary. Hand-editing Done status or accepted records would erase their historical scope. Removing actual modelled substrate/architecture values would reduce the DSL rather than remove a validation-host prerequisite.
**Affected documents**: `DEVELOPMENT_PLAN/development_plan_gate_integrity.md`, `DEVELOPMENT_PLAN/development_plan_phase_model.md`, `DEVELOPMENT_PLAN/development_plan_standards.md`, `DEVELOPMENT_PLAN/legacy_tracking_for_deletion.md`
**Replaces**: N/A
**Replaced by**: N/A

### DL-0027 — Native tool inputs and portable fake-process observations

**Date**: 2026-10-15
**Decision**: Apply DL-0025's version-admission policy to repository layout and cleanroom inputs. Native installed GHCup/GHC/Cabal paths may be explicit read-only inputs outside the checkout; generated tools and candidate outputs stay beneath `.build/**`. Later proof-tool inputs, including Java and TLA+, follow the same version-compatibility policy with actual solver execution independently observed; a fake solver cannot establish a proof. Source/dependency-source integrity, source-admitted bootstrap bytes, receipts, and observation hashes keep their distinct custody role and cannot become compiler admission pins. Hardware-free boundary claims use supplied values and fake interpreters until the DSL barrier. The fake-process contract permits only its transcript variable and the named runtime-added `__CF_USER_TEXT_ENCODING` marker, records all raw keys, and rejects every other extra key.
**Rejected alternatives**: Requiring all tools to be extracted from seven Linux archives would reintroduce the retired host restriction. Ignoring arbitrary environment keys or dropping source/receipt hashes would weaken unrelated claims. Treating a fake boundary as proof of physical host isolation would overstate the hardware-free gate.
**Affected documents**: `documents/engineering/gateway_migration_model_doctrine.md`, `documents/engineering/repository_layout_doctrine.md`, `documents/engineering/testing_spoof_resistance.md`
**Replaces**: N/A
**Replaced by**: N/A

### DL-0028 — Hardware boundaries follow the DSL barrier role

**Date**: 2026-10-16
**Contradiction**: [AGENTS.md, Validation Outcome and Ordering](../AGENTS.md#validation-outcome-and-ordering) forbids live effects before `DSL_BARRIER`, while [image-build doctrine §9](engineering/image_build_doctrine.md#9-bring-up-ordering--the-registry-chicken-and-egg-dissolves) retained the obsolete phrase "DSL barrier (Phase 4)".
**Decision**: Correct the ten surviving descriptions that called Phase 4 the DSL barrier after the plan rebalance. Every live cluster, image, browser, network, storage, and release observation waits for `DSL_BARRIER` and its predecessors; the compiled phase-identity table currently places that role at Phase 9. References name and link the role instead of preserving a stale ordinal. This changes no phase status, accepted observation, modeled substrate, or live gate owner. Native GHCup/GHC version admission under DL-0025 remains sufficient before the barrier, and no hardware prerequisite is introduced.
**Rejected alternatives**: Treating the obsolete Phase-4 wording as permission for live work would bypass the complete DSL gate. Adding a hardware check to resolve the discrepancy would itself cross the boundary. Rewriting historical accepted bundles would erase the contract they observed.
**Affected documents**: `documents/engineering/image_build_doctrine.md`, `documents/engineering/release_lifecycle_doctrine.md`, `documents/engineering/storage_lifecycle_doctrine.md`, `documents/engineering/ui_realtime_coordination_doctrine.md`, `documents/illegal_state/illegal_state_lifecycle.md`
**Replaces**: N/A
**Replaced by**: N/A

### DL-0029 — Phase 5 documentation follows its accepted substrate and recipe scope

**Date**: 2026-10-17
**Decision**: Replace Phase 5's owed-by passages with bounded observed-implementation claims only after its complete gate is accepted. The accepted scope covers the closed substrate/profile/frame catalog, lane and taint observations, payload-bearing rke2 quorum, pure image catalog and Dockerfile rendering, native build argument vectors with architecture-mismatch refusal, and opaque base channels and supplied resolutions. Delete the closed LTD-DSL-004 reader explanation while retaining its Haskell identity and regression checks. Runtime engine realization, VM/provider transitions, registry resolution, live image builds, publication, and the complete service-binary inventory keep their later owners and remain outside this claim. Reconcile the typed-spec introduction with those bounded accepted slices while retaining the complete target spelling and later-owned fields.
**Rejected alternatives**: Leaving completed work described as future work would contradict the accepted gate. Calling pure rendering a live build or a complete cross-substrate validation would exceed its observations. Deleting the Haskell legacy identity or historical receipts would remove regression and custody evidence.
**Affected documents**: `documents/engineering/cluster_topology_doctrine.md`, `documents/engineering/dsl_doctrine.md`, `documents/engineering/image_build_doctrine.md`, `documents/engineering/substrate_doctrine.md`, `DEVELOPMENT_PLAN/legacy_tracking_for_deletion.md`
**Replaces**: N/A
**Replaced by**: N/A

### DL-0030 — Extension admission binds source, scope, and dependency closure

**Date**: 2026-10-18
**Contradiction**: The [DSL source-admission contract](engineering/dsl_doctrine.md#extension-astcheck--the-extension-ast-checker) still describes an unrestricted `stepRun` although the shipped Step algebra is data. The [capability graph](engineering/capability_extension_doctrine.md#5-the-requirement-edges) lists four peers while its introduction calls the link set two-member. The [tracked-tree grammar](engineering/repository_layout_doctrine.md#2-complete-repository-structure) has no entry for a Haskell pre-build admission wire.
**Decision**: Specify one opaque, base-only, ten-field `ExtensionSpec` foundation, specialized by the product to its checked source and typed catalogs. Authored extension requests contain configuration data rather than compiled functions. A configuration-dependent lane requirement uses a supplied target architecture; it introduces no validation-host prerequisite. The initial closure contains the two workload members, infernix and jitML, and their two horizontal peers, jit-build and coordination. Each retains the PROVIDE/REQUIRE edges already stated in the graph; jitML is not the JitBuild provider. The canonical DNS-1123 identity of the project displayed as jitML is `jitml`.

Use the bounded Haskell source-admission driver under the existing source roots, with no root setup wire, additional authored package or metadata exception. Its portable generated compiler transport checks the complete contributed closure before invoking the configured native GHC, including incremental builds. Cabal Custom/Hooks cannot preserve this repository's internal-library build model, and a compile-time-only check can be skipped by an incremental cache. The transport therefore delegates to the same closed GHC-parser checker the product ships before GHC can read compiler options, load plugins or execute Template Haskell. Source discovery covers the driver, checker, contributed closure and actual build dependency. The trusted link boundary binds a checker-issued opaque seal to the actual contributed source, rather than accepting a verdict for a harmless substitute. Generated source and binaries remain beneath `.build/**`; compiler execution is serial. Neither the driver nor the checker discovers hardware, dispatches an operator command or reinstates toolchain digest pins.

Scope introduction consumes an opaque attestation from a verified principal or an actual capability binding. The scope constructor and record-update route remain private, indices carry nominal roles, and re-entry consumes an existing attested scope plus a matching persisted key. The rendered object must carry that attestation. Workflow obligation indices likewise cannot be retagged through `Coerce`; their pure Build/Deploy/Observe output must be consumed by the extension path. The phase's current validation state remains owned by [Phase 6](../DEVELOPMENT_PLAN/phase_06_extension_admission_attested_scope.md). These are contracts for implementation and qualification, not a recorded gate result. Runtime behavior, provider execution, child workflows and the later UI surface retain their named phase owners.

**Rejected alternatives**: A skippable text lint or a seal for a different module would not constrain the linked source. A runtime registry override would not demonstrate a different compiled catalog. Dummy registrations and import-only calculus dependencies would make the link count look complete without consuming the declared behavior. An architecture, GPU, container engine, archive pin or privileged account would contradict the hardware-free DSL boundary. Editing status or historical receipts would replace observations with assertions.
**Affected documents**: `documents/engineering/dsl_doctrine.md`, `documents/engineering/repository_layout_doctrine.md`, `documents/engineering/extension_conformance_doctrine.md`, `documents/engineering/workflow_calculus_doctrine.md`, `documents/engineering/capability_extension_doctrine.md`
**Replaces**: N/A
**Replaced by**: N/A

### DL-0031 — Unqualified validation claims remain obligations

**Date**: 2026-10-20
**Contradiction**: The [active-only legacy rule](../DEVELOPMENT_PLAN/development_plan_gate_integrity.md#s-universal-source-and-artifact-hygiene-gate) requires a qualified owner transition, but the [reader register](../DEVELOPMENT_PLAN/legacy_tracking_for_deletion.md#5-dsl-divergence) omitted `LTD-DSL-004` after a now-revoked gate result. Gate-backed descriptions of the runner and corpus likewise cannot establish current qualification after their supporting receipts are void.
**Decision**: State the runner, independent-oracle protocol, source boundary, root layout and corpus as requirements owed by their existing owners. Preserve every acceptance condition, qualification boundary, numerical dependency and explicit limitation. Restore the active `LTD-DSL-004` reader explanation while retaining its Haskell identity and required reintroduction cases. The target component inventory supplies no observed implementation claim or executable legacy value. Replace the remaining stale phrase about a pinned Haskell toolchain with DL-0025's version-compatible native admission; source and receipt hashes retain their distinct custody role. A reset withdraws claims and records an event, not a gate pass. Do not alter historical bundles or derive closure from declarations or prose.
**Rejected alternatives**: Leaving a gate citation as current evidence after revocation would preserve a false completion claim. Removing a required analyzer, reintroduction case or later-owned limitation would weaken the failed contract. Hand-editing status, a receipt or its archive would replace custody with an assertion.
**Affected documents**: `documents/engineering/gate_runner_doctrine.md`, `DEVELOPMENT_PLAN/development_plan_gate_integrity.md`, `documents/engineering/testing_doctrine.md`, `DEVELOPMENT_PLAN/legacy_tracking_for_deletion.md`, `DEVELOPMENT_PLAN/system_components.md`
**Replaces**: N/A
**Replaced by**: N/A

### DL-0032 — Pure DSL claims retain their validation owners

**Date**: 2026-10-20
**Decision**: Express the typed cluster schema, capability binding and seal, witness-driven rendering, structural runtime/storage fold and capacity fit corpus as specification obligations of their existing pure DSL phases. Keep every named subject, exact refusal, independent expectation, bounded corpus and excluded engine/provider/live layer. A module footprint, component result or old receipt supplies no current complete gate claim. Qualification must again follow numerical order after the inherited legacy boundary is repaired; broader folds and live readback retain their later owners.
**Rejected alternatives**: Deleting the bounded requirements would discard delivered behavior that still needs requalification. Treating linked modules or old green rows as proof would bypass the missing legacy authority. Enlarging the pure claim to physical enforcement or provider readback would exceed its observer.
**Affected documents**: `documents/engineering/cluster_topology_doctrine.md`, `documents/engineering/service_capability_doctrine.md`, `documents/engineering/pulumi_iac_doctrine.md`, `documents/engineering/resource_capacity_doctrine.md`, `documents/engineering/resource_capacity_folds.md`
**Replaces**: N/A
**Replaced by**: N/A

### DL-0033 — Image and bootstrap source claims require current qualification

**Date**: 2026-10-20
**Decision**: State pure image catalog/recipe rendering, the corresponding typed-record boundaries and static bootstrap source admission as requirements owed by their existing phases, rather than current gate-backed observations. Keep the native build-argument, lane, resource and recipe checks and the separate later service-binary inventory. A hash of authored `pb` source constrains source admission only; runtime identity, unchanged argv and exec replacement remain owned by the bootstrap handoff. GHCup/GHC version admission stays sufficient before the DSL barrier, with no fixed host, architecture, engine, device, toolchain archive or executable pin introduced. The verifier's durable reset event uses the existing closed seven-file archive shape, records a status action rather than a gate result, and supplies neither a predecessor nor an accepted kernel-count observation. This adds no archive path class. This amendment changes neither the image recipe nor its catalog and supplies no live build or publication result.
**Rejected alternatives**: A source hash cannot prove that the bootstrap ran correctly. A rendered Dockerfile cannot establish a service inventory or live image build. Requiring hardware or pinned compiler bytes to repair an unsupported citation would reverse the DSL barrier and contradict DL-0025.
**Affected documents**: `documents/engineering/image_build_doctrine.md`, `documents/engineering/substrate_doctrine.md`, `documents/engineering/repository_layout_doctrine.md`, `documents/engineering/dsl_doctrine.md`
**Replaces**: N/A
**Replaced by**: N/A

### DL-0034 — Phase 0 acceptance qualifies the finite seed boundary

**Date**: 2026-10-21
**Decision**: Reconcile Phase 0's newly accepted, source-bound gate with the documentation honesty rule. Its eighteen green rows include the complete forty-five-report inventory join, nine serial owning/scoped qualifications, the finite three-predicate protocol, the six custody controls and observed run-root cleanup. Describe those bounded runner, oracle and package-boundary observations with the current seed citation. Retain the generic product-gate stages as requirements: product mutation and binary qualification begin at Phase 1, complete source closure remains Phase 2's, and the DSL spine and barrier retain their owners. Keep the component inventory as target obligations, with only its bounded governance correspondence backed by the seed. The accepted archive stays immutable; these documentation and baseline changes require fresh predecessor compatibility or replay before the next gate. This amendment adds no hardware prerequisite, toolchain pin, proof of compiler correctness or broader product claim.
**Rejected alternatives**: Leaving an owing-Phase-0 sentence after acceptance violates the honesty rule. Calling every generic runner stage or target component observed would exceed the finite seed. Rewriting the receipt, editing status by hand or skipping predecessor reproduction would erase the accepted run's actual scope.
**Affected documents**: `documents/engineering/gate_runner_doctrine.md`, `DEVELOPMENT_PLAN/development_plan_gate_integrity.md`, `DEVELOPMENT_PLAN/system_components.md`, `DEVELOPMENT_PLAN/phase_00_documentation_suite.md`
**Replaces**: N/A
**Replaced by**: N/A

### DL-0035 — Retired legacy checks inherit an exact-source predecessor pass

**Date**: 2026-10-21
**Contradiction**: Phase 0's complete accepted gate (`6d3f2de43060e8f9e0aa4fc39697a7089a47fd23f28d1816550d2108097a5975`) closed its eight owning identities, but their declarations remain Active-only. The next phase therefore correctly refuses their empty findings as an unrecorded transition. A component qualification or an archive digest alone cannot supply the missing owning gate pass.
**Decision**: Record `Retired` for `LTD-VAL-001` through `LTD-VAL-004`, `LTD-VAL-006`, and `LTD-KRN-001` through `LTD-KRN-003`, and remove their closed reader explanations. Keep every identity, owner, analyzer and reintroduction case compiled. The generic runner issues an opaque, non-readable predecessor handle only for a complete green gate. That handle binds the phase and exact captured source to its opaque legacy collection. Custody reproduces the accepted predecessor at the current verifier, governance and closure before passing this handle to the next gate. The next gate inherits only canonical Retired snapshot qualifications, checks the immediate predecessor and exact source, and retains every current finding, missing qualification and unavailable boundary as a failure. A digest without the handle, a red candidate, a component collection, a different source or a different predecessor cannot establish this join. The scoped bootstrap qualification remains separate and cannot retire the whole-snapshot bootstrap obligation. Replays execute the retained checks in numerical order; a retirement declaration grants no pass authority.
**Rejected alternatives**: Leaving accepted identities Active would prevent numerical progress. Dropping their queries, trusting a serialized success label, or treating a component qualification as a complete predecessor would discard required evidence. Moving validator behavior outside the kernel budget would evade the retained-core constraint.
**Affected documents**: `DEVELOPMENT_PLAN/development_plan_gate_integrity.md`, `DEVELOPMENT_PLAN/legacy_tracking_for_deletion.md`
**Replaces**: N/A
**Replaced by**: N/A

### DL-0036 — Phase 1 acceptance retires its qualified toolchain bindings

**Date**: 2026-10-21
**Contradiction**: The [active-only register](../DEVELOPMENT_PLAN/legacy_tracking_for_deletion.md#1-register-contract) still explains three Phase-1 obligations after the verifier accepted the complete [toolchain gate](../DEVELOPMENT_PLAN/phase_01_toolchain_spike.md#phase-status) with receipt `4977db9a54e3234206f37c59a610595337fdc7b281762f55614e1d72c4322f45`. The runner doctrine likewise still describes product use of its oracle protocol as owing.
**Decision**: Record Retired for `LTD-BOOT-001`, `LTD-SRC-007` and `LTD-SRC-009` and remove their closed reader explanations. Retain every compiled identity, owner, analyzer and canonical reintroduction case. Reconcile the plan and runner doctrine with the bounded accepted observations: eighteen green categories, 116 independent clean oracle rows, 32 owning qualification rows, and 36 kills among 38 viable generated mutants with a kill in every subject. Two non-buildable mutants supply no kill. The source-bound predecessor handle and current queries remain mandatory under DL-0035; these source and governance changes require numerical replay before successor acceptance. Native GHCup/GHC version admission remains sufficient. Compiler correctness, publisher identity, complete source closure, DSL validation and live hardware retain their explicit assumptions or later owners. Phase 2's seven owning legacy qualifications remain implementation work; no declaration or documentation edit supplies their verdict.
**Rejected alternatives**: Leaving accepted obligations Active prevents the required successor transition. Deleting their executable guards, changing historical receipts, relaxing mutation qualification or hand-editing status would discard evidence. Calling the DSL or hardware validated would exceed the toolchain gate's scope.
**Affected documents**: `DEVELOPMENT_PLAN/legacy_tracking_for_deletion.md`, `DEVELOPMENT_PLAN/phase_01_toolchain_spike.md`, `DEVELOPMENT_PLAN/phase_02_repository_layout_conformance.md`, `documents/engineering/gate_runner_doctrine.md`
**Replaces**: N/A
**Replaced by**: DL-0037

### DL-0037 — An unmodified matrix control prevents harness-only kills

**Date**: 2026-10-22
**Contradiction**: [Gate integrity §M.3](../DEVELOPMENT_PLAN/development_plan_gate_integrity.md#m3-mutants-must-prove-that-they-changed-the-subject) requires changed-subject refusals and unaffected positive controls, while the [runner doctrine's toolchain qualification](./engineering/gate_runner_doctrine.md#3-the-runner) cited a matrix whose suite outputs entered authored-path discovery outside the admitted state root. Ten recorded Phase-1 kills were solely unrelated layout/provenance refusals, so its recorded green candidate did not qualify the product gate or the three retirements in DL-0036.
**Decision**: Require an unmodified source control through the same matrix materialization, build, suite, oracle, output-root placement, invocation, environment policy and discovery path before granting any generated-mutant kill. Require its complete ledger green and retain its raw observations; a red or mismatched control refuses qualification, and harness-only failures supply no kill. Keep generated suite outputs within the acquired copy's admitted state roots. Preserve the archived observations, record the receipt-bearing reset from Phase 1 under the previously compiled DL-0036 with validator gap LTD-VAL-001 and product gap LTD-BOOT-001, and restore Active for LTD-BOOT-001, LTD-SRC-007 and LTD-SRC-009 with every identity, query, owner and reintroduction binding retained. The finite Phase-0 protocol remains a separate, unaffected seed boundary, but the changed verifier and governance require its numerical replay before a fresh complete Phase-1 preview and separate acceptance. Phase 2 remains blocked. Native version admission, compiler/publisher assumptions, whole-snapshot versus captured-bootstrap scope, later runtime handoff and all later-owned source, DSL and hardware obligations retain their limits.
**Rejected alternatives**: Moving suite outputs alone would leave the missing same-context control untested. Counting unrelated red ledger rows or treating a clean ledger as mutation qualification would preserve the false positive. Editing historical archives, deleting mutant loci, weakening discovery, hand-editing status, retiring the three bindings before a qualified pass, or restarting later gates would discard evidence or bypass numeric order. Resetting the finite seed for this product-matrix defect would misstate the lowest affected phase.
**Affected documents**: `DEVELOPMENT_PLAN/development_plan_gate_integrity.md`, `DEVELOPMENT_PLAN/legacy_tracking_for_deletion.md`, `documents/engineering/gate_runner_doctrine.md`, `DEVELOPMENT_PLAN/phase_01_toolchain_spike.md`, `DEVELOPMENT_PLAN/phase_02_repository_layout_conformance.md`
**Replaces**: DL-0036
**Replaced by**: N/A

### DL-0038 — A qualified repaired toolchain pass retires its three bindings

**Date**: 2026-10-23
**Contradiction**: The [active-only register](../DEVELOPMENT_PLAN/legacy_tracking_for_deletion.md#1-register-contract) and [runner qualification boundary](./engineering/gate_runner_doctrine.md#3-the-runner) still describe the three toolchain bindings as reopened obligations after DL-0037. The repaired complete preview and separate acceptance now supply the missing qualified product evidence, recorded by [receipt `1d571c43452ba121ef5c3b17c29502dc1dc85ab6a9b20a767531580f02d96d20`](../validation-records/generation-73b9725848c60d62/receipts/phase-01-1d571c43452ba121ef5c3b17c29502dc1dc85ab6a9b20a767531580f02d96d20-cdababd6c28a3033b58d644e2613df53fa84708f06beb969ba4b58abdcc97b97/receipt.tsv), rather than the earlier contaminated matrix or focused components.
**Decision**: Retire exactly LTD-BOOT-001, LTD-SRC-007 and LTD-SRC-009 and remove exactly their three reader rows. Retain all forty-four identities, owners, analyzers, source queries, independent expectations, canonical reintroductions and eight inherited guards. Reconcile the affected prose to bounded observations in the [accepted candidate](../validation-records/generation-73b9725848c60d62/receipts/phase-01-1d571c43452ba121ef5c3b17c29502dc1dc85ab6a9b20a767531580f02d96d20-cdababd6c28a3033b58d644e2613df53fa84708f06beb969ba4b58abdcc97b97/candidate.tsv) and [clean oracle ledger](../validation-records/generation-73b9725848c60d62/receipts/phase-01-1d571c43452ba121ef5c3b17c29502dc1dc85ab6a9b20a767531580f02d96d20-cdababd6c28a3033b58d644e2613df53fa84708f06beb969ba4b58abdcc97b97/oracle-ledger.tsv): eighteen green categories; a complete 135-row green same-context unmodified control with successful source guard and five retained raw process records; 139 green clean rows comprising the same 135 names plus four shipped-binary checks; forty selected loci, thirty-two kills among thirty-nine viable, one stillborn, seven survivors and named product kills in all six subjects. Eleven qualification transcripts contain 231 green rows: 32 from the three owning bindings and 199 inherited. The kernel count and cap are 3,353; source opening/closing agree at `26931ae88e6ad290bda2b1334dfe26ab33556492748d3348806da166fbd2e982`, verifier `73b9725848c60d62206cafccd3e152ba5e629b04b9f4853652ea3572f439072b`, governance `cdf54628d937a8b0aecc69507d963c214533f3680eb81e8de639f87672931528` and reproducible core `76ced110592c1681574f9c491b1789e1009c5a5eaf7ff8222b5482bc7f7103f2`. Actual install records join the offline repository dry-run, selected version/source hash and copied-cache hashes to an owned local-project/install process and executable-byte checks; actual codegen records join process identity/argv, streams, schema and complete generated bytes to independent module/field/tag/lens checks. Actual upstream records join both public eight-field renderers to archive/tree/file hashes and complete actions, the wrong-release unsafe-archive/no-output twin and complete declared-fork refusal observations. The oracle inspected physical files before owned cleanup; the archive retains process/byte-hash observations and embedded bytes, not deleted physical binaries or archives available for retrospective rehash. Preserve DL-0037's normative control rule, immutable contaminated/reset evidence, compiler/publisher assumptions, captured-bootstrap versus whole-snapshot scope, explicit residue, Phase-50 runtime handoff and Phase-67 maintained-fork compilation ownership. The acceptance binds the pre-amendment source and governance; these lifecycle/governance edits require fresh numerical replay through Phase 1 before a successor integrated gate and change no status or receipt line by hand.
**Rejected alternatives**: Substituting component counts, the old contaminated matrix, an incomplete candidate or counts without causal observations would repeat false qualification. Deleting identities, queries or guards, accepting unrelated refusals as kills, bypassing the unmodified control, altering historical records or hand-editing status would discard retained safeguards. Treating deleted physical artifacts as still present or the recorded toolchain scope as source/DSL/hardware certification would overstate the evidence. Advancing Phase 2 before numerical replay would borrow incompatible predecessor authority.
**Affected documents**: `DEVELOPMENT_PLAN/legacy_tracking_for_deletion.md`, `documents/engineering/gate_runner_doctrine.md`, `DEVELOPMENT_PLAN/phase_01_toolchain_spike.md`, `DEVELOPMENT_PLAN/phase_02_repository_layout_conformance.md`
**Replaces**: N/A
**Replaced by**: N/A

### DL-0039 — Recursive custody preserves accepted completed prefixes

**Date**: 2026-10-23
**Contradiction**: [Development-plan standards §C](../DEVELOPMENT_PLAN/development_plan_standards.md#c-status-vocabulary) permits separately accepted phases in one uncommitted worktree, while [gate-runner doctrine §5](./engineering/gate_runner_doctrine.md#5-preflight-refusals-and-predecessor-chaining) requires each uncommitted predecessor's archived whole-status postimage to equal the current surface. After a later publication, recursive reproduction of an earlier predecessor cannot satisfy that equality even when its accepted completed prefix is unchanged. The actual Phase-2 preview refused with `PredecessorNotCommitted` and `PREDECESSOR-GATE-UNAVAILABLE`; it supplied no Phase-2 gate evidence.
**Decision**: Retain the exact whole-status postimage in every published receipt. Permit an optional accepted-completed-prefix digest, computed only by publication from its exact-read, structurally consistent status postimage after applying the verified patch; it covers the canonical tracker, phase, sprint and recorded-receipt rows through that receipt's own Done phase. For recursive same-worktree admission, require the latest uniquely selected, exact-read current-generation publication's whole postimage to equal the entire current status surface, and require the predecessor's own stored prefix to equal the corresponding current completed prefix. Retain current selected receipt identity, ancestry, non-reset and non-void status, exact archive and canonical format checks, current verifier/governance/specification/accepted-closure compatibility, and complete fresh predecessor re-derivation before an opaque source-bound pass exists. A prefix or matching closure alone supplies no gate authority. A receipt without the optional prefix retains only the committed-ancestry or exact-whole-postimage path; historical archives remain byte-identical and no field is backfilled. A changed earlier receipt invalidates a later prefix; later Done phases do not invalidate an unchanged earlier prefix. Preserve unique-latest selection before voids, numerical replay order, complete independent oracles, mutation qualification, source custody, cleanup and the kernel ratchet. Human commit makes the series durable and remains outside the phase gates. The observed production custody failure reopens its earliest owner under phase-model §N: reactivate exactly LTD-VAL-003 with its existing owner, analyzer and three canonical cases, add the fourth source-bound case `uncommitted-prefix-series`, and restore its single active reader explanation. After this decision is compiled, the verifier must issue a receipt-bearing reset to Phase 0 naming validator gap `recursive uncommitted predecessor postimage admission` and product gap LTD-VAL-003; no status is edited by hand. Independently qualify the repair and all four canonical cases, then run a complete fresh Phase-0 preview and separate acceptance. Only after that owning pass may a separate retirement amendment remove this reader row and restore Retired; its changed governance then requires numerical replay before a fresh Phase-1 preview and acceptance and finally a complete Phase-2 preview and separate acceptance. Preserve all prior Phase-0/Phase-1 bundles as historical observations. Express the runner and independent-oracle protocol as requirements of their existing owners while the custody claim is reopened; retain all finite-seed, source/row/control, raw-process, mutation, binary and cleanup obligations, and keep historical observations bounded to their recorded source and governance. Reconcile the development-plan standards backlink metadata without changing its frozen body. Keep Phase-0/Phase-1 current-gap and remaining-work prose aligned with the completed numerical replay, later refused preview and required reset, new owning qualification and fresh successor gates, while retaining all historical observations and exact status, sprint and receipt fields. This decision records neither an implemented repair, an executed reset nor a new gate pass.
**Rejected alternatives**: Requiring a human commit between phases contradicts the admitted same-worktree progression. Removing postimage binding, trusting any archived prefix, borrowing another receipt's prefix, accepting metadata as a fresh pass, weakening closure or void checks, or changing historical bundles would discard custody. Rolling every receipt back to its own phase frontier cannot represent replay while later phases remain Done. Component eligibility observations cannot replace complete predecessor re-derivation or a phase gate.
**Affected documents**: `documents/engineering/gate_runner_doctrine.md`, `DEVELOPMENT_PLAN/legacy_tracking_for_deletion.md`, `DEVELOPMENT_PLAN/phase_00_documentation_suite.md`, `DEVELOPMENT_PLAN/phase_01_toolchain_spike.md`, `DEVELOPMENT_PLAN/phase_02_repository_layout_conformance.md`
**Replaces**: N/A
**Replaced by**: N/A

### DL-0040 — Qualified recursive custody retires its reopened binding

**Date**: 2026-10-23
**Contradiction**: The [active-only register](../DEVELOPMENT_PLAN/legacy_tracking_for_deletion.md#1-register-contract) still explains LTD-VAL-003 as reopened under DL-0039 after its receipt-bearing reset. The subsequent complete Phase-0 preview finished at 2026-10-23 18:42:04 UTC and minted nothing. The distinct complete owning acceptance finished at 2026-10-23 19:25:32 UTC, issuing [receipt `6d072c6371298209b4b1baaf77be7e6010a77e6ad84bdb17e71e137ec8bf02ee`](../validation-records/generation-d7ecfa4c132f6845/receipts/phase-00-6d072c6371298209b4b1baaf77be7e6010a77e6ad84bdb17e71e137ec8bf02ee-dd94cde77cf45d3cbe84a0cbf6b43c1623e00bb60dfa1dd6186a016d3b16f8e4/receipt.tsv) at 2026-10-23 19:25:31.985079 UTC. Its actual bundle, rather than focused component counts or the prior pre-repair receipts, supplies the owning qualification required before retirement.
**Decision**: Retire exactly LTD-VAL-003 and remove exactly its single active reader explanation. Retain all forty-four Haskell identities, owners, analyzers, source queries, independent expectations, inherited guards and the four canonical cases `generation-one-receipt`, `verifier-diverged`, `predecessor-closure-edited` and `uncommitted-prefix-series`, including their seven changed-production weakenings. Reconcile Phase 0, Phase 1 and Phase 2 to the bounded observations in the [accepted candidate](../validation-records/generation-d7ecfa4c132f6845/receipts/phase-00-6d072c6371298209b4b1baaf77be7e6010a77e6ad84bdb17e71e137ec8bf02ee-dd94cde77cf45d3cbe84a0cbf6b43c1623e00bb60dfa1dd6186a016d3b16f8e4/candidate.tsv) and [clean independent oracle ledger](../validation-records/generation-d7ecfa4c132f6845/receipts/phase-00-6d072c6371298209b4b1baaf77be7e6010a77e6ad84bdb17e71e137ec8bf02ee-dd94cde77cf45d3cbe84a0cbf6b43c1623e00bb60dfa1dd6186a016d3b16f8e4/oracle-ledger.tsv): all eighteen gate categories green; 824 unique combined clean oracle rows, comprising 41 documentation and 783 runner rows, all green; 45 reports (44 snapshot and one captured-bootstrap); 9 qualification transcripts with 253 green rows. Bind these counts to the actual canonical inventories, source/capability/image/guard/cleanup evidence and raw process observations; they are not substitutes for those joins. The observed source identity is `7174b3b68a7ced9d593b6342b6ac8fa9a4f314c426b6e20eccd3829f98b22942`, verifier `d7ecfa4c132f684590fd12f704822bd68f3d0aeb65b4d309fedd40f7f6b8148c`, governance `23b07069ee041ca8fa833d50b1195672789fb3880fab7167115b3adb949ae2c0` and reproducible core `0e9ede57ba827cd72299e408c4152e84cc5330661ea7397a3886f5b7b6ed2d3c`. The acceptance covers its finite owning gate and actual publication, not a successor phase's recursive integration result. Preserve DL-0039's publication-bound own-prefix and full-current-postimage protocol, legacy fallback, current selected receipt, exact archive, ancestry, non-reset/non-void, current closure/specification/verifier/governance and complete fresh predecessor re-derivation guards. Preserve the finite validator seed, complete independent oracles, numeric order, source custody, mutation qualification, cleanup and kernel ratchet. The new lifecycle and governance source requires complete Phase-0 replay before a fresh complete Phase-1 preview and separate acceptance, and only then a complete Phase-2 preview and separate acceptance. Keep the prior reset and accepted bundles immutable and historical, distinguish captured-bootstrap from whole-snapshot bootstrap scope, and make no fresh post-cleanup physical rehash claim. This amendment changes no status or receipt line by hand and supplies none of those successor gate results.
**Rejected alternatives**: Retiring on a component ledger, a preview alone, borrowed historical receipts or unjoined counts would omit the complete owning acceptance. Deleting the Haskell identity, a canonical case or retained refusal guard would discard regression obligations. Calling the Phase-0 pass complete cross-phase recursive integration, skipping the amended predecessor replay, changing historical bundles, hand-editing status or imposing a human commit barrier would contradict the admitted authority and numeric-order contracts.
**Affected documents**: `DEVELOPMENT_PLAN/legacy_tracking_for_deletion.md`, `DEVELOPMENT_PLAN/phase_00_documentation_suite.md`, `DEVELOPMENT_PLAN/phase_01_toolchain_spike.md`, `DEVELOPMENT_PLAN/phase_02_repository_layout_conformance.md`
**Replaces**: N/A
**Replaced by**: N/A

### DL-0041 — Runner authority reopens for image and oracle completion witnesses

**Date**: 2026-10-24
**Contradiction**: [Gate integrity §M.3](../DEVELOPMENT_PLAN/development_plan_gate_integrity.md#m3-mutants-must-prove-that-they-changed-the-subject) requires source and rebuilt-binary changes recorded as a SubjectChangeWitness, and [§M.4](../DEVELOPMENT_PLAN/development_plan_gate_integrity.md#m4-harness-qualification-precedes-every-candidate) explicitly retains that image requirement for the finite seed. The current ordinary witness records only source hashes/diff, while the finite seed records process paths/exits/output without reading and comparing clean/mutant image bytes. The [runner qualification boundary](./engineering/gate_runner_doctrine.md#4-runner-held-verdicts-and-the-oracle-protocol) also lacks an explicit normal-completion distinction when complete attributed oracle rows precede an inconsistent or abnormal observed exit. Suite-linked shipped product code is real subject behavior, but its presence does not supply either missing witness. Historical green rows cannot establish these unobserved boundaries.
**Decision**: Reactivate exactly LTD-VAL-001 under its existing Phase-0 owner and runner-authority analyzer, restore exactly one active reader row, and retain all forty-four identities, owners, analyzers, source queries, old canonical cases and guards. The existing five canonical authority cases do not silently qualify new image/completion dimensions: admit an explicit Haskell extension contract and independently authored expectations before implementing their query/qualification guards. Require actual clean-to-mutant source/build/executed-image witnesses, refuse unavailable, no-op, unchanged, stale or mismatched image evidence, and retain full normal-completion/native-context/observer joins without counting a protocol fault as a product kill. An actual rebuilt/executed suite-linked product image is admissible where it is the specified subject; this creates no main-only rule and does not replace a stage's separate shipped BinaryFact. Preserve the finite seed's three source bypasses and exact silent-clean/label-only-red exit protocol. A ledger completion contract must keep its ordinary semantic names/attribution, normal semantic red at exit1, per-invocation context/challenge proofs and retained output; bookkeeping may not invent judgments or be merged across invocations as one witness. Keep compiler correctness/native version admission and supplied/fake pre-DSL trust scope; introduce no toolchain pin, OS/privileged/external-supervisor prerequisite or hostile-host after-completion guarantee. Reopen the earliest affected owner through the source-bound verifier's receipt-bearing reset naming LTD-VAL-001 and an explicit validator gap. This amendment records no completed reset, native build, qualification or new gate result. Preserve all historical archives and every protected status/sprint/receipt/fence byte; only the verifier may project reset/accept status. After repair, actual independent qualification and a complete Phase-0 preview plus separate acceptance precede fresh Phase-1 preview/accept, then Phase 2, in numeric order. The kernel remains constrained by its accepted 3,353-line ratchet; this decision supplies no line funding or relocation exception.
**Rejected alternatives**: Source hashes, distinct output paths, successful rebuild commands or semantic red rows cannot replace an absent rebuilt-image byte comparison. Borrowing a clean BinaryFact or another qualification's image identities does not bind a selected mutant. Treating every nonzero exit as transport, requiring empty stderr, or counting abnormal/missing completion as a kill contradicts the oracle contract. Declaring an external OS supervisor mandatory for the finite pre-DSL claim would invent a stronger prerequisite; ignoring an actual missing native/observer boundary would weaken it. Rewriting old archives, accepting the interrupted Phase-2 attempt, applying the earlier conditional Phase-2 retirement proposal, deleting old canonical guards, hand-editing statuses or continuing successor acceptance would bypass the failed earliest boundary.
**Affected documents**: `DEVELOPMENT_PLAN/legacy_tracking_for_deletion.md`, `documents/engineering/gate_runner_doctrine.md`, `DEVELOPMENT_PLAN/phase_00_documentation_suite.md`, `DEVELOPMENT_PLAN/phase_01_toolchain_spike.md`, `DEVELOPMENT_PLAN/phase_02_repository_layout_conformance.md`
**Replaces**: N/A
**Replaced by**: N/A

### DL-0042 — Qualified image and completion custody retires runner authority

**Date**: 2026-10-26
**Contradiction**: The [active-only register](../DEVELOPMENT_PLAN/legacy_tracking_for_deletion.md#1-register-contract) still explains LTD-VAL-001 as reopened under DL-0041 after its receipt-bearing reset. The repaired complete Phase-0 preview passed all eighteen gate rows and the archive-evidence projection without minting a receipt. The distinct complete acceptance issued [receipt `d209a9dad927a2e8a7fbc6aa0bb33c3a74eca3bdc4414817eee94a3d5022ba9c`](../validation-records/generation-732468e33bfbee88/receipts/phase-00-d209a9dad927a2e8a7fbc6aa0bb33c3a74eca3bdc4414817eee94a3d5022ba9c-08a711f06b8fc38ed0078eb95e75b24330222039b78e0194bf3207474d03c2e0/receipt.tsv) at 2026-10-26 22:11:40.134788 UTC. Its actual immutable bundle supplies the owning acceptance required before retirement; component results and the earlier refused publication do not.
**Decision**: Retire exactly LTD-VAL-001 and remove exactly its single active reader row. Preserve all forty-four Haskell identities, owners, analyzers, source queries, independent expectations and retained guards, including the five canonical cases `noop-subject`, `constant-success-checker`, `forged-exit`, `omitted-discovery` and `unavailable-boundary`. Preserve the explicit image/completion extension, its 213 finite-image and 83 supplied-transcript judgments, its changed-production controls, the actual native/configuration/compiler-journal/plan/image/frame joins and interruption behavior. Preserve the finite seed's exact three source bypasses, silent clean success, label-only exit-one refusals, rebuilt-image witnesses and cleanup requirements. The [accepted candidate](../validation-records/generation-732468e33bfbee88/receipts/phase-00-d209a9dad927a2e8a7fbc6aa0bb33c3a74eca3bdc4414817eee94a3d5022ba9c-08a711f06b8fc38ed0078eb95e75b24330222039b78e0194bf3207474d03c2e0/candidate.tsv) records all eighteen categories green, 45 reports, nine source-bound qualification transcripts with 549 green judgments, and a 3,353-line kernel at its unchanged cap. The [archived ordinary oracle ledger](../validation-records/generation-732468e33bfbee88/receipts/phase-00-d209a9dad927a2e8a7fbc6aa0bb33c3a74eca3bdc4414817eee94a3d5022ba9c-08a711f06b8fc38ed0078eb95e75b24330222039b78e0194bf3207474d03c2e0/oracle-ledger.tsv) has 1,120 unique green rows: 41 documentation and 1,079 runner judgments. Its SHA-256 is `e5df12e38e6359609d5d7635bd6dd1d90543bde75d8204fb2128dd4a3bee24f7`. These are bounded owning-phase observations, not a successor gate or an assertion of hostile-host, compiler-semantic or post-cleanup physical rehash assurance. Keep native version admission, supplied/fake pre-DSL scope, normal semantic red at exit one, separate invocation challenges and frames, and ordinary-prefix archival; introduce no toolchain pin, OS, privileged-account or external-supervisor prerequisite. Reconcile Phase 0, Phase 1 and Phase 2 to this acceptance and the remaining numerical work. The amended lifecycle and governance require a complete Phase-0 replay before a fresh complete Phase-1 preview and separate acceptance, followed by Phase 2 in order. Keep all historical bundles immutable, retain captured-bootstrap versus whole-snapshot scope, preserve full predecessor reproduction and the admitted uncommitted-worktree custody protocol, and edit no status, sprint, receipt or gate-spec field by hand.
**Rejected alternatives**: Retiring on a component count, a preview alone or a green candidate whose publication failed would omit the complete owning acceptance. Deleting a canonical case or retained guard, accepting malformed completion as a product kill, borrowing another invocation's evidence, expanding the finite three-case matrix, changing historical bundles, skipping predecessor replay, hand-editing status or requiring a human commit between phases would contradict the accepted contracts.
**Affected documents**: `DEVELOPMENT_PLAN/legacy_tracking_for_deletion.md`, `DEVELOPMENT_PLAN/phase_00_documentation_suite.md`, `DEVELOPMENT_PLAN/phase_01_toolchain_spike.md`, `DEVELOPMENT_PLAN/phase_02_repository_layout_conformance.md`
**Replaces**: N/A
**Replaced by**: N/A

### DL-0043 — Reconcile Phase 2 source-boundary requirements with its acceptance

**Date**: 2026-11-11
**Contradiction**: The documentation checker reports three requirements as still owed by Phase 2 after its
separate acceptance recorded [receipt `3a41a20c39f33dd7f1421f41ccf83c3c98617887c59543a3d1f11be2c51d887d`](../validation-records/generation-0161c20aea48e0c1/receipts/phase-02-3a41a20c39f33dd7f1421f41ccf83c3c98617887c59543a3d1f11be2c51d887d-fe04a1ae25334e63b4d4961850fc0e1d9ad1392f58437e8e2e8998792395dffc/receipt.tsv).
**Decision**: Reconcile the tracked bootstrap boundary, six-class source boundary and whole-source graph
passages to describe Phase 2's required gate and its historical acceptance. Preserve every source, hash,
graph, root, role and separation requirement, as well as the distinction between bootstrap source admission
and the later runtime handoff. The historical receipt establishes no current compatibility by itself: changed
source, verifier or governance still require numerical replay and complete predecessor re-derivation before a
successor gate. This amendment changes no status or receipt and supplies no Phase 3 result.
**Rejected alternatives**: Leaving the contradictory owing language makes the documentation checker refuse
the recorded status. Removing a requirement, treating this amendment or a component diagnostic as a gate pass,
or claiming runtime bootstrap validation would exceed the accepted evidence.
**Affected documents**: `documents/engineering/substrate_doctrine.md`, `DEVELOPMENT_PLAN/development_plan_gate_integrity.md`
**Replaces**: N/A
**Replaced by**: N/A

### DL-0044 — Agents do not wait for commits between phases

**Date**: 2026-11-19
**Decision**: Agents never wait for the human to commit between sprints, phases, or gate runs. Uncommitted
source, status projections, and accepted `validation-records/**` bundles may accumulate locally. A successor
gate admits the just-published uncommitted predecessor bundle under the existing exact-read and complete
re-derivation conditions, and a refusal caused only by an uncommitted predecessor is a validator defect, not a
human handoff. `git add`, `git commit`, and `git push` remain reserved to the human; the human commits for
durability and review, and no agent step depends on it. This amends `AGENTS.md` only; `CLAUDE.md` stays the
exact one-line `@AGENTS.md` import and inherits the rule.
**Rejected alternatives**: Requiring a human commit after each accept serializes unattended multi-phase work on
a human act that adds no validation evidence. Letting agents commit would breach the git restriction and the
reservation of publication to the human.
**Affected documents**: `AGENTS.md`
**Replaces**: N/A
**Replaced by**: N/A

### DL-0045 — Phase 0 reopens for iteration custody and Phase 1 owns the bounded cold matrix

**Date**: 2026-11-27
**Decision**: At the user's direction, a generated-mutant matrix builds its units concurrently. Each unit remains an independent cold build in its own materialized tree, built with `--jobs=1` and `-j1`; the verifier dispatches at most a bounded width of units at once, gives every unit its own observation scope, and records every outcome in selection order regardless of completion order. The verifier derives the width from the host's processor count, available memory and free disk under a compiled cap. That resource admission supplies no verdict, digest input, substrate claim or hardware discovery, and no argument, environment variable, gate-specification field or agent may set or raise it. This narrows the "serial builds" clause of [DL-0026](#dl-0026--plan-gates-use-native-version-admission-without-hardware-prerequisites) and the "compiler execution is serial" clause of [DL-0030](#dl-0030--extension-admission-binds-source-scope-and-dependency-closure) to per-build serialization, and DL-0026's supplied-capacity clause to everything except this admission. The custody and hygiene changes that failure-driven iteration requires reopen their earliest owner under phase-model §N: reactivate exactly LTD-VAL-003 with its owner, analyzer and four existing cases, add the cases `gate-subset-selector` and `unanchored-ratchet-raise`, and restore its active reader explanation; threaded replay keeps the unchanged exact-source predecessor check. Record the product-matrix divergence as the new Phase-1-owned identity LTD-VAL-009 with the behavioral analyzer `matrix-iteration`, a forward deferral before its owner. After this decision is compiled, the verifier issues a receipt-bearing reset naming this entry and product gap LTD-VAL-003, which moves the frontier to Phase 0; no status is edited by hand. The kernel budget admits exactly one ratchet raise: from that reset until the first later receipt the hygiene cap is the absolute budget, and the count that receipt records becomes the ratchet again. The finite Phase-0 seed and its legacy qualifications stay serial. Paragraphs whose observed citations the reset un-backs stop naming source paths, so the corpus stays consistent through the reopening. This decision records neither an implemented change, an executed reset nor a new gate pass.
**Rejected alternatives**: A fixed compiled width leaves cores idle and cannot back off under memory pressure, and an operator-only flag keeps every agent-run gate serial. Concurrency driven from agent shells, background jobs or subagents would place the bound outside Haskell. Moving the scheduler or its classification outside the kernel would evade the retained-core constraint that DL-0035 keeps. Resetting only to Phase 1 would misstate the earliest owner of the custody and hygiene changes, and compressing unrelated kernel code to fit the old ratchet would trade legibility for a count.
**Affected documents**: `AGENTS.md`, `DEVELOPMENT_PLAN/legacy_tracking_for_deletion.md`, `DEVELOPMENT_PLAN/development_plan_gate_integrity.md`, `documents/engineering/gate_runner_doctrine.md`, `documents/engineering/substrate_doctrine.md`
**Replaces**: N/A
**Replaced by**: N/A

### DL-0046 — Failure-driven iteration precedes one full cold gate

**Date**: 2026-11-27
**Decision**: At the user's direction, [`testing_failure_iteration.md`](./engineering/testing_failure_iteration.md) joins the testing family under [`testing_doctrine.md`](./engineering/testing_doctrine.md) as the owner of failure-driven iteration. A gate decomposes into units, each with a stable key. A phase starts from a gate result. After a red full run, the agent fixes and reruns only the failed units through the non-minting `diagnose` command, using an incremental build in a retained warm tree whenever one exists; then it reruns only the units the failed run never reached, including units newly selected after a fix. It runs one full cold `accept`, with every mutant, only when every unit's latest individual outcome satisfies the gate's own aggregate. A full run is otherwise permitted only when the verifier instructs it: a preflight refusal that names a replay, the predecessor re-derivation inside `accept` or `replay`, or a decision entry that requires replay. `preview` remains a command that mints nothing but is no longer a required step. Diagnostics never mint, never enter a generation and never supply evidence; an individual green can go stale after a later fix, and the full run arbitrates. This amends the conduct sections of `AGENTS.md` only; `CLAUDE.md` stays the exact one-line `@AGENTS.md` import and inherits them.
**Rejected alternatives**: Re-running the full gate after each fix repeats every predecessor re-derivation and every passing unit. Treating individual greens as evidence would replace the one qualified run. Requiring a full warm pass over every unit before the first gate would add a full run that no gate instructed.
**Affected documents**: `documents/engineering/testing_failure_iteration.md`, `documents/engineering/testing_doctrine.md`, `documents/engineering/README.md`, `documents/glossary.md`, `AGENTS.md`
**Replaces**: N/A
**Replaced by**: N/A

### DL-0047 — The plan rulebooks adopt failure-driven iteration

**Date**: 2026-11-27
**Decision**: The plan rulebooks adopt [DL-0046](#dl-0046--failure-driven-iteration-precedes-one-full-cold-gate) by link rather than restatement. The §M.1 Command template, the agent-work sentences of §M.0 and phase-model §N, the readiness and consolidation paragraphs of standards §F and the readiness paragraph of phase-model §O name `accept` as the single full run, make `preview` optional, and link the testing slice; one phase-model §R row names the slice as the owner of iteration. A matrix gate may leave declared diagnostic residue beneath `.build/diagnostics/**`, which no gate reads and no candidate admits; the seed gate leaves none, and every other Cleanroom and Residue rule is unchanged. The reading order and the documentation standards stop prescribing `preview` as a step and correct the stale human-`accept` wording.
**Rejected alternatives**: Restating the loop in every rulebook would create several owners of one method. Leaving the template unchanged would keep instructing a second full run per phase.
**Affected documents**: `DEVELOPMENT_PLAN/development_plan_standards.md`, `DEVELOPMENT_PLAN/development_plan_phase_model.md`, `DEVELOPMENT_PLAN/development_plan_gate_integrity.md`, `documents/reading_order.md`, `documents/documentation_standards.md`
**Replaces**: N/A
**Replaced by**: N/A

### DL-0048 — Replay threads its passes and publishes after the fold

**Date**: 2026-11-27
**Decision**: At the user's direction, `replay` runs its ordered gates on unchanged source and threads each green phase's exact-source pass into its successor instead of re-deriving the whole predecessor chain for every replayed phase. It publishes the green prefix in table order after the fold, each receipt with its own status patch and postimage after archive stability is re-checked; when a phase is red or refused, it publishes the green prefix before it and then voids from that phase. Each threaded pass is a complete re-derivation at the current verifier and governance digests, so the full re-derivation of [DL-0016](#dl-0016--acceptance-and-replay-publish-the-archive-with-the-status-projection) holds. `accept` keeps its recursive predecessor re-derivation together with every exact-read, publication, ancestry and compatibility check. `replay --through NN` therefore runs one gate per replayed phase. A crash during the fold publishes nothing.
**Rejected alternatives**: Publishing after each phase changes the source the next phase captures, so a threaded pass could never match it. Re-deriving every predecessor for every replayed phase multiplies gate executions without adding evidence. Reusing a pass across invocations or after a source change would trust stale evidence.
**Affected documents**: `documents/engineering/gate_runner_doctrine.md`, `AGENTS.md`, `DEVELOPMENT_PLAN/development_plan_gate_integrity.md`
**Replaces**: N/A
**Replaced by**: N/A

### DL-0049 — Unit trees and the diagnostic root join the canonical layout

**Date**: 2026-11-27
**Decision**: Matrix unit trees live beneath their gate's run leaf at `.build/runs/<phase>/<run-id>/**`, each its own absent namespace, and a unit tree is removed once its outcome is recorded. Diagnostic warm trees, the iteration ledger and persisted unit outcomes live beneath `.build/diagnostics/<phase>/**`, which no gate reads and no candidate admits. Memory admission in the matrix is soft scheduling, never containment; enforced process-tree ceilings remain owed by the bounded supervisor that LTD-VAL-007 records. Generated negative corpora keep their existing root.
**Rejected alternatives**: Keeping every unit tree until the end of the gate exhausts disk under concurrency. Placing warm trees inside a run leaf would make an admitted cache of candidate work. Describing admission as containment would claim a later owner's property early.
**Affected documents**: `documents/engineering/repository_layout_doctrine.md`, `documents/engineering/generated_artifacts_doctrine.md`, `documents/engineering/validation_frame_doctrine.md`, `documents/engineering/testing_spoof_resistance.md`
**Replaces**: N/A
**Replaced by**: N/A

### DL-0050 — A qualified Phase-0 pass retires the reactivated receipt custody

**Date**: 2026-11-28
**Decision**: The complete Phase-0 acceptance after the reset that names [DL-0045](#dl-0045--phase-0-reopens-for-iteration-custody-and-phase-1-owns-the-bounded-cold-matrix), recorded by [receipt `929cdb5e44e7f9e652691101cacbfe321d6e5c21195bfbee0ed959103977ffeb`](../validation-records/generation-bdf0ed5ad26401c4/receipts/phase-00-929cdb5e44e7f9e652691101cacbfe321d6e5c21195bfbee0ed959103977ffeb-2e2512dd412ea28f9eacaf27ec0d099ad7630519af0b7f6528eb10780c6072ce/receipt.tsv), qualified the reactivated LTD-VAL-003 with its six cases and the runner-helper controls. LTD-VAL-003 therefore returns to Retired and its single reader row is removed; all forty-five identities, owners, analyzers, cases and inherited guards remain. The acceptance recorded a kernel count of 3,921, which closes the raise window of DL-0045 and becomes the ratchet again. The changed lifecycle and governance require the verifier to replay Phase 0 before the Phase-1 gate, and no status or receipt line is edited by hand.
**Rejected alternatives**: Keeping the binding Active after its owner passed would refuse the successor gate as an unrecorded post-pass transition. Retiring it before a qualified pass would claim closure without evidence.
**Affected documents**: `DEVELOPMENT_PLAN/legacy_tracking_for_deletion.md`
**Replaces**: N/A
**Replaced by**: N/A

### DL-0051 — A qualified Phase-1 pass retires the bounded-matrix binding

**Date**: 2026-11-28
**Decision**: The complete Phase-1 acceptance recorded by [receipt `0c6ff7a78475696cb4914764e687bb39f5d05a41a1bc2e60fad8219c95e29326`](../validation-records/generation-0dac22cfe199ed03/receipts/phase-01-0c6ff7a78475696cb4914764e687bb39f5d05a41a1bc2e60fad8219c95e29326-8de58415a5b0aee300c4f790459a4d7622a0daff53d8732a4906721b186dec86/receipt.tsv) ran this phase's generated-mutant matrix as the bounded cold-unit matrix of [DL-0045](#dl-0045--phase-0-reopens-for-iteration-custody-and-phase-1-owns-the-bounded-cold-matrix), at width 8 under the cap of 8, and qualified LTD-VAL-009 with its eight cases. LTD-VAL-009 therefore becomes Retired and its single reader row is removed; all forty-five identities, owners, analyzers, cases and inherited guards remain. The changed lifecycle and governance require the verifier to replay through Phase 1 before the Phase-2 gate, and no status or receipt line is edited by hand.
**Rejected alternatives**: Keeping the binding Active after its owner passed would refuse the successor gate as an unrecorded post-pass transition. Retiring it before a qualified pass would claim closure without evidence.
**Affected documents**: `DEVELOPMENT_PLAN/legacy_tracking_for_deletion.md`
**Replaces**: N/A
**Replaced by**: N/A

### DL-0052 — The plan ordinals become sequential

**Date**: 2026-11-30
**Decision**: The forty-six hardware-bearing phases that held ordinals 50 through 95 are renumbered 10 through 55 by subtracting forty, so the plan's domain is the contiguous 0 through 55 and the ordinals 10 through 49, which [DL-0008](#dl-0008--plan-re-sequence-into-a-vertical-slice) reserved, stop being a rule. The phase files are renamed to their new ordinals; the compiled phase-identity table, the tracker, every sprint identifier and anchor, every cross-reference in the governed corpus and the Haskell test literals follow the table, and the reserved-gap rules in the plan rulebooks, the overview, the later-phases index and the status frontier are removed. Earlier decision-log entries, archived validation records and the old-number columns of the legacy audit map keep the numbers in force when they were written, and this entry is their map: an old ordinal from 50 through 95 is the new ordinal minus forty. Phases 0, 1 and 2 keep their ordinals and receipts, but the changed compiled table changes the verifier, so the verifier instructs a replay before the next gate, and no status or receipt line is edited by hand. Passages that state a rule about the former gap are rewritten and link this entry; the remaining amendments are substitutions of one number for another, named in this entry and the continuation entries that follow it, 13 in all.
**Rejected alternatives**: Keeping the reserved gap, as DL-0008 chose in order to avoid renumbering churn, leaves a permanent exception in every ordinal rule and a hole that nothing is planned to fill. Adding aliases from the old numbers to the new ones creates a second ordinal authority beside the compiled table.
**Affected documents**: `DEVELOPMENT_PLAN/development_plan_gate_integrity.md`, `DEVELOPMENT_PLAN/development_plan_phase_model.md`, `DEVELOPMENT_PLAN/development_plan_standards.md`, `DEVELOPMENT_PLAN/legacy_tracking_for_deletion.md`, `documents/engineering/README.md`
**Replaces**: N/A
**Replaced by**: N/A

### DL-0053 — The ordinal renumbering amends further frozen documents (2 of 14)

**Date**: 2026-11-30
**Decision**: Continues [DL-0052](#dl-0052--the-plan-ordinals-become-sequential): this entry names the frozen documents, at most five to an entry, whose ordinal references changed when the hardware-bearing phases were renumbered 10 through 55. Each change substitutes the new number for the former one and changes no rule.
**Rejected alternatives**: Naming every amended path in one entry, which the entry format forbids beyond five paths.
**Affected documents**: `documents/engineering/app_vs_deployment_doctrine.md`, `documents/engineering/apple_metal_headless_builds.md`, `documents/engineering/backup_recovery_doctrine.md`, `documents/engineering/bootstrap_sequence_doctrine.md`, `documents/engineering/capability_extension_doctrine.md`
**Replaces**: N/A
**Replaced by**: N/A

### DL-0054 — The ordinal renumbering amends further frozen documents (3 of 14)

**Date**: 2026-11-30
**Decision**: Continues [DL-0052](#dl-0052--the-plan-ordinals-become-sequential): this entry names the frozen documents, at most five to an entry, whose ordinal references changed when the hardware-bearing phases were renumbered 10 through 55. Each change substitutes the new number for the former one and changes no rule.
**Rejected alternatives**: Naming every amended path in one entry, which the entry format forbids beyond five paths.
**Affected documents**: `documents/engineering/chaos_failover_doctrine.md`, `documents/engineering/chaos_failover_second_axis.md`, `documents/engineering/chaos_failover_worked_examples.md`, `documents/engineering/cluster_lifecycle_doctrine.md`, `documents/engineering/cluster_topology_doctrine.md`
**Replaces**: N/A
**Replaced by**: N/A

### DL-0055 — The ordinal renumbering amends further frozen documents (4 of 14)

**Date**: 2026-11-30
**Decision**: Continues [DL-0052](#dl-0052--the-plan-ordinals-become-sequential): this entry names the frozen documents, at most five to an entry, whose ordinal references changed when the hardware-bearing phases were renumbered 10 through 55. Each change substitutes the new number for the former one and changes no rule.
**Rejected alternatives**: Naming every amended path in one entry, which the entry format forbids beyond five paths.
**Affected documents**: `documents/engineering/content_addressing_determinism.md`, `documents/engineering/content_addressing_doctrine.md`, `documents/engineering/daemon_topology_doctrine.md`, `documents/engineering/deterministic_simulation_doctrine.md`, `documents/engineering/dsl_doctrine.md`
**Replaces**: N/A
**Replaced by**: N/A

### DL-0056 — The ordinal renumbering amends further frozen documents (5 of 14)

**Date**: 2026-11-30
**Decision**: Continues [DL-0052](#dl-0052--the-plan-ordinals-become-sequential): this entry names the frozen documents, at most five to an entry, whose ordinal references changed when the hardware-bearing phases were renumbered 10 through 55. Each change substitutes the new number for the former one and changes no rule.
**Rejected alternatives**: Naming every amended path in one entry, which the entry format forbids beyond five paths.
**Affected documents**: `documents/engineering/formal_model_doctrine.md`, `documents/engineering/gate_runner_doctrine.md`, `documents/engineering/gateway_migration_doctrine.md`, `documents/engineering/gateway_migration_model_doctrine.md`, `documents/engineering/generated_artifacts_doctrine.md`
**Replaces**: N/A
**Replaced by**: N/A

### DL-0057 — The ordinal renumbering amends further frozen documents (6 of 14)

**Date**: 2026-11-30
**Decision**: Continues [DL-0052](#dl-0052--the-plan-ordinals-become-sequential): this entry names the frozen documents, at most five to an entry, whose ordinal references changed when the hardware-bearing phases were renumbered 10 through 55. Each change substitutes the new number for the former one and changes no rule.
**Rejected alternatives**: Naming every amended path in one entry, which the entry format forbids beyond five paths.
**Affected documents**: `documents/engineering/host_cluster_comms_doctrine.md`, `documents/engineering/image_build_doctrine.md`, `documents/engineering/inforcespec_migration_doctrine.md`, `documents/engineering/lift_and_compose_doctrine.md`, `documents/engineering/low_code_ui_runtime_doctrine.md`
**Replaces**: N/A
**Replaced by**: N/A

### DL-0058 — The ordinal renumbering amends further frozen documents (7 of 14)

**Date**: 2026-11-30
**Decision**: Continues [DL-0052](#dl-0052--the-plan-ordinals-become-sequential): this entry names the frozen documents, at most five to an entry, whose ordinal references changed when the hardware-bearing phases were renumbered 10 through 55. Each change substitutes the new number for the former one and changes no rule.
**Rejected alternatives**: Naming every amended path in one entry, which the entry format forbids beyond five paths.
**Affected documents**: `documents/engineering/low_code_ui_workflow_lifting.md`, `documents/engineering/migration_doctrine.md`, `documents/engineering/monitoring_doctrine.md`, `documents/engineering/namespace_layout_doctrine.md`, `documents/engineering/network_fabric_doctrine.md`
**Replaces**: N/A
**Replaced by**: N/A

### DL-0059 — The ordinal renumbering amends further frozen documents (8 of 14)

**Date**: 2026-11-30
**Decision**: Continues [DL-0052](#dl-0052--the-plan-ordinals-become-sequential): this entry names the frozen documents, at most five to an entry, whose ordinal references changed when the hardware-bearing phases were renumbered 10 through 55. Each change substitutes the new number for the former one and changes no rule.
**Rejected alternatives**: Naming every amended path in one entry, which the entry format forbids beyond five paths.
**Affected documents**: `documents/engineering/platform_services_doctrine.md`, `documents/engineering/pulsar_client_doctrine.md`, `documents/engineering/pulumi_iac_doctrine.md`, `documents/engineering/readiness_ordering_doctrine.md`, `documents/engineering/release_lifecycle_doctrine.md`
**Replaces**: N/A
**Replaced by**: N/A

### DL-0060 — The ordinal renumbering amends further frozen documents (9 of 14)

**Date**: 2026-11-30
**Decision**: Continues [DL-0052](#dl-0052--the-plan-ordinals-become-sequential): this entry names the frozen documents, at most five to an entry, whose ordinal references changed when the hardware-bearing phases were renumbered 10 through 55. Each change substitutes the new number for the former one and changes no rule.
**Rejected alternatives**: Naming every amended path in one entry, which the entry format forbids beyond five paths.
**Affected documents**: `documents/engineering/repository_layout_doctrine.md`, `documents/engineering/resource_capacity_construction.md`, `documents/engineering/resource_capacity_doctrine.md`, `documents/engineering/resource_capacity_folds.md`, `documents/engineering/resource_capacity_sources.md`
**Replaces**: N/A
**Replaced by**: N/A

### DL-0061 — The ordinal renumbering amends further frozen documents (10 of 14)

**Date**: 2026-11-30
**Decision**: Continues [DL-0052](#dl-0052--the-plan-ordinals-become-sequential): this entry names the frozen documents, at most five to an entry, whose ordinal references changed when the hardware-bearing phases were renumbered 10 through 55. Each change substitutes the new number for the former one and changes no rule.
**Rejected alternatives**: Naming every amended path in one entry, which the entry format forbids beyond five paths.
**Affected documents**: `documents/engineering/resource_capacity_storage.md`, `documents/engineering/resource_capacity_types.md`, `documents/engineering/service_capability_doctrine.md`, `documents/engineering/single_logical_data_plane_doctrine.md`, `documents/engineering/storage_lifecycle_doctrine.md`
**Replaces**: N/A
**Replaced by**: N/A

### DL-0062 — The ordinal renumbering amends further frozen documents (11 of 14)

**Date**: 2026-11-30
**Decision**: Continues [DL-0052](#dl-0052--the-plan-ordinals-become-sequential): this entry names the frozen documents, at most five to an entry, whose ordinal references changed when the hardware-bearing phases were renumbered 10 through 55. Each change substitutes the new number for the former one and changes no rule.
**Rejected alternatives**: Naming every amended path in one entry, which the entry format forbids beyond five paths.
**Affected documents**: `documents/engineering/substrate_doctrine.md`, `documents/engineering/tenancy_doctrine.md`, `documents/engineering/testing_spoof_resistance.md`, `documents/engineering/ui_realtime_coordination_doctrine.md`, `documents/engineering/validation_frame_doctrine.md`
**Replaces**: N/A
**Replaced by**: N/A

### DL-0063 — The ordinal renumbering amends further frozen documents (12 of 14)

**Date**: 2026-11-30
**Decision**: Continues [DL-0052](#dl-0052--the-plan-ordinals-become-sequential): this entry names the frozen documents, at most five to an entry, whose ordinal references changed when the hardware-bearing phases were renumbered 10 through 55. Each change substitutes the new number for the former one and changes no rule.
**Rejected alternatives**: Naming every amended path in one entry, which the entry format forbids beyond five paths.
**Affected documents**: `documents/engineering/vault_pki_doctrine.md`, `documents/illegal_state/illegal_state_capability_messaging.md`, `documents/illegal_state/illegal_state_catalog.md`, `documents/illegal_state/illegal_state_lifecycle.md`, `documents/illegal_state/illegal_state_ml_asset.md`
**Replaces**: N/A
**Replaced by**: N/A

### DL-0064 — The ordinal renumbering amends further frozen documents (13 of 14)

**Date**: 2026-11-30
**Decision**: Continues [DL-0052](#dl-0052--the-plan-ordinals-become-sequential): this entry names the frozen documents, at most five to an entry, whose ordinal references changed when the hardware-bearing phases were renumbered 10 through 55. Each change substitutes the new number for the former one and changes no rule.
**Rejected alternatives**: Naming every amended path in one entry, which the entry format forbids beyond five paths.
**Affected documents**: `documents/illegal_state/illegal_state_multicluster.md`, `documents/illegal_state/illegal_state_security.md`, `documents/illegal_state/illegal_state_storage.md`, `documents/illegal_state/illegal_state_techniques.md`, `documents/illegal_state/illegal_state_tenancy.md`
**Replaces**: N/A
**Replaced by**: N/A

### DL-0065 — The ordinal renumbering amends further frozen documents (14 of 14)

**Date**: 2026-11-30
**Decision**: Continues [DL-0052](#dl-0052--the-plan-ordinals-become-sequential): this entry names the frozen documents, at most five to an entry, whose ordinal references changed when the hardware-bearing phases were renumbered 10 through 55. Each change substitutes the new number for the former one and changes no rule.
**Rejected alternatives**: Naming every amended path in one entry, which the entry format forbids beyond five paths.
**Affected documents**: `documents/illegal_state/illegal_state_topology.md`
**Replaces**: N/A
**Replaced by**: N/A

### DL-0066 — A qualified Phase-2 pass retires the layout and naming bindings

**Date**: 2026-12-03
**Decision**: The complete Phase-2 acceptance recorded by [receipt `af7b09a704610f98f2df930d274b34300bdafe9857b392fae2b64248497c7d52`](../validation-records/generation-eb36fddf1560cf45/receipts/phase-02-af7b09a704610f98f2df930d274b34300bdafe9857b392fae2b64248497c7d52-6408d2be1f2c829874cabec32212f463a92ef73302e1e438404edddeaf27ed0f/receipt.tsv) closed `LTD-SRC-000`, `LTD-SRC-001`, `LTD-SRC-005`, `LTD-SRC-006`, `LTD-SRC-008`, `LTD-META-001`, and `LTD-NAME-001` through the compiled inventory. Each becomes Retired and its single reader row is removed; all forty-five identities, owners, analyzers, cases and inherited guards remain. The changed lifecycle and governance require the verifier to replay through Phase 2 before the Phase-3 gate, and no status or receipt line is edited by hand.
**Rejected alternatives**: Keeping the bindings Active after their owner passed refuses the Phase-3 gate as an unrecorded post-pass transition, which its first complete run showed. Retiring them before a qualified pass would claim closure without evidence.
**Affected documents**: `DEVELOPMENT_PLAN/legacy_tracking_for_deletion.md`
**Replaces**: N/A
**Replaced by**: N/A

### DL-0067 — A qualified Phase-3 pass retires the typed-spine bindings

**Date**: 2026-12-04
**Decision**: The complete Phase-3 acceptance recorded by [receipt `e8e80ba69b9b290197b23606d908c133c7fdd49d53bb354b9fa5dee652ab6b2b`](../validation-records/generation-0c7cfaad4f7bd382/receipts/phase-03-e8e80ba69b9b290197b23606d908c133c7fdd49d53bb354b9fa5dee652ab6b2b-18159c77509295393a8bb5c69a98bda8f146ec2cdac365546868ebbd053dad8b/receipt.tsv) closed `LTD-SRC-002`, `LTD-SRC-003`, `LTD-VAL-005`, `LTD-DOC-001`, `LTD-DSL-001`, `LTD-DSL-002`, and `LTD-DSL-009` through the compiled inventory. Each becomes Retired and its single reader row is removed; all forty-five identities, owners, analyzers, cases and inherited guards remain. The changed lifecycle and governance require the verifier to replay through Phase 3 before the Phase-4 gate, and no status or receipt line is edited by hand. The same pass leaves three doctrine paragraphs that still described Phase 3 as owing its qualification; each is restated as an observed implementation citing the Phase-3 gate, since the doc-check honesty rule refuses an owed paragraph once its owning phase is Done.
**Rejected alternatives**: Keeping the bindings Active after their owner passed refuses the Phase-4 gate as an unrecorded post-pass transition, as the Phase-2 retirement showed. Retiring them before a qualified pass would claim closure without evidence.
**Affected documents**: `DEVELOPMENT_PLAN/legacy_tracking_for_deletion.md`, `documents/engineering/cluster_topology_doctrine.md`, `documents/engineering/service_capability_doctrine.md`, `documents/engineering/testing_doctrine.md`
**Replaces**: N/A
**Replaced by**: N/A

### DL-0068 — A qualified Phase-4 pass retires the witness-rendering binding

**Date**: 2026-12-08
**Decision**: The complete Phase-4 acceptance recorded by [receipt `df14b60d0892201f27d82e67583ec60db69814f5b3fe0c97d56afb8b9145e8f3`](../validation-records/generation-767a175bb59178d8/receipts/phase-04-df14b60d0892201f27d82e67583ec60db69814f5b3fe0c97d56afb8b9145e8f3-5e300cc6ed9560909a86f61c4599c511f3e8c1c915cdc58926d2faa7a2d38e89/receipt.tsv) retires `LTD-DSL-003`. Remove its reader row and retain its typed identity, owner, analyzer, case set, and inherited guard. Restate the achieved fixed-placement, fit, and witness-rendering checks in the owning doctrine. Replay through Phase 4 after the lifecycle and governance change.
**Rejected alternatives**: A premature retirement would claim closure before its gate. Keeping the binding Active after acceptance would make the successor refuse the unrecorded transition.
**Affected documents**: `DEVELOPMENT_PLAN/legacy_tracking_for_deletion.md`, `documents/engineering/cluster_topology_doctrine.md`, `documents/engineering/dsl_doctrine.md`, `documents/engineering/resource_capacity_doctrine.md`, `documents/engineering/resource_capacity_folds.md`
**Replaces**: N/A
**Replaced by**: N/A

### DL-0069 — The Pulumi doctrine records the bounded Phase-4 witness result

**Date**: 2026-12-08
**Decision**: Cite the Phase-4 witness result recorded by DL-0068 in the Pulumi doctrine. Keep the shared runtime-storage fold and provider readback under their existing implementation and qualification boundaries.
**Rejected alternatives**: Treating all storage and provider observations as complete would exceed Phase 4's evidence. Keeping the joint specification in one paragraph would make the completed witness obligation appear open.
**Affected documents**: `documents/engineering/pulumi_iac_doctrine.md`
**Replaces**: N/A
**Replaced by**: N/A

### DL-0070 — A qualified Phase-5 pass records the bake-catalog result

**Date**: 2026-12-13
**Decision**: The complete Phase-5 acceptance recorded by [receipt `1c1d3bee8d10bf9099401a0b51f06ad3c74225906553efeb639f72a7be1f16ac`](../validation-records/generation-e6c0f3aaed42aa8d/receipts/phase-05-1c1d3bee8d10bf9099401a0b51f06ad3c74225906553efeb639f72a7be1f16ac-95619916818fdd7e4441d479d100d5b922314cc8837c67a1727448b31786b841/receipt.tsv) lets the image-build doctrine state the `Amoebius.Image.Bake` catalog projection as an observed implementation. The complete service-binary inventory stays owed by Phase 16.
**Rejected alternatives**: Leaving the paragraph in specification voice after acceptance would keep a completed obligation appearing open. Claiming the service-binary inventory would exceed Phase 5's evidence.
**Affected documents**: `documents/engineering/image_build_doctrine.md`
**Replaces**: N/A
**Replaced by**: N/A

### DL-0071 — The reproduced Phase-5 pass retires the substrate and recipe binding

**Date**: 2026-12-19
**Decision**: The [reproduced Phase-5 receipt](../validation-records/generation-968f711955298217/receipts/phase-05-0dcffd61620a320be7413da4ee220d82436d3ce7af3794119b8e376711109260-80d8bc1248c7dd6cd7332ebd04be2720a5115d82b23700129ae11c4ddcbf93ab/receipt.tsv) carries the complete owning qualification for `LTD-DSL-004`. Record its Retired state in Haskell and remove its active reader row. Retain the analyzer, its six canonical case pairs and the exact-source predecessor join. Reconcile the Phase-5 plan with the recorded result. The lifecycle and governance changes require numerical replay before the next integrated gate. Image execution and publication retain their existing owners.
**Rejected alternatives**: Keeping the binding Active leaves Phase 6 with an unrecorded lifecycle transition. Dropping the analyzer or its cases discards the required inherited qualification.
**Affected documents**: `DEVELOPMENT_PLAN/legacy_tracking_for_deletion.md`, `DEVELOPMENT_PLAN/phase_05_substrates_lanes_image_recipe.md`
**Replaces**: N/A
**Replaced by**: N/A

## 3. Errata register

Each erratum names the passage corrected and the entry that decided the correction. The corrected passage
links the entry; this table is the index.

| Erratum | Document and section | Correction | Entry |
|---|---|---|---|
| E1 | `substrate_doctrine.md` §4; `extension_conformance_doctrine.md` §8 | A substrate is a catalog member with a profile, never an extension. | [DL-0001](#dl-0001--substrates-are-a-closed-catalog-with-one-profile-site) |
| E2 | `dsl_doctrine.md` §4; `capability_extension_doctrine.md` §3; `extension_conformance_doctrine.md` §2 and §3 | One `ExtensionSpec` record, spelled once; `ExtensionName` retired. | [DL-0002](#dl-0002--one-extensionspec-record-is-the-extension-seam) |
| E3 | `app_vs_deployment_doctrine.md` §2; `low_code_ui_runtime_doctrine.md` §7 | Business logic defined; the algebra owed by Phase 8. | [DL-0003](#dl-0003--business-logic-is-defined) |
| E4 | `dsl_doctrine.md` §4; `app_vs_deployment_doctrine.md` §11 | The typed spec records spelled once, owed by Phase 3. | [DL-0004](#dl-0004--the-typed-spec-records-are-spelled-once) |
| E5 | Implementation ledgers in `dsl_doctrine.md`, `extension_conformance_doctrine.md`, `low_code_ui_runtime_doctrine.md`, and the tracker | Struck. | [DL-0006](#dl-0006--the-honesty-backlog-is-struck-or-re-mooded) |
| E6 | False present tense about unbuilt machinery across the doctrine suite and the glossary | Re-mooded into specification voice with "owed by" links. | [DL-0006](#dl-0006--the-honesty-backlog-is-struck-or-re-mooded) |
| E7 | Sibling-project source paths in `manifest_generation_doctrine.md` §3, `release_lifecycle_doctrine.md` §8, and `service_capability_doctrine.md` §7 | Spelled with the sibling project's prefix; outside the honesty trigger. | [DL-0011](#dl-0011--the-honesty-rule-scope-and-trigger) |

## Related Documents

- [Documentation standards](./documentation_standards.md) — the freeze rule this log serves
- [Legacy register](../DEVELOPMENT_PLAN/legacy_tracking_for_deletion.md) — active divergence and the audit map
- [Development-plan tracker](../DEVELOPMENT_PLAN/README.md) — the validation frontier
- [Gate-runner doctrine](./engineering/gate_runner_doctrine.md) — the validator that DL-0007 specifies
- [Phase 0](../DEVELOPMENT_PLAN/phase_00_documentation_suite.md) — the phase that implements the decisions above
