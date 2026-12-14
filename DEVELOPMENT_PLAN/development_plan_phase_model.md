# Development Plan: the phase model

> **Purpose**: Define phase status, strict numerical gate order, the pre-hardware barrier, substrate honesty,
> reopening, and sprint-sized seams.
> **Read this if**: a phase's status, order, dependency, substrate, or scope is being decided.

This slice owns the phase model. [`README.md`](README.md) is the sole current-status tracker;
[`development_plan_gate_integrity.md`](development_plan_gate_integrity.md) owns the validation contract.

<details>
<summary>Link-graph metadata</summary>

**Status**: Authoritative source
**Supersedes**: N/A
**Referenced by**: DEVELOPMENT_PLAN/README.md, DEVELOPMENT_PLAN/development_plan_gate_integrity.md, DEVELOPMENT_PLAN/development_plan_standards.md, DEVELOPMENT_PLAN/legacy_tracking_for_deletion.md, DEVELOPMENT_PLAN/phase_00_documentation_suite.md, DEVELOPMENT_PLAN/phase_02_repository_layout_conformance.md, DEVELOPMENT_PLAN/phase_03_typed_spine.md, DEVELOPMENT_PLAN/phase_04_witness_manifests_capacity_storage.md, DEVELOPMENT_PLAN/phase_06_extension_admission_attested_scope.md, DEVELOPMENT_PLAN/phase_07_child_clusters_obligation_teardown.md, DEVELOPMENT_PLAN/phase_08_ui_program_language_binding.md, DEVELOPMENT_PLAN/phase_09_dsl_barrier.md, DEVELOPMENT_PLAN/phase_10_host_assert_cli.md, DEVELOPMENT_PLAN/phase_11_host_ensure_kernel.md, DEVELOPMENT_PLAN/phase_12_linux_engine_bringup.md, DEVELOPMENT_PLAN/phase_13_apple_engine_bringup.md, DEVELOPMENT_PLAN/phase_14_windows_engine_bringup.md, DEVELOPMENT_PLAN/phase_15_bootstrap_coordinator_kind.md, DEVELOPMENT_PLAN/phase_16_base_image_registry.md, DEVELOPMENT_PLAN/phase_17_complementary_arch_child.md, DEVELOPMENT_PLAN/phase_18_object_reconciler.md, DEVELOPMENT_PLAN/phase_19_capacity_scheduler.md, DEVELOPMENT_PLAN/phase_20_retained_storage.md, DEVELOPMENT_PLAN/phase_21_vault_pki.md, DEVELOPMENT_PLAN/phase_22_platform_backbone.md, DEVELOPMENT_PLAN/phase_23_platform_services_2.md, DEVELOPMENT_PLAN/phase_24_keycloak_ingress.md, DEVELOPMENT_PLAN/phase_25_live_dsl_deploy.md, DEVELOPMENT_PLAN/phase_26_app_tenancy.md, DEVELOPMENT_PLAN/phase_27_pulsar_client.md, DEVELOPMENT_PLAN/phase_28_user_tenant_isolation_live.md, DEVELOPMENT_PLAN/phase_29_content_store_workflow.md, DEVELOPMENT_PLAN/phase_30_ui_projection_runtime.md, DEVELOPMENT_PLAN/phase_31_release_lifecycle.md, DEVELOPMENT_PLAN/phase_32_ui_program_release.md, DEVELOPMENT_PLAN/phase_33_network_fabric_wireguard.md, DEVELOPMENT_PLAN/phase_34_multicluster_spawn_georepl.md, DEVELOPMENT_PLAN/phase_35_gateway_migration_drills.md, DEVELOPMENT_PLAN/phase_36_provider_deploy_checkpoint.md, DEVELOPMENT_PLAN/phase_37_provider_child_bringup.md, DEVELOPMENT_PLAN/phase_38_provider_ebs_credential.md, DEVELOPMENT_PLAN/phase_39_provider_dynamic_nodes.md, DEVELOPMENT_PLAN/phase_40_determinism_jitcache.md, DEVELOPMENT_PLAN/phase_41_ui_single_tenant_live.md, DEVELOPMENT_PLAN/phase_42_ui_multi_tenant_live.md, DEVELOPMENT_PLAN/phase_43_ui_rollout_reconnect.md, DEVELOPMENT_PLAN/phase_44_ui_ha_multizone.md, DEVELOPMENT_PLAN/phase_45_offline_replay_receipts.md, DEVELOPMENT_PLAN/phase_46_offline_blobs_isolation.md, DEVELOPMENT_PLAN/phase_47_offline_release_evolution.md, DEVELOPMENT_PLAN/phase_48_offline_multizone_continuity.md, DEVELOPMENT_PLAN/phase_49_apple_metal_host_daemon.md, DEVELOPMENT_PLAN/phase_50_test_topology_live.md, DEVELOPMENT_PLAN/phase_51_infernix_rederivation.md, DEVELOPMENT_PLAN/phase_52_infernix_ui_rederivation.md, DEVELOPMENT_PLAN/phase_53_jitml_rederivation.md, DEVELOPMENT_PLAN/phase_54_jitml_ui_rederivation.md, DEVELOPMENT_PLAN/phase_55_webapp_rederivation.md, DEVELOPMENT_PLAN/substrates.md, documents/decision_log.md, documents/engineering/formal_model_doctrine.md, documents/engineering/testing_doctrine.md, documents/engineering/validation_frame_doctrine.md
**Generated sections**: none

</details>

## Contents

- [C. Status vocabulary](#c-status-vocabulary)
- [E. One canonical phase model](#e-one-canonical-phase-model)
- [K. Honesty (proven / tested / assumed)](#k-honesty-proven--tested--assumed)
- [L. One-substrate discipline](#l-one-substrate-discipline)
- [N. Reopening and amending a phase](#n-reopening-and-amending-a-phase)
- [O. Sprint-sized seams and bounded phase gates](#o-sprint-sized-seams-and-bounded-phase-gates)
- [R. Where the cross-cutting invariants live](#r-where-the-cross-cutting-invariants-live)
- [Related Documents](#related-documents)

## C. Status vocabulary

The marker and phrase in the tracker, phase status block, and each sprint must agree.

| Marker | Meaning |
|---|---|
| ✅ **Done** | The complete qualified gate passed for the exact current contract and its status-only result was recorded. |
| 🔄 **Active — NOT VALIDATED** | Work is in progress. No current validation claim is permitted. |
| ⏸️ **Blocked — NOT VALIDATED** | Gate execution and status are held shut by a named predecessor or external prerequisite. Hardware-free implementation may exist under the separate rules in §O. |

The literal `NOT VALIDATED` is mandatory on every non-Done current status. It is deliberately redundant: a
reader must not have to infer that Active or Blocked invalidates historical completion language elsewhere in
a large phase document.

These are the only three phase and sprint status values. Implementation progress and unavailable live
prerequisites belong in prose, not additional status categories.

The generation-2 reset
([DL-0007](../documents/decision_log.md#dl-0007--certification-generation-2-replaces-the-validation-kernel),
[DL-0008](../documents/decision_log.md#dl-0008--plan-re-sequence-into-a-vertical-slice)) withdraws all
generation-1 certifications. Phase 0 becomes Active; every later phase becomes Blocked, and implementation
remains available for repair. The
generation-2 authority must be enforced by Haskell as specified in
[gate integrity §M.0](development_plan_gate_integrity.md#m0-accepted-baseline-and-certification-generation).
This documentation reset does not implement that authority or establish a gate pass.

A complete qualified phase-gate pass is sufficient to change a phase and its sprints to ✅ Done. The agent-run
`accept` records the narrow status patch and immutable accepted bundle after the candidate gate exits;
`preview` records nothing
([DL-0016](../documents/decision_log.md#dl-0016--acceptance-and-replay-publish-the-archive-with-the-status-projection)). The
gate-pass contract is defined by
[`development_plan_gate_integrity.md` §M.6](development_plan_gate_integrity.md#m6-candidate-evidence-and-gate-pass).

The pass result binds two explicit source identities: the tested candidate and one exact
status-only patch. The patch may change only the tracker plus the named phase and
sprint status fields for the closing phase and its successor activation. The immutable Gate summary and
status-free Contents navigation never join that patch. This prevents unrelated edits from borrowing a
prior pass while keeping status recording mechanical. The separate accepted archive is published only after
the pass against that exact status postimage. It is outside the behavioral source closure and is committed
with the status change by the human. Any other change requires another gate run
([DL-0016](../documents/decision_log.md#dl-0016--acceptance-and-replay-publish-the-archive-with-the-status-projection)).

A red `replay` records an immutable void marker for the selected current bundle. The phase can still display
Done because replay does not write a status patch, but that voided bundle cannot qualify as a reproduced
predecessor. The verifier selects the unique latest-issued bundle before applying void markers; it cannot
fall back to an older bundle with the same receipt digest. A complete green replay publishes a later-issued
bundle, or an explicit verifier `reset` reopens the status frontier
([DL-0020](../documents/decision_log.md#dl-0020--revocation-observations-share-the-non-source-archive-boundary)).

Status and implementation progress are separate axes. A dated inspection uses only these terms:

| Progress term | Meaning |
|---|---|
| **No footprint observed** | No attributable implementation was found inside the stated audit boundary. |
| **Observed footprint** | Attributable source, tests, or prior machinery exists; correctness and completeness are unknown. |
| **Known partial** | The inspection names a missing seam, source-policy violation, observer, target, or validation layer. |
| **Validation candidate** | A Haskell gate produced candidate evidence but has not completed every required row successfully. The phase remains NOT VALIDATED. |

Done is machine-checkable only through the complete qualified phase gate. A source path, compilation, or
partial green command is only an observation.

The recorded status surface is one contiguous frontier in table order. Before candidate Phase N runs, every
phase before N in the tracker is Done, Phase N is Active — NOT VALIDATED, and every later phase is Blocked —
NOT VALIDATED. Every sprint of a Done phase is Done; Sprint N.1 is Active at the frontier and its later sprints
are Blocked. A Phase-N pass advances the frontier one row: Phase N and all of its sprints become Done, while
the next row and its first sprint become Active when a successor exists. At the
upper bound every phase and sprint is Done. A missing Done predecessor, two Active phases, a Done gap, or
tracker/phase/sprint disagreement refuses validation.
The same projection rules apply after reopening an affected claim. Compatible historical receipts may
support restoration under `accept` only after the accepted verifier establishes their current
applicability.

---

## E. One canonical phase model

- The current numbered plan is the closed, contiguous domain `0..55`. Fractional identifiers and identifiers
  above 55 are prohibited, and extending the domain takes a new decision-log entry and a new certification
  generation ([DL-0008](../documents/decision_log.md#dl-0008--plan-re-sequence-into-a-vertical-slice)).
  Earlier entries cite the numbers in force when they were written; [DL-0052](../documents/decision_log.md#dl-0052--the-plan-ordinals-become-sequential)
  records the map from the former hardware-phase numbers 50 through 95 to 10 through 55.
- The gates are considered strictly in table order. Except Phase 0, each candidate binds the gate-pass result
  of the previous tracker row, so Phase 10's predecessor is Phase 9. A phase may rely on additional earlier
  capabilities, but those belong in its typed contract or explanatory prose; the structural `Depends on` field
  contains only the exact immediate predecessor and may not skip or append another dependency.
- A sprint belongs to exactly one phase and names only earlier-or-same-phase blockers.
- A new or reordered sequence carries a complete `old id/path → new id/path(s)` audit map, updates every link
  and dependency in the same change, adds any still-active mismatch to the typed Haskell legacy inventory,
  and updates its reader explanation in
  [`legacy_tracking_for_deletion.md`](legacy_tracking_for_deletion.md).
- A band is a reading aid over a contiguous ordinal range, never a second identifier.
- `GenesisTrust` is the non-numbered `BootstrapRoot`: the explicit assumption that native GHCup and GHC
  whose versions satisfy the Haskell compatibility requirements execute correctly. There is no compiler
  byte pin, seven-file input, platform tuple, device, or hardware-host requirement. Selected tool paths and
  version observations are recorded. Phase 1 qualifies version admission and the retained probes; neither
  phase proves the compiler's semantics or publisher identity
  ([DL-0025](../documents/decision_log.md#dl-0025--native-version-checks-replace-toolchain-pins-before-the-dsl-barrier)).
- The accepted seed verifier and its custody boundary are explicit bootstrap assumptions. Phase 0 qualifies
  only its finite seed; it does not depend on the full language, later host transport, or the DSL barrier's
  union corpus. A later verifier is a new content-addressed generation entered by the first `accept` or
  `replay` under it.
- `pb/**` is a pre-phase bootstrap boundary, not a delivered language, test framework, or source of validation
  verdicts. It may ensure the Haskell toolchain, build the binary, and hand off; the Haskell binary owns all
  numbered-phase behaviour and verdicts.

The ordering has one non-negotiable semantic cut:

```text
GenesisTrust (non-numbered root)
  → Phase 0 governance, validator, and finite bootstrap seed
  → Phase 1 native version admission and retained probes; compiler correctness remains assumed
  → Phase 2 layout conformance and source closure
  → Phase 3 the typed spine: one spec to fake-applied bytes
  → Phases 4–8 breadth over the same growing corpus
  → DSL_BARRIER (Phase 9): the union corpus through the shipped binary
  → BOOTSTRAP_HANDOFF (Phase 10): bounded pb handoff
  → HOST_ENSURE (Phase 11): fake-boundary Haskell host ensure
  → FIRST_HARDWARE (Phase 12): first hardware bring-up
  → live platform and domain instances
```

Phase 1's pin and publisher-identity distinction in this ordering follows
[DL-0018](../documents/decision_log.md#dl-0018--plan-claims-follow-the-keyless-gates-observed-scope).

The DSL barrier is not satisfied by replaying earlier exit codes or by a hand-built stage. Its gate carries a
`SpineFact`: an operator-authored specification, rewritten by the runner after the run starts, reaches
fake-applied bytes through the shipped `amoebius` binary, and the applied digest equals the render digest.
Each production stage consumes the preceding stage's typed output, and Phase N's corpus contains Phase N−1's.
Phase 10 and every later phase remain blocked until that barrier gate passes, and every hardware gate binds
the barrier receipt and runs a corpus example through its own subject. This ordering prevents a working
container engine, GPU, cluster, or cloud resource from being used as proxy evidence that the DSL is sound.

“Haskell source closure” is literal at the cut. The DSL barrier requires every `LTD-SRC-*` query, including
Phase-2-owned `LTD-SRC-008`, to be zero. Phase 0 first requires a scoped `SourcePb` zero for its captured
bootstrap source without retiring that binding. The sole remaining non-Haskell behavioral source is the `pb/**`
Python pinned by its SHA-256 as minimal platform discrimination, contained toolchain establishment,
source-bound build, and opaque exec handoff. Phase 10 validates that already-bounded runtime behavior and owns
no source-migration binding. Phase 11 validates the Haskell host-ensure kernel against fake boundaries with
`Substrate: none`; it performs no hardware-specific or live validation. Phase 12 is the first hardware-bearing
validation phase. These roles are fixed and resolve through the compiled phase-identity table under
[DL-0008](../documents/decision_log.md#dl-0008--plan-re-sequence-into-a-vertical-slice): `DSL_BARRIER` is
Phase 9, `BOOTSTRAP_HANDOFF` is Phase 10, `HOST_ENSURE` is Phase 11, and `FIRST_HARDWARE` is Phase 12.

---

## K. Honesty (proven / tested / assumed)

A phase says exactly what one observation supports and no more:

- **Proven for the model** means a checked argument or exhaustive checker establishes a property only within
  the named formal boundary.
- **Tested** means the named cases ran in the named register and no specified counterexample was observed.
- **Assumed** names a premise the run did not observe.
- **UNVERIFIED** names every layer outside the run's register or omitted from its corpus.

Compilation establishes compilation. A property sample establishes that its generated sample found no
counterexample. A fake boundary establishes the protocol presented to that fake. A live run establishes one
observation on one substrate. None silently upgrades to end-to-end correctness.

The register vocabulary is:

| Register | Boundary | Honest claim |
|---|---|---|
| **1** | Pure/in-process Haskell and separately authored semantic oracles; no live infrastructure | Model, decode, bind, plan, render, and other value-level claims only |
| **2** | The real Haskell binary against externally observed fake boundaries; no live infrastructure | Boundary protocol and effect selection, not real-provider fidelity |
| **2.5** | Deterministic simulation activity; never a phase's final gate register | Real concurrent code against a modeled environment; environment fidelity remains assumed |
| **3** | Live infrastructure on one declared substrate/lane | Only the live effects and residue actually observed |

Phase 0 is the finite governance, source-policy, and gate seed and declares no behavioural register. It binds
`GenesisTrust` as an assumption instead of claiming to prove the compiler that built it. A phase gate otherwise
uses one final register. Supporting lower-register checks remain explicit rows; they do not turn a live gate
into several interchangeable gates.

The generation-2 reset permanently invalidates all generation-1 completion evidence for current
certification. Old seals, receipts, hashes, attestations, “built”, “validated”, “policy-conformant”,
scoped-instance results, or Done prose may remain only when explicitly labelled `Invalidated historical
record`; such a block carries one decision-log link, names no identifier, and cannot be reactivated or cited
as a current candidate. Every phase must satisfy its rewritten gate in table order.

A gate writes a generated candidate ledger beneath `.build/runs/**`. The accepted verifier must authenticate
its execution, qualification, scope, observations, and custody before issuing the verified status patch.
A green ledger or content digest alone cannot authorize a transition. After the candidate gate exits,
agent-run `accept` rechecks the preimage, applies the emitted patch, and publishes the bounded accepted bundle;
`preview` applies nothing. The human commits the worktree change
([DL-0016](../documents/decision_log.md#dl-0016--acceptance-and-replay-publish-the-archive-with-the-status-projection)).
The tracker never embeds or manufactures a run transcript.

An already-Done phase may run a receipt refresh against its exact current source, with an identity status
projection and a new immutable archive bundle. The verifier re-acquires status before it refreshes the next
Done phase. A refresh adds authenticated regression evidence without advancing the frontier
([DL-0016](../documents/decision_log.md#dl-0016--acceptance-and-replay-publish-the-archive-with-the-status-projection)).
The accepted dependency graph determines whether changes require that refresh or reopening under §N.
Unchanged qualified closures remain reusable; changed closures and affected consumers require revalidation.
Unknown impact fails closed under [gate integrity §M.6](development_plan_gate_integrity.md#m6-candidate-evidence-and-gate-pass).

---

## L. One-substrate discipline

`Substrate: none` means the claim is decidable without hardware-specific or live infrastructure. It does not
mean “validated inside a container.” Before the Phase-10 gate passes, a pure candidate invokes the exact
source-bound Haskell binary directly. Phase 0 assumes the semantic correctness of version-compatible native GHCup and GHC. Phase 1 checks
those versions and retained probes; neither requires toolchain byte pins, archive/signature files, a fixed
OS or CPU architecture, devices, or privileged host facilities
([DL-0025](../documents/decision_log.md#dl-0025--native-version-checks-replace-toolchain-pins-before-the-dsl-barrier)). After the Phase-10 gate passes, later pure work may use that bounded handoff.
Either route precedes every image, container-engine, registry, cluster, GPU, or cloud phase.

A phase that requires a real substrate declares exactly one of `apple`, `linux-cpu`, `linux-cuda`, or
`windows`, plus its natural lane. It proves only the lane actually observed. Emulation, cross-building, or a
baseline result cannot establish a specialized lane.

The closed lane vocabulary also includes `provider`. It is a managed target lane driven from one declared
`linux-cpu` parent, not a substrate/architecture composite. The phase records the parent's natural
architecture as an observation and the managed resources under its Resource-provision contract; neither
`linux-cpu → provider` nor `linux-cpu/amd64 → provider` is a valid field value.

The sequencing rules are strict:

1. Phase 0 declares no behavioural register; Phases 1 through 11 use Register 1 or 2 and `Substrate: none`.
   No phase through Phase 11 may perform hardware-specific or live validation. Phase 12 is the first phase
   permitted to do so.
2. The full DSL pipeline passes its gate before the Phase-11 fake-host takeover or Phase-12 hardware
   bring-up can be validation work.
3. Hardware-specific checks begin only in their numerically owned phase after all predecessor gates pass.
4. A live phase may run supporting pure, fake, or simulated checks, but its final claim remains Register 3 on
   the one declared substrate.
5. A substrate unavailable to the operator blocks that phase; it is never replaced by a mock, another
   architecture, or documentation saying the command would pass.

Container-image replay may later confirm toolchain/runtime parity, but it cannot retroactively strengthen
pre-hardware DSL validation. The retired rule that all language validation must first run inside
`amoebius-base` inverted the dependency order and is prohibited.

---

## N. Reopening and amending a phase

A phase reopens when its accepted claim fails or loses current compatibility. A source edit alone does not
erase an earlier observation. The accepted verifier computes the affected closure before permitting reuse;
unknown impact is an unresolved validation dependency.

A red replay alone does not reopen the status projection: its tracked void marker excludes the current
bundle from predecessor use while Done remains recorded. The verifier requires a new complete green replay
or an explicit `reset` before later gates may advance
([DL-0020](../documents/decision_log.md#dl-0020--revocation-observations-share-the-non-source-archive-boundary)).

1. Propose contract changes separately from the candidate that must satisfy them. Preserve existing accepted
   obligations until the baseline-revision procedure admits their replacement.
2. Move the frontier to the earliest affected phase. Make that phase Active and its successors Blocked,
   preserving the single contiguous status vector and resetting their sprint projections.
3. Record which evidence is incompatible and retain compatible receipts as historical observations.
4. Add implementation mismatches to the typed Haskell legacy inventory and its single reader explanation.
5. Revalidate affected closures and consumers in table order. The accepted verifier may restore an
   unaffected successor from compatible authenticated evidence without rerunning its unchanged closure.
6. Name the typed reset cause. A reset is receipt-bearing and carries
   `ResetCause { validatorGap :: Text, productGap :: LtdId }`, where the legacy identifier has an owning
   phase; the frontier moves no higher than that owning phase, and a reset with no product gap is refused
   while any `LTD-DSL-*` row is open.

Reopening, qualification, the
[failure-driven diagnostic iteration](../documents/engineering/testing_failure_iteration.md#153-the-loop) that
follows a red gate, and the gate runs themselves are agent work within accepted scope and need no intermediate
confirmation ([DL-0047](../documents/decision_log.md#dl-0047--the-plan-rulebooks-adopt-failure-driven-iteration)).
The reset itself, and every status transition it or a pass implies, is written only by the
verifier's `reset` or `accept`, whose receipts must reproduce under `replay`
([DL-0013](../documents/decision_log.md#dl-0013--validation-authority-is-mechanical-and-receipts-are-reproducible))).
Baseline revision cannot authorize a candidate to discard the requirement that made its own gate fail.

An `Invalidated historical record` block may preserve minimal audit context inside `## Phase Status`. It ends
at the next `##` heading and is always non-normative. It may state what an earlier run claimed, but it may not
contain an operative command, current path, reusable hash, status rule, dependency, or instruction to
restore the result. Git history and the immutable accepted bundle retain detail; the block is never an
evidence source ([DL-0016](../documents/decision_log.md#dl-0016--acceptance-and-replay-publish-the-archive-with-the-status-projection)).

No later phase exists to undo an earlier phase. If new understanding makes Phase N wrong, Phase N is reopened
and the later consumers are updated to the new contract. No finding is deferred out of the phase that owns
its removal merely to allow an earlier green status.

---

## O. Sprint-sized seams and bounded phase gates

A sprint owns one primary implementation seam: one algebra, interpreter, generator, boundary adapter,
runtime transition, or falsifiable operational claim. Supporting tests and documentation may accompany it.

A phase groups only the seams necessary for one cohesive acceptance claim. It splits when it would otherwise
need a second final register, a second real substrate, or a second independently useful capability claim. The
phase gate enumerates every sprint's independent validation result; a broad phase-level success bit cannot
replace missing sprint evidence.

Every sprint has:

- one concrete Haskell implementation target, except documentation-only work;
- one independently stated validation claim and oracle boundary;
- positive and paired-negative cases appropriate to that seam;
- at least one changed-subject mutant per independent behavioural deliverable, plus a
  weaken-the-constraint mutant for each foreclosure claim, per
  [`development_plan_gate_integrity.md` §M.3](development_plan_gate_integrity.md#m3-mutants-must-prove-that-they-changed-the-subject);
- named legacy IDs it must reduce to zero; and
- explicit `UNVERIFIED` residue.

Implementation readiness and sprint status are separate. As defined by
[`development_plan_standards.md` §F](development_plan_standards.md#f-the-sprint-block-format), observed
deliverables and component diagnostics may unblock the next implementation seam without changing status. They
change no status and cannot substitute for the complete candidate run or parent-gate qualification. A later
`Substrate: none` sprint may likewise be prepared ahead of the gate frontier after its exact typed contract and
independent oracle exist. It may perform only hardware-free implementation and component diagnostics: no later
gate, candidate evidence, predecessor consumption, pre-handoff `pb` transport, or live-resource interaction is
admissible.

A complete phase candidate runs as `accept`, the single full run of an attempt: when every row is green, it
applies the emitted narrow status patch and records the reproducible receipt digest, one phase per accept. A
red candidate is reworked under the
[failure-driven iteration slice](../documents/engineering/testing_failure_iteration.md#15-failure-driven-iteration)
before the next full run. `preview` runs the same gate and mints nothing; it is optional and never a required
step ([DL-0047](../documents/decision_log.md#dl-0047--the-plan-rulebooks-adopt-failure-driven-iteration)).

A large file is not automatically a large phase, and many files are not automatically several phases. The
unit is the falsifiable seam and its final register.

---

## R. Where the cross-cutting invariants live

| Invariant | Single source of truth |
|---|---|
| Executable cross-cutting policy values and their decision-to-owner map | `Amoebius.Validation.PolicyContract`; the documentation gate checks correspondence with the linked prose sections |
| Current phase and sprint status | [`README.md`](README.md) and the matching phase status blocks |
| Prose definition of status vocabulary, numerical order, pre-hardware barrier, and substrate honesty | This document |
| Fixed gate schema, qualification, source/artifact closure, and pass criterion | [`development_plan_gate_integrity.md`](development_plan_gate_integrity.md) |
| Phase-document shape | [`development_plan_standards.md`](development_plan_standards.md) |
| Active implementation divergence | Typed inventory, owner, observation, and closure bindings in `Amoebius.Validation.Legacy`; [`legacy_tracking_for_deletion.md`](legacy_tracking_for_deletion.md) is the documentation-checked reader explanation only |
| Complete repository tree and file classification | [`repository_layout_doctrine.md`](../documents/engineering/repository_layout_doctrine.md) |
| Test registers and runtime test topology | [`testing_doctrine.md`](../documents/engineering/testing_doctrine.md) |
| Spoof-resistance threat model | [`testing_spoof_resistance.md`](../documents/engineering/testing_spoof_resistance.md) |
| Failure-driven iteration: diagnostic reruns of failed and unreached units, `ready-for-gate`, and gate-instructed full runs | [`testing_failure_iteration.md`](../documents/engineering/testing_failure_iteration.md#15-failure-driven-iteration) ([DL-0047](../documents/decision_log.md#dl-0047--the-plan-rulebooks-adopt-failure-driven-iteration)) |
| The gate runner, its specification vocabulary, refusals, and commands | [`gate_runner_doctrine.md`](../documents/engineering/gate_runner_doctrine.md) |
| One transition per `accept`, written only by the verifier and reproducible by `replay` | [DL-0013](../documents/decision_log.md#dl-0013--validation-authority-is-mechanical-and-receipts-are-reproducible) and [`AGENTS.md`](../AGENTS.md#validation-outcome-and-ordering) |
| Reproducibility: no signature, no `sudo`, no issuer key; a receipt that does not re-derive is void | [DL-0013](../documents/decision_log.md#dl-0013--validation-authority-is-mechanical-and-receipts-are-reproducible) and [`AGENTS.md`](../AGENTS.md#reproducibility) |
| Kernel budget and hygiene: at most 14,000 lines, ratcheting, no conditional compilation, no per-phase runner | [`AGENTS.md`](../AGENTS.md#kernel-budget) and [gate integrity §S](development_plan_gate_integrity.md#s-universal-source-and-artifact-hygiene-gate) |
| Subjects are shipped code inside the product executable's closure | [`gate_runner_doctrine.md` §2](../documents/engineering/gate_runner_doctrine.md#2-the-gate-specification-vocabulary) |
| Runner-held verdicts and independent oracle executables | [`gate_runner_doctrine.md` §4](../documents/engineering/gate_runner_doctrine.md#4-runner-held-verdicts-and-the-oracle-protocol) |
| Generated mutants only; no authored seam | [gate integrity §M.3](development_plan_gate_integrity.md#m3-mutants-must-prove-that-they-changed-the-subject) |
| The spine runs through the shipped binary; hardware consumes the barrier | [`gate_runner_doctrine.md` §7](../documents/engineering/gate_runner_doctrine.md#7-the-example-corpus-and-the-hardware-rule) |
| The example corpus and its coverage rule | [`testing_doctrine.md` §9](../documents/engineering/testing_doctrine.md#9-derivation-generated-enumeration-authored-expectation) |
| Closure-based predecessor chaining and verifier binding | [`gate_runner_doctrine.md` §5](../documents/engineering/gate_runner_doctrine.md#5-preflight-refusals-and-predecessor-chaining) |
| The doctrine freeze and the decision log | [`documentation_standards.md` §17](../documents/documentation_standards.md#17-the-doctrine-freeze) and [`decision_log.md`](../documents/decision_log.md) |
| Typed reset cause and the audit map of a re-sequence | This document §N and [`legacy_tracking_for_deletion.md`](legacy_tracking_for_deletion.md#7-the-audit-map) |

---


The version-admission and hardware-free boundary amendment is recorded in
[DL-0026](../documents/decision_log.md#dl-0026--plan-gates-use-native-version-admission-without-hardware-prerequisites).

## Related Documents

- [Development-plan standards](development_plan_standards.md)
- [Gate integrity and repository closure](development_plan_gate_integrity.md)
- [Development-plan tracker](README.md)
- [Substrate map](substrates.md)
- [Active legacy register](legacy_tracking_for_deletion.md)
- [Gate-runner doctrine](../documents/engineering/gate_runner_doctrine.md)
- [Decision log](../documents/decision_log.md)
