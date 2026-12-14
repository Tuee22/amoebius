# Validation execution doctrine

> **Purpose**: Define native validation, its bootstrap assumptions, and the execution boundary separating
> candidate code from tools, expectations, observations, and evidence.
> **Read this if**: a validation process needs an admissible toolchain, isolated inputs, or bounded effects.

This document owns execution placement, tool acquisition, privilege separation, and run-state containment.
The complete language pipeline belongs to
[`gate_runner_doctrine.md`](./gate_runner_doctrine.md); observation adequacy belongs to
[`testing_spoof_resistance.md`](./testing_spoof_resistance.md).

<details>
<summary>Link-graph metadata</summary>

**Status**: Authoritative source
**Supersedes**: the image-first validation-frame rule previously carried by this file
**Referenced by**: DEVELOPMENT_PLAN/README.md, DEVELOPMENT_PLAN/phase_00_documentation_suite.md, DEVELOPMENT_PLAN/phase_01_toolchain_spike.md, DEVELOPMENT_PLAN/phase_10_host_assert_cli.md, README.md, documents/engineering/README.md, documents/engineering/formal_model_doctrine.md, documents/engineering/gate_runner_doctrine.md, documents/engineering/image_build_doctrine.md, documents/engineering/testing_doctrine.md, documents/engineering/testing_spoof_resistance.md, documents/glossary.md
**Generated sections**: none

</details>

## Contents

- [1. Native Haskell is the validation environment](#1-native-haskell-is-the-validation-environment)
- [2. The bootstrap boundary](#2-the-bootstrap-boundary)
- [3. Why native validation is `Substrate: none`](#3-why-native-validation-is-substrate-none)
- [4. Generated output and cleanroom execution](#4-generated-output-and-cleanroom-execution)
- [5. Container execution is later parity evidence](#5-container-execution-is-later-parity-evidence)
- [Related Documents](#related-documents)

  - [2.1 GenesisTrust is an irreducible root](#21-genesistrust-is-an-irreducible-root)
  - [2.2 The bounded `pb` handoff](#22-the-bounded-pb-handoff)
  - [2.3 The handoff supervisor is resource-bounded](#23-the-handoff-supervisor-is-resource-bounded)
  - [2.4 The reproducibility rule](#24-the-reproducibility-rule)

---

## 1. Native Haskell is the validation environment

All product, DSL, generator, validation, test, oracle, fake, and mutation logic is tracked as Haskell source.
The Haskell binary validates the language directly, before a container engine, base image, registry, cluster,
accelerator, or cloud account exists.

This ordering is mandatory:

```text
Version-compatible native GHCup/GHC (compiler correctness assumed)
  -> governance seed and retained toolchain probes
  -> complete hardware-free DSL validation through DSL_BARRIER
  -> bounded bootstrap handoff and fake host-ensure gates
  -> FIRST_HARDWARE and later native substrate observations
```

Before the DSL barrier, OS, architecture, device, capacity, and provider observations are supplied values
or fake boundaries. Rendered ARM/AMD64/CUDA/Apple examples require no corresponding physical host, GPU,
container/VM, cluster, or privileged account. Toolchain admission checks versions, with no byte pins
([DL-0025](../decision_log.md#dl-0025--native-version-checks-replace-toolchain-pins-before-the-dsl-barrier)).

A phase may not require a container merely because a compiler or interpreter used to be packaged in one.
Haskell generates external-language artifacts lazily beneath `.build/**`. Their actual compiler or interpreter
remains necessary when the claim includes valid or executable generated code. The Haskell source rule does
not permit replacing that consumer with a token scan.

Numerical order governs phase-gate execution, predecessor evidence, and status. It does not forbid preparing a
later `Substrate: none` implementation after that sprint's exact typed contract and independent oracle exist.
Such preparation is only a component observation: it cannot mint phase evidence, invoke an unavailable
predecessor, use `pb` before its handoff gate, or touch a live, host, image, container, cluster, accelerator, or
provider boundary.

---

## 2. The bootstrap boundary

### 2.1 `GenesisTrust` is an irreducible root

`GenesisTrust` declares the assumption that version-compatible native GHCup and GHC execute correctly.
Admission checks version reports and must refuse a missing tool, failed version command, malformed report,
or out-of-range version. Cabal is available to build the source, and its version may be recorded. No compiler
or installer byte pin, signature, archive set, prepared bootstrap file, fixed OS, fixed CPU architecture,
device, or privileged host is required. Native installed executable paths are explicit read-only inputs
and may be outside the checkout.

Phase 0 binds these version observations and the source-bound verifier. Phase 1 qualifies version checking
and retained decoder, simulator, codegen, dependency, and provenance probes. Neither proves compiler semantics,
publisher identity, or whole-host trust. Source/dependency-source integrity and receipt digests remain
separate custody checks. Previous pin-based receipts remain immutable historical observations
([DL-0025](../decision_log.md#dl-0025--native-version-checks-replace-toolchain-pins-before-the-dsl-barrier)).
Phase 2 owns compiler-backed source closure and the DSL barrier owns the complete hardware-free DSL claim.

### 2.2 The bounded `pb` handoff

`pb/**` is the sole tracked non-Haskell source exception. It may:

1. make the minimum platform distinction needed to select the toolchain-establishment adapter;
2. establish the version-compatible native Haskell toolchain into `.build/**`;
3. build the single source-bound Haskell binary; and
4. replace itself with that binary while forwarding every user argument unchanged.

It may not discover tests, define expectations, interpret evidence, decide a gate verdict, generate product
or host-floor policy, implement help/version or another public command, perform phase work, or set Done status.
`pb validate phase NN`, `pb --help`, `pb --version`, unknown verbs, and every other argv are opaque to Python;
after establish/build, the exact argv reaches Haskell by exec. A Python exit-code wrapper around another gate
is prohibited.

Previous source-admission receipts cover their recorded bootstrap program. The version-policy amendment
changes that program and requires fresh source qualification through
[Phase 2](../../DEVELOPMENT_PLAN/phase_02_repository_layout_conformance.md)
([DL-0025](../decision_log.md#dl-0025--native-version-checks-replace-toolchain-pins-before-the-dsl-barrier)).
The source-admission hash still bounds the one non-Haskell behavioural exception. It is not a toolchain
pin and does not establish that an effect or exec occurred.

Every phase through the DSL barrier (Phase 9) invokes the
verifier directly; the Phase-10 candidate has the runner's `ProcessObserver` launch `pb` as the observed
child ([`gate_runner_doctrine.md` §3](./gate_runner_doctrine.md#3-the-runner)) and records the adapter plus
ensure/build/executable-identity/unchanged-argv/exec runtime handoff. The future public spelling cannot
supervise itself. A keyword scan or command listing cannot establish semantic scope. Any new `pb/**`
behaviour outside the four admitted operations changes the pin and is a source-closure failure even if its
extension remains `.py`.

### 2.3 The handoff supervisor is resource-bounded

Phase 10 applies the general [fresh-observation resource rule](./testing_spoof_resistance.md#125-fresh-external-observation)
to the Haskell process that supervises `pb`. The challenge is exactly 32 unpredictable bytes obtained by a
fixed-count cryptographic entropy operation. The supervisor refuses any other length before publishing the
run-owned challenge and never performs a strict whole-stream read from `/dev/urandom` or another
non-terminating source.

The complete handoff must run beneath an outer Haskell-owned containment envelope. Its typed budget binds
memory, swap, monotonic deadline, process-tree identity, termination classification, and marker-scoped cleanup.
The exact limits belong to the [Phase-10 contract](../../DEVELOPMENT_PLAN/phase_10_host_assert_cli.md), rather
than a second numerical table in doctrine.

Missing enforcement, memory exhaustion, deadline, signal, orphan, or unexplained termination produces the
assigned red observation. A clean run exceeding its bound does not automatically widen it from host resources.
Changing the bound changes the contract and invalidates affected evidence.

The independent Phase-10 oracle owns exact positive and negative expectations. It requires the 32-byte
challenge, acknowledgement, bounded peak-memory observation, and completion within the declared deadline. It
also rejects the former strict-read-then-truncate expression, wrong-length entropy, an endless entropy source,
omitted containment, and retained processes or files after forced termination. The limits are independently
restated Haskell values bound into candidate evidence; host defaults cannot choose or widen them.

The [legacy register](../../DEVELOPMENT_PLAN/legacy_tracking_for_deletion.md#3-validation-integrity-violations)
records the historical resource failure under `LTD-VAL-007`. This rule states required behaviour and does not
attribute a passing handoff or completed repair.

### 2.4 The reproducibility rule

A receipt carries no signature and needs no privileged identity. Its authority is that a complete gate ran
and any later run of the verifier can re-derive its reproducible digest. The accepted receipt and bounded
observations are durably archived under `validation-records/**`; the verifier exact-reads that bundle for
predecessor custody. `amoebius-validate replay` re-runs every Done phase whose bundle is absent, invalid, or
belongs to another verifier or governance digest. A receipt that does not reproduce is void. Losing ignored
`.build/**` scratch does not destroy the tracked record; a phase digest without a valid bundle requires a fresh
gate run ([DL-0015](../decision_log.md#dl-0015--accepted-validation-records-are-tracked-historical-evidence),
[DL-0016](../decision_log.md#dl-0016--acceptance-and-replay-publish-the-archive-with-the-status-projection)). The rule is stated for agents in
[`AGENTS.md`](../../AGENTS.md#reproducibility) and enforced by the runner's preflight, owed by
[Phase 0](../../DEVELOPMENT_PLAN/phase_00_documentation_suite.md).

---

## 3. Why native validation is `Substrate: none`

`Substrate: none` means that the claim does not depend on a hardware-specific or live-infrastructure fact.
For Phase 0, compatible native GHCup and GHC versions and selected paths are recorded; compiler semantics
and publisher identity remain assumed. No particular compiler bytes or host platform are required.

Pure and fake-boundary gates therefore remain Register 1 or 2 and `Substrate: none`. They record the compiler
and source snapshot used for provenance, but no toolchain version or host identity strengthens the semantic
claim. Hardware-specific phases begin only after the complete no-hardware DSL barrier receives a passing gate
result.

---

## 4. Generated output and cleanroom execution

**The problem.** A fresh output directory can still consume a stale executable, ambient package store, or
candidate-written success transcript. Shared write authority also lets the candidate change a supposedly
independent expectation after its identity was recorded.

**Why the obvious alternative fails.** An absolute path and version string identify neither executable bytes
nor their provenance. A digest recorded after candidate execution can authenticate substituted bytes. A
read-only copy without an enforced privilege boundary can still be replaced by its effective owner.

**The rule.** The supervising runner acquires and binds the source snapshot, requirement and expectation
baseline, qualification corpus, tools, dependencies, and predecessor receipt before candidate execution.
Candidate code receives only declared read capabilities and run-owned write capabilities. It cannot replace
those authorities, their parent directories, their process identities, or the runner's observations.

GHCup and GHC admission requires only compatible version reports, never executable-byte or loader pins.
Selected paths and observations are recorded and candidate code must not replace the declared tools or
expectations. Source, dependency-source, receipt, and observation digests do not become toolchain admission
pins. Compiler correctness and the honesty of the version reports remain declared trust assumptions.

Before `DSL_BARRIER`, boundary authority is judged through supplied capability values, independently authored
expectations, changed-subject mutants, and fake interpreters. No Linux namespace, VM, container, privileged
account, GPU, physical topology, or particular host/architecture is necessary to settle that claim. Adversarial
host/loader enforcement and physical readback are later hardware claims, not recursive DSL prerequisites.

For later live and hardware claims, privilege separation must be enforced by the execution environment,
with its mechanism recorded and qualified. Directory permissions under the same unrestricted principal do not establish an adversarial
boundary. If the required protection cannot be enforced, the gate refuses that claim rather than silently
assuming protection from candidate tampering.

The canonical source checkout and separately acquired oracle baseline remain readable inputs. Native installed toolchain paths are declared read-only exceptions. Generated
materializations, protected runner state, dependency caches, and candidate evidence stay beneath
physical repository-owned `.build/**` roots. The accepted historical bundle goes to the exact tracked
`validation-records/**` grammar after qualification; it cannot supply an oracle or candidate input. Separate
ownership or process capabilities do not authorize state outside the checkout
([DL-0015](../decision_log.md#dl-0015--accepted-validation-records-are-tracked-historical-evidence)).
The [repository-layout doctrine](./repository_layout_doctrine.md) owns those roots and their lifecycles.

Each candidate begins with an absent run namespace under `.build/runs/**`. Retained inputs are explicit and
read-only: version-checked native toolchain and integrity-checked package inputs, protected expectations, source snapshot, and the exact
required predecessor bundle from `validation-records/**`. Their presence is part of the acquisition contract; unlisted ignored artifacts
or ambient caches are unavailable. Version reports do not prove compiler correctness or publisher identity. Production `.data/**` is inaccessible and must never be deleted for validation.

Each concurrent unit of the [bounded cold-unit matrix](./gate_runner_doctrine.md#3-the-runner) begins with its
own absent namespace beneath the gate's run leaf `.build/runs/<phase>/<run-id>/**`. The matrix's resource
admission reads processor count, available memory, and free disk only to schedule units; it is the one host read
excepted from the supplied observations of [§1](#1-native-haskell-is-the-validation-environment) and supplies no
verdict, digest input, or substrate claim
([DL-0045](../decision_log.md#dl-0045--phase-0-reopens-for-iteration-custody-and-phase-1-owns-the-bounded-cold-matrix)).
That admission is soft scheduling, not containment: enforced process-tree ceilings remain owed by
[Phase 10](../../DEVELOPMENT_PLAN/phase_10_host_assert_cli.md) and its
[resource-bounded supervisor](#23-the-handoff-supervisor-is-resource-bounded), recorded under `LTD-VAL-007`.
Warm diagnostic trees beneath the [diagnostic root](./repository_layout_doctrine.md#1-classification-rule)
`.build/diagnostics/<phase>/**` are never candidate inputs, and no gate reads them
([DL-0049](../decision_log.md#dl-0049--unit-trees-and-the-diagnostic-root-join-the-canonical-layout)).

Phase 0 retains its bounded `GenesisTrust` exception and one uniquely owned qualification leaf. It records
only its declared input closure and verifies its own leaf cleanup. Universal cleanroom and adversarial
input-closure qualification remain assigned to the DSL barrier. All deliberate output goes beneath `.build/**`,
including:

- compiled objects and dependency stores;
- generated Dhall, PureScript, JavaScript, shell, Proto, Pulumi, Dockerfile, manifest, and serialized views;
- fixtures, negatives, mutation worktrees, inventories, and discovered surfaces;
- raw observations, ledgers, and candidate bundles; and
- `pb` interpreter caches or tool environments.

The runner records actual process exits, streams, read inputs, observed effects, and cleanup. Candidate reports
are data to validate, not authority to mint observations. Qualification must expose transcript replay,
executable replacement, expectation edits, fabricated process identities, and missing dependency observations.

Every candidate gate leaves tracked files unchanged. After a qualified success, the verifier emits the exact
status-only patch beneath the run root. `accept` applies it after checking its bound preimage and publishes
the immutable archive bundle against the resulting status postimage. `replay` runs its gates on unchanged source,
then exact-reads status before each Done-phase refresh it publishes after the fold, and publishes each new bundle
without advancing status. Both outputs form one reviewable worktree change that the human commits; each phase
transition remains one `accept`
([DL-0016](../decision_log.md#dl-0016--acceptance-and-replay-publish-the-archive-with-the-status-projection),
[DL-0048](../decision_log.md#dl-0048--replay-threads-its-passes-and-publishes-after-the-fold)).

**What it forecloses.** A current source digest cannot compensate for an untrusted tool or a candidate-owned
oracle. File containment cannot compensate for missing privilege separation. Even an enforced boundary still
assumes the supervising kernel, privilege authority, and selected cryptographic mechanisms behave correctly.
Those residual assumptions must be explicit in the root and each dependent claim.

---

## 5. Container execution is later parity evidence

After host and image phases pass their qualified gates, the same Haskell validation command may be replayed inside the
published runtime image. That replay can test toolchain packaging, architecture, library availability, and
host/image parity. It cannot:

- establish an earlier DSL phase;
- replace the native pre-hardware run;
- turn a model or fake-boundary result into live evidence;
- make another architecture validated; or
- hide a difference by selecting a stale fixed-name image.

The image phase records its own source and recipe identity and leaves semantic language claims attributed to
the earlier barrier. Browser or other specialized test images follow the same rule: they are later execution
substrates for the behaviour they uniquely expose, not general validation authorities.

Current phase status is reported only by the
[development-plan tracker](../../DEVELOPMENT_PLAN/README.md#phase-overview). This doctrine states the target
execution order and makes no current image, host, or phase-result claim.

---

## Related Documents

- [No-cluster conformance harness](./gate_runner_doctrine.md)
- [Testing doctrine](./testing_doctrine.md)
- [Testing spoof resistance](./testing_spoof_resistance.md)
- [Image-build doctrine](./image_build_doctrine.md)
- [Substrate doctrine](./substrate_doctrine.md)
- [Generated-artifacts doctrine](./generated_artifacts_doctrine.md)
- [Development-plan phase model](../../DEVELOPMENT_PLAN/development_plan_phase_model.md)
- [Development-plan gate integrity](../../DEVELOPMENT_PLAN/development_plan_gate_integrity.md)
