# Development Plan: gate integrity and repository closure
> **Purpose**: Define the non-spoofable phase-gate contract, the universal source and artifact postconditions,
> the typed divergence inventory plus its one reader-facing register, and the final-tree rule every phase inherits.
> **Read this if**: a phase gate is being written, checked, run, or proposed as evidence for a status change.

This slice is authoritative for gate integrity. The phase model and status transition live in
[`development_plan_phase_model.md`](development_plan_phase_model.md); the hub that preserves the rulebook's
section lettering lives in [`development_plan_standards.md`](development_plan_standards.md).

<details>
<summary>Link-graph metadata</summary>

**Status**: Authoritative source
**Supersedes**: N/A
**Referenced by**: DEVELOPMENT_PLAN/README.md, DEVELOPMENT_PLAN/development_plan_phase_model.md, DEVELOPMENT_PLAN/development_plan_standards.md, DEVELOPMENT_PLAN/legacy_tracking_for_deletion.md, DEVELOPMENT_PLAN/overview.md, DEVELOPMENT_PLAN/phase_00_documentation_suite.md, DEVELOPMENT_PLAN/phase_02_repository_layout_conformance.md, DEVELOPMENT_PLAN/phase_11_host_ensure_kernel.md, DEVELOPMENT_PLAN/phase_12_linux_engine_bringup.md, DEVELOPMENT_PLAN/phase_13_apple_engine_bringup.md, DEVELOPMENT_PLAN/phase_14_windows_engine_bringup.md, DEVELOPMENT_PLAN/phase_16_base_image_registry.md, DEVELOPMENT_PLAN/phase_17_complementary_arch_child.md, DEVELOPMENT_PLAN/phase_18_object_reconciler.md, DEVELOPMENT_PLAN/phase_19_capacity_scheduler.md, DEVELOPMENT_PLAN/phase_20_retained_storage.md, DEVELOPMENT_PLAN/phase_21_vault_pki.md, DEVELOPMENT_PLAN/phase_22_platform_backbone.md, DEVELOPMENT_PLAN/phase_23_platform_services_2.md, DEVELOPMENT_PLAN/phase_24_keycloak_ingress.md, DEVELOPMENT_PLAN/phase_25_live_dsl_deploy.md, DEVELOPMENT_PLAN/phase_26_app_tenancy.md, DEVELOPMENT_PLAN/phase_27_pulsar_client.md, DEVELOPMENT_PLAN/phase_28_user_tenant_isolation_live.md, DEVELOPMENT_PLAN/phase_29_content_store_workflow.md, DEVELOPMENT_PLAN/phase_30_ui_projection_runtime.md, DEVELOPMENT_PLAN/phase_31_release_lifecycle.md, DEVELOPMENT_PLAN/phase_32_ui_program_release.md, DEVELOPMENT_PLAN/phase_33_network_fabric_wireguard.md, DEVELOPMENT_PLAN/phase_34_multicluster_spawn_georepl.md, DEVELOPMENT_PLAN/phase_35_gateway_migration_drills.md, DEVELOPMENT_PLAN/phase_36_provider_deploy_checkpoint.md, DEVELOPMENT_PLAN/phase_37_provider_child_bringup.md, DEVELOPMENT_PLAN/phase_38_provider_ebs_credential.md, DEVELOPMENT_PLAN/phase_39_provider_dynamic_nodes.md, DEVELOPMENT_PLAN/phase_40_determinism_jitcache.md, DEVELOPMENT_PLAN/phase_41_ui_single_tenant_live.md, DEVELOPMENT_PLAN/phase_42_ui_multi_tenant_live.md, DEVELOPMENT_PLAN/phase_43_ui_rollout_reconnect.md, DEVELOPMENT_PLAN/phase_44_ui_ha_multizone.md, DEVELOPMENT_PLAN/phase_45_offline_replay_receipts.md, DEVELOPMENT_PLAN/phase_46_offline_blobs_isolation.md, DEVELOPMENT_PLAN/phase_47_offline_release_evolution.md, DEVELOPMENT_PLAN/phase_48_offline_multizone_continuity.md, DEVELOPMENT_PLAN/phase_49_apple_metal_host_daemon.md, DEVELOPMENT_PLAN/phase_50_test_topology_live.md, DEVELOPMENT_PLAN/phase_51_infernix_rederivation.md, DEVELOPMENT_PLAN/phase_52_infernix_ui_rederivation.md, DEVELOPMENT_PLAN/phase_53_jitml_rederivation.md, DEVELOPMENT_PLAN/phase_54_jitml_ui_rederivation.md, DEVELOPMENT_PLAN/phase_55_webapp_rederivation.md, DEVELOPMENT_PLAN/system_components.md, README.md, documents/README.md, documents/decision_log.md, documents/documentation_standards.md, documents/engineering/behavioural_verification_doctrine.md, documents/engineering/evidence_calculus_doctrine.md, documents/engineering/gate_runner_doctrine.md, documents/engineering/migration_doctrine.md, documents/engineering/substrate_doctrine.md, documents/engineering/testing_doctrine.md, documents/engineering/testing_spoof_resistance.md, documents/engineering/validation_frame_doctrine.md, documents/glossary.md, documents/reading_order.md
**Generated sections**: none

</details>

## Contents

- [M. Gate integrity (a gate cannot be passed by a stub)](#m-gate-integrity-a-gate-cannot-be-passed-by-a-stub)
- [S. Universal source and artifact hygiene gate](#s-universal-source-and-artifact-hygiene-gate)
- [T. Plan-to-implementation reconciliation](#t-plan-to-implementation-reconciliation)
- [U. The final repository layout](#u-the-final-repository-layout)
- [Related Documents](#related-documents)

<a id="m-gate-integrity-a-gate-cannot-be-passed-by-a-stub"></a>

## M. Gate integrity (a gate cannot be passed by a stub)

A phase gate is an attempt to falsify one bounded claim. A complete qualified pass is sufficient for the
phase's status-only transition. A smaller script exit code, isolated check, evidence bundle, hash, self-reported
ledger, or test count is not the complete phase gate.

Two test responsibilities remain deliberately distinct:

1. the **subject** implements the claimed behaviour; and
2. the **oracle and harness** attempt to falsify that behaviour without importing its decision logic.

The gate remains **NOT VALIDATED** until every required row passes in one qualified run under the accepted
verifier. That complete pass is recorded as ✅ Done by `accept`, which the agent runs; `preview` records
nothing ([DL-0009](../documents/decision_log.md#dl-0009--status-authority-is-one-human-act-per-transition),
([DL-0013](../documents/decision_log.md#dl-0013--validation-authority-is-mechanical-and-receipts-are-reproducible))).
The required `VerifiedGatePass` binds certification generation, accepted baseline, phase, source preimage,
acquired evidence, status patch, and projected source postimage. Its authenticated custody receipt binds the
execution context, predecessor, ordered observations, and scoped limitations. Package visibility and hashes
alone do not establish that these events occurred.

The status patch's closed diff may touch only the typed status frontier derived for the passing phase: its tracker
row and phase-status line, both status surfaces for every sprint it closes, and—except at the terminal
phase—the successor's tracker row, phase-status line, and first-sprint heading/status activation. Any other
source, contract, oracle, or documentation change requires a new gate run rather than borrowing the result for
the pre-edit snapshot.

Independent oracle expectations, changed-subject qualification, and raw observations keep the test meaningful.
They are test requirements. The validator emits the verified patch beneath `.build/**` and leaves the tracked
tree unchanged during the candidate gate. After qualification, only `accept` applies the status patch and
writes the receipt's reproducible digest beside Done status, together with an immutable tracked archive bundle
outside the source closure ([DL-0016](../documents/decision_log.md#dl-0016--acceptance-and-replay-publish-the-archive-with-the-status-projection)).
One phase advances per accept.

### M.0 Accepted baseline and certification generation

The generation-2 reset
([DL-0007](../documents/decision_log.md#dl-0007--certification-generation-2-replaces-the-validation-kernel))
withdraws all generation-1 certification. A generation identifier is the content address of the verifier;
a generation is entered by the first `accept` or `replay` under that verifier. The canonical accepted store
is the immutable `validation-records/generation-<verifier16>/receipts/phase-NN-<reproducible64>-<bundle64>/`
archive; `.build/certification/**` is disposable scratch or a cache. The verifier
records phase receipts binding candidate bytes, the verifier digest, the governance digest, the closure-based
predecessor binding, process observations, and the projected source postimage; each receipt's reproducible
digest is written beside the Done status it justifies, and `replay` re-derives it
([DL-0015](../documents/decision_log.md#dl-0015--accepted-validation-records-are-tracked-historical-evidence)). The
[tracker](README.md#generation-2-reset) records the reset; editing Markdown cannot mint that authority.

A red replay appends one immutable
`validation-records/generation-<verifier16>/voids/phase-NN-<targetBundle64>-<void64>.tsv` marker binding the
target bundle path, phase, former reproducible digest, current verifier and governance, failure observation
digest and reason, and issuance time. The filename's void digest is the SHA-256 of its canonical bytes. The
marker is historical evidence, never an oracle or source. It leaves Done status in place while preventing a
voided current receipt from satisfying the next phase
([DL-0019](../documents/decision_log.md#dl-0019--red-replay-leaves-an-immutable-revocation-record)).

The accepted baseline contains Haskell requirement identities, acceptance predicates, oracle provenance,
dependency and build closures, verifier identity, and qualification obligations. Candidate code and proposed
baseline changes are distinct inputs. The candidate cannot select a weaker accepted baseline or replace the
oracle, observer, verifier, discovery inventory, or expected rejection locus that judges it.

Generated accepted baselines, verifier executables, private authority material, and candidate receipts remain
beneath repository `.build/**` roots. Only the bounded accepted receipt and observation bundle is copied to
the tracked archive after the gate; its location does not confer trust or make it an oracle. An OS-enforced principal or equivalent
protected execution boundary must deny candidate writes and prevent candidate access to receipt-issuing authority.
The candidate must also lack permission to replace an ancestor directory, read private authority material,
or impersonate the observer through inherited handles or environment.

The threat model covers a faulty or dishonest candidate with repository-editing access. The operator and
the protected verifier's OS authority remain explicit trust assumptions. Two processes sharing candidate-writable
files, package-hidden constructors, matching JSON copies, and content-addressed filenames are insufficient custody.
The verifier must test and retain evidence of the actual permission boundary before relying on it.

The initial accepted seed is a finite, explicitly identified bootstrap assumption. It does not certify its
compiler, the whole language, or the later universal harness. Phase 0 retains the closed protocol in §M.4;
Phase 1 adds toolchain claims and Phase 2 adds compiler-backed source closure. No early gate depends on
the DSL barrier, `pb` validation transport, or a live substrate.

A baseline revision is qualified separately by the previously accepted verifier against retained obligations
and the independently authored revision oracle. Adding a phase or changing implementation cannot silently
remove, weaken, reassign, or forward-defer an accepted obligation. A changed claim needs an explicit scope
mapping, preserved consumer obligations, and qualification of the replacement before promotion.

Within accepted scope, agents implement and qualify without confirmation at sprint boundaries, and `accept` is
the single full run of each attempt at a phase; `preview` runs the same gate, mints nothing, and is never a
required step. After a red run, agents rerun only failed and unreached units under the
[failure-driven iteration slice](../documents/engineering/testing_failure_iteration.md#15-failure-driven-iteration)
before the next full run
([DL-0047](../documents/decision_log.md#dl-0047--the-plan-rulebooks-adopt-failure-driven-iteration)).
Recording, refresh, reopening, reset, and advance are the verifier's acts, agent-run: one `accept` per phase,
and every reset carries a typed cause. An unresolved semantic change to accepted scope must be settled as a baseline
revision; it cannot become a passing candidate by editing its own expectations. Independent authorship remains
an explicit assurance boundary, not a conclusion inferred from import names.

The generation-2 validator is the retained custody core plus the one generic runner of the
[gate-runner doctrine](../documents/engineering/gate_runner_doctrine.md). The generation-1 per-phase
runners, authored mutant seams, report-based barrier, and fake-solver decision procedure are retired under
`LTD-KRN-001`, `LTD-KRN-002`, and `LTD-KRN-003` in the
[legacy register](legacy_tracking_for_deletion.md#3-validation-integrity-violations), owned by Phase 0.

### M.1 The fixed gate contract

Every numbered phase contains a `## Gate integrity` section with exactly one table using the following keys.
Free prose cannot substitute for a missing row, `N/A` carries the required reason, and generated
evidence cannot populate authored contract fields.

| Key | Required content |
|---|---|
| `Claim` | One falsifiable capability statement and its explicit exclusions. |
| `Subject` | The production `.hs` module and entry point exercised; a wrapper, manifest, or gate runner alone is not a subject. |
| `Command` | Future public target: `pb validate phase NN`. Before the `BOOTSTRAP_HANDOFF` gate passes, the candidate command is the exact source-bound verifier invoked directly: the agent runs `amoebius-validate accept --phase NN`, which records the reproducible receipt and applies one phase's patch, as the single full run of each attempt; invoking `pb` is inadmissible evidence. `amoebius-validate preview phase NN` runs the same gate and mints nothing; it is optional, never a required step. After a red run, the agent reruns only failed and unreached units under the [failure-driven iteration slice](../documents/engineering/testing_failure_iteration.md#15-failure-driven-iteration) before the next full run ([DL-0047](../documents/decision_log.md#dl-0047--the-plan-rulebooks-adopt-failure-driven-iteration)). The runner spawns the shipped `amoebius` binary as a child for every product command. Phase 0 assumes that version-compatible native GHCup and GHC execute correctly. Phase 1 qualifies version admission and retained probes; no toolchain byte pins, signatures, prepared archive set, fixed OS/CPU architecture, or device are required. Neither phase proves compiler semantics. Phase 10 starts the verifier directly and has it invoke `pb` as the externally observed child subject; the public spelling cannot supervise its own handoff. Phase 11 onward may use `pb` only while binding the current Phase-10 gate pass. Python always treats argv as opaque; the Haskell binary owns host-floor policy, command dispatch, and every verdict. |
| `Oracle` | A separately authored `.hs` oracle module, its accepted baseline identity, independence boundary, and provenance. The candidate cannot substitute its own expectations. |
| `Positive controls` | A closed named corpus and the exact observations expected for each member. |
| `Paired negatives` | For every foreclosed dimension, a minimally different positive/negative pair and the exact rejection locus and reason. |
| `Mutants` | Runner-generated mutants from the fixed operator catalogue over the specification's stage modules — eight per module, at most forty per gate, kill ratio at least 0.6, stillborn excluded — each recorded with its operator, production locus, applied-change witness, and the following stage's refusal as the kill; unrelated positive controls remain green. The runner builds them as a bounded cold-unit matrix: each mutant is an independent cold build in its own tree with `--jobs=1` and `-j1`, no more units than the matrix width run at once, and every outcome is recorded in selection order regardless of completion order. The verifier derives the width by resource admission from processor count, available memory, and free disk under a compiled cap; admission supplies no verdict, digest input, substrate claim, or hardware discovery, and no argument, environment variable, gate-specification field, or agent sets the width ([DL-0045](../documents/decision_log.md#dl-0045--phase-0-reopens-for-iteration-custody-and-phase-1-owns-the-bounded-cold-matrix)). No authored mutant seam, build flag, or selector family is admissible. The sole finite-bootstrap exception is Phase 0's exact three `BootstrapPredicate` cases in §M.4, which stay outside the matrix and use acquired one-line replacements and a direct serial compiler harness. |
| `Discovery` | The authoritative expected surface, runtime-discovered surface, two-way equality rule, and explicit refusal of empty discovery. |
| `Challenge` | A post-start nonce/canary for effectful claims, or a stated reason that a pure claim uses an independent predicate instead. |
| `Observer` | The observer outside the subject, raw observation it reads, authenticity check, and fail-closed rule. |
| `Authority/bypass` | Paired least-privilege success/foreign-scope denial and alternate-path probes, or tested non-applicability. |
| `Freshness` | How stale state, cached output, prior evidence, and replayed responses are made unable to pass. |
| `Qualification` | The generated-mutant matrix precedes the clean candidate in the same run and protects every acceptance mechanism when first used. Phase 0 retains its finite protocol in §M.4. The DSL barrier additionally re-runs the union corpus of Phases 3 through 8; earlier mechanisms cannot postpone their own qualification to that barrier. |
| `Cleanroom` | Candidate products start absent and outputs are derived lazily. Accepted verifier state, version-checked native toolchain and integrity-checked dependency inputs, and applicable predecessor evidence are explicit read-only inputs. Version checks do not prove publisher identity ([DL-0018](../documents/decision_log.md#dl-0018--plan-claims-follow-the-keyless-gates-observed-scope)). Undeclared caches or copied candidate products refuse. A matrix gate may leave declared diagnostic residue beneath `.build/diagnostics/**`, which no gate reads and no candidate admits as an input; the seed gate leaves none ([DL-0047](../documents/decision_log.md#dl-0047--the-plan-rulebooks-adopt-failure-driven-iteration)). Phase 0 retains its finite GenesisTrust and cleanup boundary. |
| `Legacy closure` | The hygiene row plus the two-way typed inventory join: reader-facing references to the typed Haskell IDs due in this phase, with the compiled owner map and the owning analyzer's independent oracle supplying the zero-finding decision. Phase 0 closes the validator rows `LTD-VAL-001` through `LTD-VAL-004`, `LTD-VAL-006`, and `LTD-KRN-001` through `LTD-KRN-003`, and proves the due-count for every other identifier is zero; its scoped `SourcePb` zero does not retire Phase-2-owned `LTD-SRC-008`. An unavailable analyzer for a due or retired ID refuses; before its owner an active unavailable analyzer is an explicit forward deferral and cannot claim closure. Cell text supplies no executable value. |
| `Predecessor` | The immediately preceding phase's authenticated pass from the admitted certification generation, with current compatibility established under §M.6. Phase 0 instead binds the irreducible `GenesisTrust`/`BootstrapRoot`, represented structurally as `genesis`. |
| `Residue` | Typed evidence distinguishes missing required observations, forbidden resource residue, and explicit limitations outside the accepted claim. Missing required evidence or forbidden residue refuses. Declared diagnostic residue beneath `.build/diagnostics/**` is not forbidden: no gate reads it, no candidate admits it, and the seed gate leaves none ([DL-0047](../documents/decision_log.md#dl-0047--the-plan-rulebooks-adopt-failure-driven-iteration)). Assumptions and excluded later-owned capabilities remain visible as `UNVERIFIED`; an empty list is never a universal pass requirement. |
| `Pass criterion` | Always `qualified-gate-pass`: every required row succeeds in one qualified run for the exact current source. That result is sufficient for the status-only transition. |

The `**Gate:**` summary line contains only the future public command and a link to this table. A
phase-specific command may be an argument selected by the Haskell dispatcher, but Python, shell, a data file,
or a generated program may not decide or wrap the verdict. The public spelling is not admissible evidence for
Phase 0 through the DSL barrier (Phase 9): those candidates invoke the exact source-built verifier directly.
Phase 10 validates the `pb` transport itself under an external observer; only its current gate pass makes
that transport eligible for Phase 11 onward. Presence of the target spelling in a phase document is never a
claim that it exists, ran, or passed.

The structural documentation checker may parse governed inventory, metadata, headings, links, anchors,
backlinks, status syntax, phase dependencies, and this fixed table shape. It may not infer any row's semantic
adequacy or any cross-cutting product/source/provider decision from natural-language wording or token counts.
Those executable decisions live in tested Haskell declarations; prose correspondence is a documentation-gate
obligation. A policy-looking prose decoy must be behaviorally inert.

<a id="gate-integrity-delegation"></a>

### M.2 Oracle independence

An oracle is independent only when all of the following are true:

- its expectation is authored from the requirement, not captured or regenerated from subject output;
- it does not import, call, copy, or mechanically translate the subject's decision function;
- its fixtures, limits, expected projections, and expected semantic variants use separately authored Haskell
  types and literals rather than production record constructors, encoders, constants, or shared value lists;
- every accepted boundary asserts the complete expected projection, and every one-over input asserts one exact
  refusal reason and locus rather than accepting any failure;
- it is separately authored from the subject behaviour it checks;
- its provenance is recorded with the candidate; and
- changing it is a contract change that invalidates affected evidence.

Independent expectations are Haskell source. A second-language copy or repository-retained serialized
expectation in TSV, JSON, YAML, Dhall, or any other transport format is not stronger independence; it is
additional behavioural source that the Haskell-only rule forbids. Byte output is compared by a separately
authored Haskell semantic predicate or by bytes derived at run time from that predicate under `.build/**`.

An adapter below a missing capture, observer, or qualification boundary exposes no success-shaped decoded
value. Raw parsers, integrity-consistent records, constructors, selectors, and general eliminators are private;
the public diagnostic front door is an always-refusing `CheckResult` with exact non-empty permanent residue. An
`Either` right branch, optional finding list, arbitrary-result fold, or detachable getter is non-conforming even
when its type or function name contains `Diagnostic`.

### M.3 Mutants must prove that they changed the subject

Counting mutant declarations is not mutation testing. Before a mutant result is accepted, the harness records
the clean subject digest and applies a named operator to a named production locus in the mutant's own
isolated unit tree beneath the gate's run leaf, `.build/runs/<phase>/<run-id>/**`. It then records the
changed digest and a semantic or textual diff witness, builds that changed subject, and observes the
specified red result. A missing locus, no-op transform, unchanged binary, unexecuted mutant, skipped mutant,
or red result at another locus fails the gate. Each unit tree is its own absent namespace: its products start
absent, and no unit reads another unit's tree. An infrastructure stop or resource exhaustion inside a unit is
a context failure that supplies no kill
([DL-0045](../documents/decision_log.md#dl-0045--phase-0-reopens-for-iteration-custody-and-phase-1-owns-the-bounded-cold-matrix)).

Before counting a generated-mutant result, run an unmodified source control through the same matrix
materialization, build, suite, oracle, output-root placement, invocation, environment policy, and discovery
path used for the mutants. The control must produce the complete expected ledger with every row green.
Generated suite outputs must remain beneath the acquired copy's admitted state roots and must not enter
authored-path discovery. A red control or a context mismatch refuses qualification; a harness-only refusal
supplies no kill. Retain the control's raw observations with the matrix
([DL-0037](../documents/decision_log.md#dl-0037--an-unmodified-matrix-control-prevents-harness-only-kills)).

The operator catalogue is a Haskell value inside the runner, and mutants are generated, never authored:
constant flip, boundary shift, branch swap, field drop, and list truncation, applied with deterministic
sampling to copies of the specification's stage modules beneath `.build/runs/**` — eight per module, at most
forty per gate. The run must demonstrate at least these properties:

- every generated mutant is applied to a shipped production module inside the product executable's closure;
- each mutant changes the source and the rebuilt binary, recorded as a `SubjectChangeWitness`;
- a kill is the independent oracle's refusal of the changed bytes at the following stage, at a named locus;
- unrelated positive controls remain green in the same changed binary;
- stillborn mutants that fail to compile are excluded from the ratio, and the ratio of killed to viable
  mutants is at least 0.6; and
- restoring the clean source restores the clean result.

A deliberately broken alternate implementation that production can never select is not a mutant of the
subject. A build flag is never a mutant, and no `_MUTANT` symbol may exist under `src/`, `app/`, or `test/`.
An aggregate oracle red outside the assigned stage, a warning-as-error caused by dead changed-subject code, or
a failure at another boundary is not a kill. A label printed for any failure supplies no attribution. Catching
an arbitrary exception, accepting a syntax error, or matching a generic red substring cannot qualify a mutant.

**Which gates run the union corpus.** Mutation effort is bounded by what a gate claims and by what the table
frontier has made eligible. An ordinary gate mutates its own stage modules and judges them against its own
corpus. A milestone re-runs the union corpus of every phase at or before it through the shipped binary, so a
regression anywhere beneath its frontier is still caught. The DSL barrier re-runs the union corpus of Phases
3 through 8 and carries the `SpineFact`. A milestone is named as a phase capability and resolved through the
identity table, never as an ordinal literal, so a reorder cannot silently move it and a split must assign it
to a named successor rather than let it lapse. The milestones are:

- the role boundaries — `dsl_barrier`, `host_assert_cli`, `host_ensure_kernel`, and `linux_engine_bringup`;
- the band closures — `repository_layout_conformance` and `typed_spine`; and
- the live closures — `live_dsl_deploy`, `determinism_jitcache`, and `test_topology_live`.

**The floor.** Relevance bounds effort; it never excuses absence. Except for the explicit finite Phase-0 seed
in §M.4, every independent `Deliverables` bullet in a sprint requires at least one kill in the stage module
it names. Every permanent refusal and every compile-fail foreclosure claim requires a weaken-the-constraint
twin, whose changed subject makes the illegal twin compile, or the refusal lift, and only then. A declared
locus no suite can execute is not coverage; it is reported against the capability that owns closing it and is
never counted as a mutant. The exception is closed over three bootstrap predicates and cannot be widened by
calling later work a Phase-0 deliverable.

### M.4 Harness qualification precedes every candidate

Each acceptance mechanism is qualified before its first phase verdict. Later universal qualification composes
those established mechanisms; it cannot excuse an earlier gate that trusts unqualified mutation, receipt,
observer, or discovery logic. Qualification must exercise the actual accepted decision path, including its
failure handling and custody boundary.

Every candidate is preceded by the qualification contract owned at its capability frontier. Phase 0 has one
explicit finite-seed exception: `BootstrapQualification.Internal` compiles and runs, serially, the unchanged
`BootstrapPredicate` followed by exactly `digest-equality-bypass`, `snapshot-freshness-bypass`, and
`bootstrap-path-bypass`. The independent `BootstrapMutationDriver` must accept only clean. Every mutant must
change both source and binary identity. The ordered transcript binds the acquired snapshot, genesis compiler
path, exits, stdout/stderr, and teardown. Clean must return silent `ExitSuccess`. Every mutant must return
`ExitFailure 1`, empty stdout, and its canonical case label plus one newline on stderr. The generated leaf
must be absent. This v2 protocol is the complete Phase-0 changed-source matrix. The separate finite
seed-custody and generation corpus in [Phase 0](phase_00_documentation_suite.md#finite-phase-0-exit-contract)
also requires an independently observed integrated receipt. Neither corpus claims universal validator soundness.

At every later gate the qualification is the runner's generated-mutant matrix over the specification's stage
modules, run before the clean candidate in the same invocation and recorded as a kill table in the receipt. A
candidate whose matrix misses the kill ratio is rejected regardless of its own result. The sabotage corpus of
generation 1 — seventeen labelled cases judged by a report checker — is retired under `LTD-KRN-001`; the
runner has no report checker to sabotage, because it holds every verdict itself.

Phase 1 separately adds version-checked native toolchain selection and Phase 2 adds the compiler-backed source graph
([DL-0018](../documents/decision_log.md#dl-0018--plan-claims-follow-the-keyless-gates-observed-scope));
neither is pulled into Phase 0. Later-owned cases are typed forward deferrals and cannot block an earlier
candidate merely because the closed plan already names their owner.

Both qualification authorities are opaque. The Phase-0 authority binds one common acquired snapshot, subject,
independent driver, qualification harness, absolute genesis compiler path, clean receipt, three mutation
receipts, transcript, and zero-residue teardown. It also binds the seven-case seed-custody receipt, its
independent oracle, certification generation, accepted seed, and observed OS-boundary identities. The runner's
authority binds the specification digest, the clean run, every generated mutant's source and binary preimage
and postimage with its kill or survival, the binary-fact and spine-fact perturbations, the hygiene row, and
terminal teardown. A digest-shaped caller value, an unchanged source or binary, or a result copied from another
run cannot mint either authority.

Process evidence is inseparable from execution: one opaque bounded `ProcessObserver` receipt owns exact
executable file identity, argv, working directory, environment policy, stdout/stderr EOF and non-truncation,
termination mode, and the parsed result derived from those same bytes. A signal, timeout, spawn failure, or
resource/output limit is not an ordinary refusal. The runner issues a fresh candidate-run challenge after
acquisition — the nonce planted in the perturbed input — and hash-chains the ordered mutant, clean, and
teardown receipts to it; replaying an older protocol for identical source bytes must fail candidate binding.
That chain and the kill table order mutant units by selection, never by completion, so a concurrent matrix
cannot reorder evidence
([DL-0045](../documents/decision_log.md#dl-0045--phase-0-reopens-for-iteration-custody-and-phase-1-owns-the-bounded-cold-matrix)).

### M.5 Effectful and pure claims

An effectful claim uses a challenge issued after the subject starts and recovers it through an authenticated
observer outside the subject. Missing, incomplete, unauthenticated, challenge-mismatched, or self-reported
observations fail closed. Security claims pair an own-scope success with a foreign-scope denial and observe
zero forbidden effect; route claims probe the intended route and every direct bypass.

A pure claim cannot use a live nonce meaningfully. It instead uses a separately authored predicate, branch
coverage obligations, boundary generators, explicit positive/negative pairs, and changed-subject mutants.
Property sampling reports only the explored sample and its coverage; it never upgrades to universal proof.

An observation records the executable, argv, request, result, and effects actually observed at the boundary.
Expected argv cannot populate the observed-argv field. A planned-action ledger cannot establish absence of
unrecorded mutations. Source-token presence, fixed digest-shaped examples, aggregate counts, and success text
cannot replace production execution or independently acquired effects.

### M.6 Candidate evidence and gate pass

There is one runner. The dispatcher resolves the requested ordinal through the compiled phase-identity table
to exactly one `GateSpec`; an absent identity, absent specification, or duplicate capability refuses. A
second ordinal switch or caller-supplied specification is not an execution authority. A candidate runs that
one selected phase; it does not re-run gates before it as one expanding subject. Phase 0 binds `GenesisTrust`,
and every later candidate binds an authenticated predecessor receipt from the admitted certification
generation. The receipt preserves what passed for its recorded inputs. Reuse against current source
additionally requires the closure decision below; historical success alone cannot supply that decision.

Predecessor binding is closure-based: the digest of the predecessor's product closure — the modules its
specification names and their transitive dependencies in the product executable — plus the verifier digest
and the governance digest. An edit outside that closure keeps the predecessor receipt valid; an edit inside it
reopens the predecessor. The runner computes the closure from the package description and the candidate's
independently acquired build graph; candidate declarations cannot remove modules from it. Missing graph
edges, unknown impact, a changed verifier, or a changed governance baseline refuses reuse.

Unchanged closures may reuse authenticated evidence. Changed closures and affected consumers must run their
acceptance and qualification again, in table order. A verifier change is a new generation and voids every
receipt until `replay` re-derives it. An unrelated edit does not force full-prefix replay.

A Done phase has one additional legal execution mode: **receipt refresh**. It reruns the complete
qualified gate against the exact current source, changes no tracked status, emits an identity status projection,
and installs a new immutable archive bundle while refreshing the receipt line. Within one `replay`, every
refresh runs on unchanged source and is published only after the ordered fold below
([DL-0048](../documents/decision_log.md#dl-0048--replay-threads-its-passes-and-publishes-after-the-fold)).
Receipt refresh cannot make a phase Done, skip a failed row, or advance the frontier. The accepted impact
calculation may require refresh of an affected closure. A failed accepted claim or incompatible contract
follows the reopening procedure instead.

One `replay` runs its ordered gates on unchanged source and threads each green phase's exact-source pass into
its successor instead of re-deriving the whole predecessor chain for every replayed phase, so
`replay --through NN` runs one gate per replayed phase. Each threaded pass is a complete re-derivation at the
current verifier and governance digests. After the fold, `replay` publishes the green prefix in table order,
each receipt with its own status patch and postimage once archive stability is re-checked. When a phase is red or refused, the green prefix
before it is published first and voiding starts at that phase. A crash during the fold publishes nothing.
`accept` keeps its recursive predecessor re-derivation and every exact-read, publication, ancestry, and
compatibility check
([DL-0048](../documents/decision_log.md#dl-0048--replay-threads-its-passes-and-publishes-after-the-fold)).

Besides a phase's first `accept` and each later `accept` that follows `ready-for-gate`, a full run starts only
when the gate instructs it. A full run is gate-instructed in exactly three cases: a verifier refusal that names
a replay, the predecessor re-derivation inside `accept` or `replay`, and a decision entry that requires replay.
No other full run starts, including a repeated `accept` that only confirms a result. The
[failure-driven iteration slice](../documents/engineering/testing_failure_iteration.md#155-gate-instructed-full-runs)
owns this rule; the diagnostics it prescribes rerun only failed and unreached units between full runs and
never mint ([DL-0048](../documents/decision_log.md#dl-0048--replay-threads-its-passes-and-publishes-after-the-fold)).

For the current generation and phase, the archive reader selects only the unique latest `receiptIssuedAt`
bundle before applying void markers. Reader/preflight refuses a tie or a replay bundle whose issuance is not
newer than the current bundle; it cannot become the current pointer. A marker targeting that bundle cannot be bypassed by choosing an older bundle with the
same reproducible digest; only a later complete green replay publishing a distinct later-issued bundle or an
explicit verifier reset changes the state. Red replay writes only its append-only void marker after the
failed gate, never a status patch
([DL-0019](../documents/decision_log.md#dl-0019--red-replay-leaves-an-immutable-revocation-record)).

Repeated runs carry comparable historical evidence only when their certification generation, accepted
baseline, phase, scope, and compatibility closures agree. Acquisition authenticates custody and checks those
fields, then applies the latest-issued and void-marker rule above to select current evidence. A malformed,
detached, revoked, tied, or conflicting receipt refuses.
Two equal JSON files or a lexicographically preferred hash cannot establish equivalence or provenance.

The required dispatcher constructs one opaque acquired run whose owner recomputes the selected Subject from the
exact source/compiler/qualification/debt/contract products. Evidence cannot accept a caller-authored Subject or
opening digest. It seals the sixteen non-circular rows, evaluates Legacy from those exact premises, and derives
Pass criterion only afterward. The dispatcher then serializes those raw observations into a package-hidden, schema-checked
candidate bundle beneath `.build/runs/phase-NN/candidates/**`. Its content digest binds the serialized evidence;
it does not make the contents true. The writer publishes the bounded canonical bytes without replacement at the
exact phase/content address, exact-reads and synchronizes the same no-follow regular-file descriptor and parent,
exact-reads again, and records repository, directory, and file identity. These durability checks protect bytes;
the accepted verifier must separately authenticate the observed execution and its publication custody.
The required candidate records certification generation, accepted baseline, compatibility closures, opening
and closing source digests, contract/subject/oracle/
harness/observer/qualification identities, proposed-status-patch and postimage digests, typed predecessor,
executable path/digest and argv, toolchain/substrate/lane/architecture/run/cleanup context, the exact ordered
eighteen-row inventory, and explicit residue. Each row is exactly execution-derived `green`, `red`, or
`unverified`; a green row must retain at least one well-formed raw observation. An observation key occupies one
TSV field; its value may retain tab-framed raw columns, while an empty value, line terminator, or NUL is malformed.
JSON publication escapes admitted tabs without changing their bytes. Missing, duplicate, reordered, empty,
defaulted, skipped, or caller-constructed row evidence cannot pass verification.

Public evidence records remain caller-constructible diagnostic seams without tracked-state write authority.
The required `verifyPublishedGatePass` authenticates custody, generation, accepted baseline, compatibility,
qualification, and complete raw observations before accepting a publication. It also reacquires the canonical
non-symlink file and exact bytes. Neither a copied file nor a package-hidden constructor proves execution.

Only a runner execution whose reproducible digest is recorded may advance a phase. Source must remain
unchanged during execution, every required identity and context must be canonical, and all eighteen rows must
satisfy their accepted predicates.
The typed predecessor is `GenesisTrust` for Phase 0 or the compatible immediate-predecessor receipt otherwise.
The token binds the exact proposed patch and projected source postimage.

An immediate predecessor may be a bundle already committed in the current ancestry or the bundle produced
by an earlier verified `accept` in the same worktree. In the latter case the verifier exact-reads the bundle,
binds the predecessor's projected status postimage and accepted closure to current source, and fully re-derives
that predecessor gate at current verifier and governance digests. A matching closure digest alone is
insufficient. The human commit
preserves the series; it is not a gate between phases
([DL-0016](../documents/decision_log.md#dl-0016--acceptance-and-replay-publish-the-archive-with-the-status-projection)).

Residue is a typed classification, not a demand for an empty list. Required evidence gaps and forbidden
resource residue refuse. Explicit assumptions and excluded later-owned capabilities remain recorded as
`UNVERIFIED` without satisfying an acceptance obligation. Removing a limitation to obtain an empty list is
an acceptance defect. Phase 0 still requires zero owned resource leakage and retains its narrow trust assumptions.

An authored `ContractGap` and an observed `EvidenceAbsent` are different typed refusals. A gate-table slot is
`Bound specification` or `ContractGap`; it never embeds the current presence of a receipt, live host, or run
artifact. Candidate execution separately records whether each specified input was available. In particular,
`Predecessor` specifies `ImmediatePredecessorPass Phase N`; a missing or stale result is an earlier-run
finding, not a reason to leave the contract itself as generic `MISSING`. Reader-facing Markdown cannot convert
either refusal to a satisfied state.

The closed registry remains structural across all numbered phases, but semantic obligation is scoped to the
selected candidate: a gap owned at or before Phase N refuses Phase N, while an exactly owner-bound later gap is
typed deferred residue. Phase 0 therefore checks the all-phase shape and owner relation but binds only its finite
seed semantics. It cannot be made dependent on implementing every later phase contract.

The status patch is derived from the acquired source snapshot and typed status frontier, never from a
caller-supplied edit. Its exact target set is the closing phase's tracker/phase status and every sprint heading/
status pair, plus the successor's tracker/phase status and first sprint heading/status when a successor exists.
The projected postimage must satisfy the compiled post-pass phase-contract check before its digest can be bound
into candidate evidence. Authorization requires the hidden verified token to match phase, source preimage,
patch digest, and projected whole-source postimage digest exactly, and retains the complete verified pass
and receipt.

For receipt refresh the exact status target set is empty except for the refreshed receipt line, the phase
must already be Done in one canonical frontier, and the candidate's source preimage remains the source used
for its gate. The archive publication is a separate bounded post-gate output and is excluded from the
behavioral source closure. The same hidden verifier, complete
eighteen-row gate, opening/closing equality, qualification, cleanup, and durable-publication checks apply. A
nonempty refresh projection, a refresh of an Active/Blocked phase, or use of refresh evidence to advance status
is rejected.

The production dispatcher gives the sealed `AuthorizedStatusProjection` to
`writeAuthorizedStatusProjection`, which serializes the canonical patch, its preimage identity, exact target
set, and projected postimage beneath the run-scoped `.build/**` evidence root. The underlying unsealed writer is
reachable only through a direct-source test seam. The validator does not acquire tracked-write authority, lock
the repository, write a status journal, exchange tracked files, roll back a partial tracked edit, or recover one.
After emission it re-acquires the Git source snapshot and refuses if that capture is unavailable or differs
from the opening source identity. A successful candidate gate therefore satisfies tracked-tree immutability.
`accept` re-acquires the tracked preimage, prints the Claim, the
specification digest, the kill table, the spine outcome, and the corpus delta, and applies the exact emitted
patch and publishes the immutable seven-file accepted bundle under the exact
`validation-records/**` address. A stale preimage, symlink, unexpected target bytes, widened target set,
patch tamper, archive replacement, or postimage mismatch refuses that application and requires a fresh
candidate. `preview` performs everything up to the receipt and applies nothing. The verifier exact-reads the
archive before predecessor use; a tracked bundle is evidence to audit, never a semantic oracle. Cross-platform crash recovery belongs to the actor's ordinary
source-control workflow, not to Phase 0's validation subject
([DL-0016](../documents/decision_log.md#dl-0016--acceptance-and-replay-publish-the-archive-with-the-status-projection)).

The gate therefore compares the contract, qualification observations, clean observations, source diff,
unverified residue, predecessor result, and exact proposed status-only patch before the token can exist.
When every required row is green and every required refusal was observed, the verified result is sufficient to
authorize that patch for `accept`. These structural paths do not themselves prove that any current
phase qualified or passed. `accept` records one phase per run; no other path records a transition.

### M.7 Representative corpora and partitions

A claim whose domain is too large to enumerate may be gated over a named representative corpus rather than the
whole domain. The corpus is admissible only when it is a closed Haskell value authored from the requirement,
each member names the exact dimension it stands for, the selection rule is stated, and `Residue` names the
unexercised remainder as `UNVERIFIED`. A count of passing cases is not a representative corpus. Neither is a
sample drawn from subject output, nor one whose membership a production declaration decides.

A partition splits one domain across several owners. It is admissible only when every member is assigned to
exactly one owner, the assignment reconciles two-way against the domain with no duplicate and no unassigned
member, and each member is exercised once, at its assigned owner. Where one phase owns a fold's mechanics and
another owns the gate oracle for the same member, the partition names both roles and the member is gated at
the oracle owner. An unassigned member refuses the candidate; it is not silently inherited by the earlier
phase.

### M.8 Paired negatives assert an exact reason at an exact locus

A negative that merely fails is not evidence. For every foreclosed dimension the gate carries a minimally
different positive/negative pair. The paired positive differs in exactly that one dimension and must succeed.
The negative must be refused with the exact reason and at the exact locus a separately authored Haskell
expectation names. This is the operative form of the `Paired negatives` row in [§M.1](#m1-the-fixed-gate-contract)
and of the one-over rule in [§M.2](#m2-oracle-independence).

None of the following is a kill: a generic failure, a non-zero exit, any compile failure rather than the named
one, a refusal at another locus, an unpaired negative, an expectation captured from subject output, or a twin
that differs in more than the foreclosed dimension. Where an input carries several sufficient loci, each locus
owes its own pair rejected at that locus; the single truth-maker recorded for the entry is the
earliest-sufficient locus in pipeline order, which selects the record rather than excusing the other pairs.

---

<a id="s-universal-artifact-hygiene-gate"></a>

## S. Universal source and artifact hygiene gate

The final invariant is absolute, but numerical migration needs a fail-closed transition rule. Before the final
source migration closes, a phase candidate may contain only source-boundary findings joined in both directions
to an active ID in the closed Haskell legacy universe whose typed owner is a strictly later phase. The tested
Haskell inventory owns each identity, stable encoding, lifecycle state, owner, required-analyzer key, and total
dispatch. Dispatch to an absent, mismatched, or unfinished analyzer produces a typed unavailable state;
inventory setup cannot stand in for that analyzer's observations, closure predicate, or independently authored
domain negative. An unbound finding, a due or earlier-owned finding, a stale active binding with no finding, a
duplicated locus, or an unavailable analyzer for a due or retired ID refuses the candidate. Before its owner,
an active unavailable analyzer is recorded only as explicit later-owned debt and cannot report closure. Defining
the inventory early therefore creates no dependency on later implementation: the owning sprint implements and
qualifies its analyzer in numerical order.

The disposition universe retains both Active and Retired declarations. Retirement records an accepted owning
gate and never deletes executable memory. Sprint 0.2 retains a required reintroduction-case identity, not an executed
guard. An Active zero is admissible only in the owning phase's integrated candidate when opaque evidence binds
the same row and source snapshot to the exact canonical reintroduction-case set and qualifying transcript, after
the owner analyzer implements and passes its independently authored negative; it is candidate readiness, not a status or
lifecycle transition. After predecessor evidence is present and that owning gate passes, the next
phase's source records the `Retired` transition. An Active zero before its owner refuses as a stale/missing
finding, and an Active zero after its owner refuses as an unrecorded post-pass transition. The retired
constructor, owner, analyzer key, and qualified Haskell reintroduction negative remain compiled. The
reader-facing Markdown register contributes no identity, owner, lifecycle state, predicate, count, or join
operand to that decision. It is active-only, so the accepted retired explanation is removed and Git history is
the only prose archive. This is accounting, not a waiver: the owning phase must reach zero, and no later phase
may reintroduce the finding. The eight Phase-0-owned identities now record that transition under
[DL-0035](../documents/decision_log.md#dl-0035--retired-legacy-checks-inherit-an-exact-source-predecessor-pass).
The runner must issue an opaque predecessor handle only after every gate row passes. Custody must reproduce the
accepted predecessor at the current verifier, governance and closure before forwarding that handle. It binds
the immediate predecessor and exact captured source to the retained opaque qualifications; the next gate
inherits only canonical Retired snapshot bindings. A raw digest, red candidate, component collection, wrong
source or wrong predecessor cannot replace it. Every retained query and reintroduction guard remains
required, and the scoped bootstrap qualification cannot retire the whole-snapshot bootstrap binding.
During numerical replay, a declaration whose owner is later remains later-owned accounting; retirement
cannot supply early closure or move its implementation or effects ahead of that owner.

The transition exception has a hard stop. A DSL-barrier (Phase 9) candidate must report **zero
source-boundary debt**: every `LTD-SRC-*` query, including Phase-2-owned `LTD-SRC-008`, is zero. Phase 0
first requires a scoped `SourcePb` zero for its captured bootstrap source without retiring that binding. The
only remaining non-Haskell behavioral source is Python under `pb/**`, pinned by its SHA-256 and classified
into minimal platform discrimination, contained toolchain establishment, source-bound build, and opaque exec
handoff. Phase 10 validates the runtime behavior of that already-bounded handoff and owns no source-migration
binding. Phase 11 and every later candidate retain the same final source boundary. Consequently no host or
hardware phase can open while condemned source remains tracked.

Every phase inherits the following postconditions. They are part of the gate, not optional cleanup:

1. **Closed source language.** The target snapshot contains no tracked executable, behavioural, validation,
   test, fake, oracle, generator, migration, or runtime logic except `.hs`; during the ordered migration, every
   contrary finding must satisfy the strictly-later typed-binding transition rule above, which expires before
   the DSL-barrier candidate.
2. **One bootstrap exception.** Non-Haskell program source is permitted only under `pb/**`, and only to make
   the minimum platform distinction needed to select the establishment adapter, establish the version-compatible
   Haskell toolchain, build the source-bound
   Haskell binary, and exec it with every user argument unchanged. Haskell owns host-floor decisions, public
   commands, help, version, product policy, tests, gates, evidence, and validation verdicts.
3. **Phase-scoped source scan.** Phase 0 exhaustively captures every tracked path, kind, mode, and byte sequence,
   applies the closed path/extension/executable-bit/shebang classification, and statically checks `pb/**` with a
   deny-by-default Haskell-owned Python AST/import/call/control-flow/effect grammar that rejects unsupported syntax,
   unresolved calls, dynamic execution/import/reflection/hooks, and every potential effect not routed to the
   one declared `BootstrapAdapter` boundary. Phase 2 owns the compiler-backed import, resolved call/control-flow,
   potential-effect, content-role, provenance, dynamic-load, sink, and consumer graph for the Haskell source.
   Until Phase 2 closes it, that unproved semantic layer is an exact typed later-owned finding, not an implicit
   Phase-0 prerequisite. This is a static Phase-0 `pb` source-admission result, not evidence that
   the adapter or handoff ran. Phase 10 alone validates actual effects, binary identity, unchanged argv, and
   exec replacement under an external observer. Renaming another program as data or omitting an extension does
   not admit it; keyword absence or public-help enumeration is never proof of role.
4. **Lazy derivation.** Dockerfiles, bake files, Dhall, PureScript, JavaScript, shell, Proto, Pulumi programs,
   manifests, fixtures, goldens, negatives, mutant materializations, inventories, ledgers, and every other
   reproducible product are generated only when consumed and only beneath `.build/**`.
5. **Narrow authored non-code inputs.** Markdown, licenses, Cabal/project configuration, ignore rules, and
   narrowly justified packaging metadata may be tracked. None may encode executable product or validation
   decisions that belong in Haskell.
6. **No source-adjacent output.** Compilation, generation, resolution, caches, temporary files, interpreter
   bytecode, candidate evidence, and test discovery remain beneath `.build/**`. The sole accepted historical
   pass bundle is published under `validation-records/**` after a verified gate, never beside source.
   A verifier-issued reset event uses that same closed archive shape without a gate verdict or predecessor
   authority ([DL-0031](../documents/decision_log.md#dl-0031--unqualified-validation-claims-remain-obligations)). There is no
   cache exception beside authored source, including for `pb`
   ([DL-0015](../documents/decision_log.md#dl-0015--accepted-validation-records-are-tracked-historical-evidence)).
7. **Snapshot closure.** Candidate products and undeclared runtime state start absent. Accepted verifier
   state and integrity-checked dependency inputs are explicit read-only inputs beneath `.build/**`;
   version-checked native tool paths may be declared read-only inputs outside it. The accepted predecessor
   bundle is exact-read from `validation-records/**`. Input records bind native tool paths and versions,
   dependency-source contents, custody, permissions, and permitted use; they impose no executable-byte pin.
   Directory names or cache-entry counts cannot authenticate source or evidence.
   Publisher identity is unverified under
   [DL-0018](../documents/decision_log.md#dl-0018--plan-claims-follow-the-keyless-gates-observed-scope).
   Phase 0 records compatible native GHCup/GHC versions and selected paths and proves its unique qualification leaf absent afterward.
   It does not claim whole-`.build/**` absence or universal replay detection. Later candidates establish
   compatibility under §M.6. Undeclared caches, detached receipts, and reused candidate products refuse.
8. **No condemned fallback.** The cleanroom run starts with every legacy path owned by the phase absent and
   proves no fallback, migration input, compatibility copy, or pre-generated substitute was read.
9. **Tracked-tree immutability.** The gate does not change any tracked file and leaves no unignored output.
10. **Two ignore boundaries.** Generated output, dependency trees, caches, evidence, secrets, and runtime
    state are excluded from both the repository and container build contexts.
11. **State containment.** Production state lives only under `.data/**`; test state lives only under one
    marker-proven `.test_data/runs/<run-id>/**` root; teardown removes exactly the owned test root.
12. **External residue check.** Before/after observation reports every repository-owned path, mount, loop
    device, container, volume, cache, daemon, namespace, and external resource touched by the run. Unexpected
    residue fails. A matrix gate's declared diagnostic residue beneath `.build/diagnostics/**` is expected: no
    gate reads it, no candidate admits it, and the seed gate leaves none
    ([DL-0047](../documents/decision_log.md#dl-0047--the-plan-rulebooks-adopt-failure-driven-iteration)).
13. **Secret containment.** No cleartext secret enters source, output, arguments, environments, logs, build
    contexts, or candidate evidence. Test-secret exceptions, if any, are explicit inputs outside production
    and are destroyed with the run.
14. **Natural architecture.** Hardware runs record detected substrate, selected lane, and natural
    architecture; emulation and cross-built evidence cannot establish another lane.
15. **Complete discovery.** Expected and discovered test/capability/resource surfaces agree in both
    directions, are non-empty where the claim requires behaviour, and contain no implicit “tested” defaults.
16. **Active legacy closure.** Every divergence has one stable typed identity, one owner, one required-analyzer
    key, and one total fail-closed dispatch route in tested Haskell. The owning sprint supplies the domain
    observation/closure analyzer and independent reintroduction negative; until then, `AnalyzerUnavailable`
    cannot be represented as closure and refuses once the binding is due or retired. Before its owner it is
    explicit later-owned debt only. The owning phase reaches zero matching findings before it
    may be a validation candidate. Earlier phases account exactly for later-owned findings against those active
    bindings; findings may not be deferred out of, reassigned by, or survive their owning phase. After retirement
    is recorded, the Haskell ID and qualified owner-domain reintroduction negative remain even though the active explanation is removed.
    The single [`legacy_tracking_for_deletion.md`](legacy_tracking_for_deletion.md) file explains the inventory to
    readers. The legacy structural seam enforces that this exact canonical file exists once as a regular
    non-executable UTF-8 file, that its exact basename occurs nowhere else, and that the exact forbidden archive
    basename is absent. It does not classify arbitrary renamed prose as a semantic alias. The general
    documentation checker may separately enforce ordinary orientation metadata, headings, links, and anchors,
    and it also applies a basename-substring register-cardinality diagnostic and case-folded
    forbidden-archive-basename content diagnostic. Those documentation findings do not supply legacy semantics.
    Neither seam may interpret a row, table cell, ID
    spelling, owner phrase, predicate-shaped string, or row count as legacy semantics or use it to alter a
    closure verdict. The documentation gate owns correspondence between the Haskell bindings and that explanation.
17. **Predecessor closure.** Except Phase 0, the immediately preceding phase supplies an authenticated
    gate pass in the admitted certification generation. The accepted verifier establishes current dependency
    compatibility before reuse. Hardware gates require the no-hardware DSL barrier and all intervening
    numerical predecessors to pass.
18. **Complete gate pass.** Run bundles record the test. An isolated or partial check is insufficient, while
    the complete qualified phase-gate pass is sufficient for
    ✅ Done.
19. **Kernel budget.** The gate-specification library, the runner, and the retained custody core together
    are at most 14,000 lines and never above the last accepted count; the hygiene row records the count and
    the ratchet. The single exception is the one raise that
    [DL-0045](../documents/decision_log.md#dl-0045--phase-0-reopens-for-iteration-custody-and-phase-1-owns-the-bounded-cold-matrix)
    admits: from its receipt-bearing reset until the first later receipt, the cap is the absolute budget, and
    the count that receipt records becomes the ratchet again.
20. **Kernel hygiene.** The kernel contains no conditional-compilation line, no `*Run*` module, no
    phase-number literal, and one phase table; no other stanza exposes a validator module; every vocabulary
    type has exactly one definition under `src/`.
21. **No authored mutant.** No `_MUTANT` symbol exists under `src/`, `app/`, or `test/`; every mutant is
    runner-generated beneath `.build/runs/**`.
22. Observed implementation: The [Phase 2](phase_02_repository_layout_conformance.md) gate established that the admitted tracked non-`.hs`,
    non-`.md` set contains only its six named build, ignore, licence and packaging inputs and the bounded
    single-file bootstrap source exception under `pb/**`
    ([DL-0045](../documents/decision_log.md#dl-0045--phase-0-reopens-for-iteration-custody-and-phase-1-owns-the-bounded-cold-matrix)).
    Each gate must retain that boundary and check the authored bootstrap source's SHA-256; the
    source pin supplies no compiler admission or runtime handoff claim. Its historical acceptance and current
    reuse requirements are recorded by [DL-0043](../documents/decision_log.md#dl-0043--reconcile-phase-2-source-boundary-requirements-with-its-acceptance) [GateSpec:repository_layout_conformance].

<a id="s-commit-timing"></a>

The source-snapshot digest records what ran; version-control commit timing is not a gate input. The
predecessor's product closure determines which later edits invalidate current evidence reuse. The
generation-2 reset withdraws every generation-1 certification and admits no generation-1 receipt.
Implementation remains available, but this documentation change supplies no reusable gate pass.

---

## T. Plan-to-implementation reconciliation

Doctrine states target intent, the plan states sequence and acceptance, repository inspection states what is
present, and qualified evidence states what one run observed. None can silently substitute for another.

Every reconciliation follows these rules:

1. Record the date, exact source snapshot, worktree boundary, inspected roots, and whether each observation is
   tracked, untracked, ignored, generated, historical, or external.
2. Compare semantic contracts: capability, subject entry point, independent oracle, gate behaviour,
   source/artifact provenance, register, substrate, and cleanup. Similar filenames prove nothing.
3. Report implementation presence only as an observed footprint or known partial. Compilation, file presence,
   an old run, or a generated bundle is never validation.
4. Put every current mismatch in the closed Haskell legacy universe, with a typed stable ID, `Active` lifecycle
   state, owner phase, required-analyzer key, and total dispatch route whose unavailable state refuses. Then
   update the corresponding reader-facing explanation in
   [`legacy_tracking_for_deletion.md`](legacy_tracking_for_deletion.md), which also hosts the audit map of
   every plan re-sequence. The documentation gate, not a parser, owns the correspondence between those two
   surfaces. The owning sprint implements the exact observation/closure analyzer and independent domain
   reintroduction negative; registering the obligation does not execute later work or make the mismatch
   eligible to close.
5. Keep that reader-facing register active-only. Closed or superseded explanations are deleted after the
   corresponding owning gate passes; the retired constructor, owner, analyzer key, and qualified
   owner-domain reintroduction negative remain compiled, while Git history is the prose archive. No archive file, archive slice,
   “closed” appendix, or second deletion list is permitted. The legacy structural seam checks exact canonical
   file cardinality, UTF-8 readability, and archive absence; the general documentation checker may still
   enforce ordinary orientation metadata, headings, links, and anchors plus its basename-substring cardinality
   and forbidden-archive-basename content diagnostics. Neither interprets a row, cell, ID,
   owner, count, or predicate-shaped string into inventory, lifecycle, or a closure verdict.
6. Resolve policy ambiguity in doctrine before changing implementation. An audit does not choose product
   policy implicitly.
7. Update the doctrine owner, phase contract, tracker, component/substrate inventory, Haskell legacy binding,
   and reader-facing legacy explanation together when a decision changes their shared boundary. The consolidated
   phase documentation gate must check correspondence even though the Markdown explanation cannot change a
   legacy binding or closure verdict.
8. Re-run source closure from an empty generated tree. A local ignored file, pre-existing tool, cache, or
   compatibility copy cannot satisfy a prerequisite silently.
9. Audit revision history separately. Historical blobs may inform debugging, but they never become a second
   live work register.
10. Preserve numerical order. A later phase may not validate an earlier phase by proxy, and hardware evidence
    may not substitute for the pre-hardware DSL gate barrier.

---

## U. The final repository layout

[`repository_layout_doctrine.md`](../documents/engineering/repository_layout_doctrine.md) owns the complete
normative tree and the mechanical file classification. The development plan adds four consequences:

1. A phase may name only a final authored path already admitted by that tree. A needed new root is justified
   and added to doctrine before implementation, never treated as temporary.
2. Authored behavioural source is Haskell, with the sole bounded `pb/**` bootstrap exception in [§S](#s-universal-source-and-artifact-hygiene-gate).
   Reproducible non-Haskell material is a lazy product beneath `.build/**`, not repository source.
3. No product/runtime identity, authored product path, build component, or product diagnostic filename contains
   a phase ordinal. Phase contracts and validation evidence may name the phase they validate: the
   `DEVELOPMENT_PLAN/phase_NN_<slug>.md` contracts, source-bound validation-kernel/oracle identifiers, and
   generated `.build/**` evidence partitions are necessarily phase-keyed. They must not be consumed as
   product/runtime identities.
4. Every root is justified by what its contents are and who consumes them, not by the phase or build target
   that first needed it.
5. **Required root and role split** ([DL-0034](../documents/decision_log.md#dl-0034--phase-0-acceptance-qualifies-the-finite-seed-boundary)).

   Observed implementation: the accepted seed checks its validator root budget, exclusive oracle-area
   boundary and product-to-validator separation [GateSpec:documentation_suite].

   Observed implementation: The [Phase 2](phase_02_repository_layout_conformance.md) gate qualified complete source-graph enforcement
   [GateSpec:repository_layout_conformance];
   [DL-0043](../documents/decision_log.md#dl-0043--reconcile-phase-2-source-boundary-requirements-with-its-acceptance) records its historical acceptance and current reuse requirements.
   The validator must use `src/gate-spec`, `src/plan-decisions`, `src/doc-check` and the retained
   `src/validation-kernel`. Product roots must follow the repository-layout doctrine. Each oracle area, such as
   the DSL oracle's, must have one exclusive directory and a named entry module
   ([DL-0045](../documents/decision_log.md#dl-0045--phase-0-reopens-for-iteration-custody-and-phase-1-owns-the-bounded-cold-matrix)).
   The public executable roles must remain `amoebius` and `amoebius-validate`, without a product-to-validator
   dependency edge. The bounded `extension-source-admission` build transport specified by
   [DL-0030](../documents/decision_log.md#dl-0030--extension-admission-binds-source-scope-and-dependency-closure)
   must not become another product runtime.

These rules make repository closure a prerequisite to evidence. A gate cannot certify behaviour while
silently consuming a condemned source language, a pre-generated artifact, or a legacy fallback.

---


Toolchain version admission and the hardware-free boundary follow
[DL-0025](../documents/decision_log.md#dl-0025--native-version-checks-replace-toolchain-pins-before-the-dsl-barrier).


The version-admission and hardware-free boundary amendment is recorded in
[DL-0026](../documents/decision_log.md#dl-0026--plan-gates-use-native-version-admission-without-hardware-prerequisites).

## Related Documents

- [Development-plan standards](development_plan_standards.md) — the family hub and phase-document schema
- [Phase model](development_plan_phase_model.md) — status, sequence, and gate pass
- [Development-plan tracker](README.md) — the sole current phase-status source
- [Reader-facing legacy register](legacy_tracking_for_deletion.md) — current divergence explanation only;
  Haskell owns executable identity, lifecycle, ownership, dispatch, and required reintroduction-case identities;
  an owning analyzer supplies a qualified executable negative before any retirement
- [Migration doctrine](../documents/engineering/migration_doctrine.md) — distinguishes active prose retirement
  from permanent executable reintroduction memory
- [Repository layout doctrine](../documents/engineering/repository_layout_doctrine.md) — the complete tree and source classification
- [Testing spoof resistance](../documents/engineering/testing_spoof_resistance.md) — the trust and evidence threat model
