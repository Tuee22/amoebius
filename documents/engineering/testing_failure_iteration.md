# Testing failure iteration

> **Purpose**: Define how a red gate is reworked so that each fix reruns only what failed or was never
> reached, and the full cold gate runs only when every unit has passed individually.
> **Read this if**: a gate run is red, or a fix needs to be checked before the next full run.

This document owns the failure-driven iteration method. It does not own the runner's matrix mechanics or the
diagnostic command, which belong to the [gate-runner doctrine](./gate_runner_doctrine.md), or phase status,
which belongs to the development plan.

<details>
<summary>Link-graph metadata</summary>

**Status**: Authoritative source
**Supersedes**: N/A
**Referenced by**: AGENTS.md, DEVELOPMENT_PLAN/README.md, DEVELOPMENT_PLAN/development_plan_gate_integrity.md, DEVELOPMENT_PLAN/development_plan_phase_model.md, DEVELOPMENT_PLAN/development_plan_standards.md, DEVELOPMENT_PLAN/phase_00_documentation_suite.md, DEVELOPMENT_PLAN/phase_01_toolchain_spike.md, DEVELOPMENT_PLAN/phase_02_repository_layout_conformance.md, DEVELOPMENT_PLAN/phase_03_typed_spine.md, DEVELOPMENT_PLAN/phase_04_witness_manifests_capacity_storage.md, DEVELOPMENT_PLAN/phase_05_substrates_lanes_image_recipe.md, DEVELOPMENT_PLAN/phase_06_extension_admission_attested_scope.md, DEVELOPMENT_PLAN/phase_07_child_clusters_obligation_teardown.md, DEVELOPMENT_PLAN/phase_08_ui_program_language_binding.md, DEVELOPMENT_PLAN/phase_09_dsl_barrier.md, DEVELOPMENT_PLAN/phase_10_host_assert_cli.md, DEVELOPMENT_PLAN/phase_11_host_ensure_kernel.md, DEVELOPMENT_PLAN/phase_12_linux_engine_bringup.md, DEVELOPMENT_PLAN/phase_15_bootstrap_coordinator_kind.md, DEVELOPMENT_PLAN/system_components.md, README.md, documents/decision_log.md, documents/engineering/README.md, documents/engineering/gate_runner_doctrine.md, documents/engineering/repository_layout_doctrine.md, documents/engineering/testing_doctrine.md, documents/engineering/testing_spoof_resistance.md, documents/glossary.md, documents/reading_order.md
**Generated sections**: none

</details>

## Contents

- [15. Failure-driven iteration](#15-failure-driven-iteration)
- [Related Documents](#related-documents)

## 15. Failure-driven iteration

**The problem.** A full gate re-derives every predecessor and rebuilds every mutant cold. Re-running it after
each candidate fix spends hours on units that already passed, and a run that stops early hides every failure
behind the first one.

**Why the obvious alternative fails.** Treating a cheaper partial run as the gate would let an unexercised
row stand in for green. Re-running the full gate "to check" a fix repeats the predecessor chain and every
passing unit without adding evidence.

**The rule.** A gate decomposes into units. After a red run, the agent reruns only the failed units, then only
the units the run never reached, with incremental builds wherever a warm tree exists. The next full cold gate
runs only when every unit's latest individual outcome satisfies the gate's own aggregate, or when the verifier
instructs a full run. A diagnostic outcome is never evidence; the one qualified run decides
([DL-0046](../decision_log.md#dl-0046--failure-driven-iteration-precedes-one-full-cold-gate)).

**What it forecloses.** Whole-gate retry loops, a diagnostic green presented as a pass, and a full run started
before the failures it would rediscover are fixed.

### 15.1 Units and keys

A unit is the smallest part of a gate that can be observed and rerun on its own. Each unit carries a key that
survives unrelated edits:

| Unit | Key | Rerun path |
|---|---|---|
| Legacy qualification | the legacy identifier | the cold legacy-qualification diagnostic, cold by construction |
| Matrix control | `control` | `diagnose` |
| Mutant | subject module, operator, digest of the before and after text, and occurrence — never the selection index | `diagnose` |
| Clean suite run | `clean`; its red rows are recorded by name | `diagnose`; the suite run is the smallest rerunnable test for its rows |
| Binary fact and spine fact | `binary`, `spine` | `diagnose` |
| Seed predicate, documentation and custody units | the case name | the existing component diagnostics, because the seed gate has no diagnostic units |

Units depend on one another: the control precedes every mutant, and the binary fact precedes the spine fact,
which precedes the clean suite run in the same tree. A rerun of a unit reruns the units it depends on.

Whole-run rows — preflight and hygiene, the observation chain, discovery, closing source identity, cleanup,
archive size, and the predecessor binding — belong to no unit. Only a gate evaluates them. The operator
demonstration and every hardware-bearing or resource-provisioning unit are never diagnosed; a phase whose
resource-provision contract covers diagnostics must say so before such a unit can be rerun alone.

### 15.2 Cold gate units and warm diagnostic units

Every gate unit is cold: it builds from absent products in its own tree beneath the run leaf, and its tree is
removed once its outcome is recorded. A diagnostic unit is warm: it runs in a retained tree beneath
`.build/diagnostics/<phase>/**`, synced from the captured source, and rebuilds only what changed, with every
build still serial. A red gate hands the trees of its failed units to the diagnostic root, so the first rerun
of a failed unit is already incremental. Legacy qualifications and seed units are cold by construction.

No gate reads the diagnostic root, and no candidate admits it as an input. Placement is owned by the
[repository layout doctrine](./repository_layout_doctrine.md#1-classification-rule); the command, its
refusals and its output are owned by the
[gate-runner doctrine](./gate_runner_doctrine.md#6-commands-generations-and-receipts).

### 15.3 The loop

1. **Start from a gate result.** Run `accept`. A preflight refusal names its remedy, runs no unit, and is
   followed exactly; `PredecessorNotReproduced` names `replay`. A red run persists every unit outcome in the
   iteration ledger beneath the diagnostic root.
2. **Read the failed and unreached sets.** A unit has failed when its latest outcome is red or errored, when
   it is a mutant whose compiler refusal falls outside its locus, or when it is a surviving mutant in a stage
   that lacks a named kill or in a matrix below the kill ratio. A unit is unreached when the failed run never
   recorded it, or when a fix changed the selection so that the unit is newly selected.
3. **Fix, then rerun only the failed unit.** After each candidate fix, rerun just that unit until it is green.
   When several units failed, fix them all and then rerun each failed unit individually; one invocation may run
   them side by side, each in its own tree.
4. **Rerun only the unreached units.** A unit that turns red returns to step 3.
5. **Run one full cold gate.** When the diagnostic reports `ready-for-gate`, run `accept` with every mutant.
   A red result returns to step 2 with its own persisted outcomes.

`--units pending` reruns the failed and unreached units together. `--units all` reruns every unit only at the
user's request.

### 15.4 Readiness

`ready-for-gate` holds when the latest outcome of every selected unit satisfies the gate's own aggregate: no
unit is errored or unreached; the control is green; every mutant is killed, surviving, or stillborn at its
locus; the viable kill ratio meets the gate's threshold and every stage module has a named kill; and every
suite, fact, and legacy unit is green. A survivor inside the ratio is not a failure. Readiness licenses one
attempt; the verifier remains the judge of that run.

### 15.5 Gate-instructed full runs

A full run is gate-instructed in exactly three cases: a verifier refusal that names a replay, the predecessor
re-derivation inside `accept` or `replay`, and a decision entry that requires replay. `preview` runs the same
gate and mints nothing; it is never a required step and runs only at the user's request. No other full run
starts, including a repeated `accept` to confirm a result.

### 15.6 Staleness and cost

An individual green can go stale when a later fix changes code that the unit exercises; the full run
arbitrates. A gate-specification edit can reselect the mutant sample, which turns recorded mutant outcomes
unreached, so specification edits are batched. A fix to verifier or toolchain code changes the verifier and
the seed closure, which makes the verifier instruct a Phase-0 replay before the next `accept`, so such fixes
are batched before each full run. A diagnostic run re-derives no predecessor.

## Related Documents

- [Testing doctrine](./testing_doctrine.md) — the hub this slice belongs to, and the per-run ledger
- [Gate-runner doctrine](./gate_runner_doctrine.md) — the bounded matrix, the diagnostic command, and the
  commands that run full gates
- [Testing spoof resistance](./testing_spoof_resistance.md) — why a partial run is never a gate
- [Repository layout doctrine](./repository_layout_doctrine.md) — the run leaf and the diagnostic root
- [Agent instructions](../../AGENTS.md) — the conduct rule that applies this method
- [Decision log](../decision_log.md) — DL-0046
