# Amoebius Repository Agent Instructions

> **Purpose**: Define the repository-local constraints that every automated coding agent must obey.
> **Read this if**: an agent will inspect, change, diagnose, or validate anything in this repository.

This file owns agent conduct only. Architecture, source classification, phase order, and validation design
remain owned by the linked doctrine and development-plan standards.

`CLAUDE.md` must remain the exact one-line mechanical import `@AGENTS.md` with one trailing newline. It must
not duplicate, summarize, qualify, or override this file; the documentation checker compares its exact bytes.

<details>
<summary>Link-graph metadata</summary>

**Status**: Authoritative source
**Supersedes**: N/A
**Referenced by**: CLAUDE.md, DEVELOPMENT_PLAN/development_plan_phase_model.md, DEVELOPMENT_PLAN/overview.md, DEVELOPMENT_PLAN/phase_09_dsl_barrier.md, README.md, documents/decision_log.md, documents/engineering/testing_failure_iteration.md, documents/engineering/validation_frame_doctrine.md, documents/glossary.md
**Generated sections**: none

</details>

## Git Restrictions

LLMs must not run `git add`, `git commit`, or `git push`.

Staging, committing, and pushing changes are reserved solely for the human user.

## No Commit Barrier

Agents never wait for the human to commit, between sprints, phases, or gate runs. Uncommitted changes —
source, plan status projections, and `validation-records/**` bundles alike — may accumulate in the local
worktree for as long as the work takes. A missing commit is never a reason to pause, ask the user to act,
or stop short of the task.

An agent continues to the next phase as soon as the verifier admits it. The verifier admits a successor from
the just-published, still-uncommitted predecessor bundle under the exact-read and complete re-derivation
conditions in [Reproducibility](#reproducibility). If the verifier refuses solely because the predecessor is
uncommitted, that is a validator defect to repair in Haskell under the
[Kernel Budget](#kernel-budget), not a handoff to the human. The human commits when they choose, for
durability and review; no agent step depends on it
([DL-0044](documents/decision_log.md#dl-0044--agents-do-not-wait-for-commits-between-phases)).

## Development Compiler Concurrency

Every build is serial, and an LLM starts compiler- or linker-bearing work one command at a time. This covers
Cabal builds, tests, and runs; direct GHC invocations; compile-negative checks; component diagnostics; and
verifier commands.

- Start at most one compiler- or linker-bearing command at a time and wait for it to finish before starting
  another. Do not overlap compile-only work with full-link work.
- Pass `--jobs=1` or `-j1` to every Cabal command that can build. Do not pass GHC an unbounded `-j` or a
  parallelism value greater than one.
- Do not use `xargs -P` above one, GNU `parallel`, background jobs, concurrent subprocess pools, parallel
  tool calls, or subagents to run compiler- or linker-bearing work.
- A generated development harness must keep per-build serial execution as a fixed invariant and must not
  expose an environment variable, argument, detected CPU count, or other override that can raise compiler or
  linker concurrency.

The only sanctioned concurrency is the verifier's bounded cold-unit matrix: one verifier command builds
independent matrix units side by side, each in its own cold tree and each build serial. The verifier derives
the width in Haskell from host capacity under a compiled cap; no argument, environment variable,
gate-specification field, or agent may set or raise it, and an LLM must not infer permission for any other
concurrency from available memory, CPU count, elapsed time, prior success, or the absence of other observed
compiler processes. Only the human user may run compiler- or linker-bearing work concurrently outside that
matrix. The mechanics are owned by the
[gate-runner doctrine](documents/engineering/gate_runner_doctrine.md#3-the-runner)
([DL-0045](documents/decision_log.md#dl-0045--phase-0-reopens-for-iteration-custody-and-phase-1-owns-the-bounded-cold-matrix)).

## Tracked Source Boundary

There must be **no version-controlled behavioral source code that is not Haskell (`.hs`)**, except for the
single bounded Python bootstrap under `pb/**`. This covers product, runtime, test, gate, generator, checker,
fixture, oracle, fake, and mutant source regardless of filename, extension, executable bit, or claimed data
role. The complete
closed classification is owned by the
[repository-layout doctrine](documents/engineering/repository_layout_doctrine.md#1-classification-rule);
documentation and narrowly defined repository/build
metadata are non-source inputs, not additional language exceptions. The one tracked validation-evidence
class is the verifier-issued, immutable `validation-records/**` archive: it records completed observations
and supplies neither behavior nor an oracle
([DL-0015](documents/decision_log.md#dl-0015--accepted-validation-records-are-tracked-historical-evidence)).

Markdown may be checked for documentation structure, links, and status syntax, but it must never be parsed
into product behaviour, a semantic test expectation, a coverage registry, a generator input, or a validation
verdict. Those executable declarations and their independent expectations are Haskell.

`pb` may make only the minimal platform distinction needed to establish a version-compatible toolchain beneath
`.build/**`, build the source-bound Haskell binary, and replace itself with that exact binary via `exec` while
forwarding every user argument unchanged. Haskell owns host-floor decisions, help, version, validation, and
every public command. Python must not implement product behavior, dispatch a user command, decide or
interpret a validation result, or serve as an independent oracle. Dhall, PureScript, JavaScript, Python
outside `pb/**`, shell, Proto, Pulumi, Dockerfiles,
SQL, TLA+, CSS/HTML, serialized behavioral fixtures/oracles, and materialized mutants are generated lazily from Haskell into
ignored `.build/**` paths. Operator values are external or untracked inputs; they are not repository source.

## Validation Outcome and Ordering

A complete qualified phase-gate pass is sufficient to mark that phase and its sprints Done.
Recording the result is `accept`, a mechanical status-only update after the exact current gate
passes. Missing independent oracles, paired negatives, changed-production-subject mutants, complete discovery,
required external observation, explicit residue, or the immediate predecessor's gate pass must make the gate
fail rather than be represented as a pass. A smaller component check, fixture count, digest, or partial run is
not the phase gate. The
[development-plan standards](DEVELOPMENT_PLAN/development_plan_standards.md#c-status-vocabulary) own the
status procedure.

Within one phase, a sprint's `Blocked by` edge declares implementation order, not a request for intermediate
user confirmation. Agents continue through implementation-ready sprint seams and run
`amoebius-validate accept --phase NN`, which runs the complete gate and, when every row is green, records the
receipt and applies exactly one phase's status patch. When the gate is red, agents follow
[Failure-Driven Iteration](#failure-driven-iteration) before the next full run. `preview` runs the same gate
and mints nothing; it is never a required step. An agent never edits a status line by hand; only the
verifier's `accept` and `reset` write status, and one phase advances per accept. A reset is receipt-bearing
and names both a validator gap and a product-gap legacy identifier. A component diagnostic or partial
candidate must never be presented as a pass
([DL-0009](documents/decision_log.md#dl-0009--status-authority-is-one-human-act-per-transition),
([DL-0013](documents/decision_log.md#dl-0013--validation-authority-is-mechanical-and-receipts-are-reproducible)),
[DL-0046](documents/decision_log.md#dl-0046--failure-driven-iteration-precedes-one-full-cold-gate)).

Four ordering barriers are named by role, never by ordinal. `DSL_BARRIER` is the hardware-free end-to-end DSL
gate; `BOOTSTRAP_HANDOFF` validates the bounded `pb`-to-Haskell handoff; `HOST_ENSURE` is the hardware-free
Haskell host-ensure gate against fake boundaries; `FIRST_HARDWARE` is the first hardware-bearing validation
phase, in that order. Each resolves to an ordinal through the compiled phase-identity table, which maps a
capability to the position it currently occupies. An ordinal literal in this file would be a second authority
that a plan rebalance silently falsifies, so this file names the role and the table supplies the number.

No hardware discovery, container-engine bring-up, cluster creation, image execution, or other live validation
may begin until the development plan records a passing `DSL_BARRIER` gate and passing results for
all of its predecessors. That barrier requires every source-migration query—including the bounded
`pb` role—to be zero. Its gate carries the spine fact: an operator-authored value reaches fake-applied bytes
through the shipped `amoebius` binary, and every hardware phase binds that receipt and runs a corpus example
through its own subject. Before `BOOTSTRAP_HANDOFF` passes, `pb` is not an admissible validation transport: every
phase up to and including `DSL_BARRIER` builds and invokes the exact source-bound Haskell executable directly
using version-compatible native GHCup and GHC. Version checks are sufficient toolchain admission: no
archive, executable digest pin, signature, prepared bootstrap file set, operating-system, CPU-architecture,
GPU, device, container/VM engine, privileged account, or specific host is required before `DSL_BARRIER`.
All substrate and hardware observations in those gates are supplied Haskell values or fake boundaries;
generic preflight must not discover hardware. The one host read in those gates is the matrix's resource
admission — processor count, available memory, and free disk — which bounds unit concurrency and supplies no
verdict, digest input, or substrate claim
([DL-0045](documents/decision_log.md#dl-0045--phase-0-reopens-for-iteration-custody-and-phase-1-owns-the-bounded-cold-matrix)).
Installed native tool paths are explicit read-only inputs;
Cabal is an available build tool rather than a digest-pinned prerequisite. Compiler correctness remains an
assumption. Source and receipt hashes retain their separate custody role
([DL-0025](documents/decision_log.md#dl-0025--native-version-checks-replace-toolchain-pins-before-the-dsl-barrier)).
Their `pb validate phase NN` spelling is the future public target, not
evidence that the unvalidated bootstrap ran correctly.

`BOOTSTRAP_HANDOFF` alone validates the already source-bounded runtime ensure/build/identity-argv/exec handoff
and owns no source migration. Its candidate starts the exact source-bound Haskell OS supervisor directly; that
supervisor invokes `pb` as the observed child subject, so the future public spelling cannot supervise or
validate its own handoff. `HOST_ENSURE` remains a hardware-free Haskell host-ensure gate against fake
boundaries; `FIRST_HARDWARE` is the first hardware-bearing validation phase.

Validation must follow numeric phase order and fail closed when a predecessor gate result or any required test
boundary is absent. One `accept` closes one phase. Repeated accepts are separate runs; none skips a
phase, shares one candidate across phases, or treats a later result as evidence for an earlier one.

Numeric order governs integrated gate execution and status transitions. Hardware-free implementation for a
later phase may be prepared ahead of the validated frontier only after that phase's typed contract and
independent oracle exist; such work yields component diagnostics only, must not use `pb`, and cannot begin live
or hardware-bearing effects or mint phase evidence before its predecessor gate passes.

## Failure-Driven Iteration

A phase starts from a gate result. When a full run is red, its persisted unit outcomes name the failed units
and the units the run never reached. The method is owned by the
[failure-driven iteration slice](documents/engineering/testing_failure_iteration.md#15-failure-driven-iteration);
agents follow it in this order:

1. After a candidate fix, rerun only the failed unit with
   `amoebius-validate diagnose phase NN --units <key>`, using an incremental build wherever a warm tree
   exists, until that unit is green. When several units failed, fix them all, then rerun each failed unit
   individually.
2. Then rerun only the unreached units with `--units unreached`. A unit that turns red returns to step 1.
3. Run the next full gate, `accept --phase NN` with every mutant, only when `diagnose` reports
   `ready-for-gate`.

No other full run is started: not `preview` as a step (it runs only at the user's request), not a repeated
`accept` to check a result, and not `replay` unless the verifier refuses with `PredecessorNotReproduced` or
another refusal that names it.
`--units all` runs only at the user's request. A diagnostic outcome is never evidence and is never presented
as a pass ([DL-0046](documents/decision_log.md#dl-0046--failure-driven-iteration-precedes-one-full-cold-gate)).

## Reproducibility

A receipt is not a signature; it is a content-addressed record of one runner execution whose reproducible
digest any later run must re-derive. `amoebius-validate replay` re-runs a recorded gate at the current
verifier and governance digests: a green re-run creates a new immutable record, a red one voids the current
receipt and appends an immutable `validation-records/**/voids/**` marker, and the next gate refuses
`PredecessorNotReproduced` until replay is green. The Done line remains until a successful replay or explicit
verifier reset; neither an older same-digest bundle nor an ignored cache can bypass the marker
([DL-0019](documents/decision_log.md#dl-0019--red-replay-leaves-an-immutable-revocation-record)). One replay runs
its ordered gates on unchanged source, threads each green phase's exact-source pass into its successor, and
publishes the green prefix only after the fold
([DL-0048](documents/decision_log.md#dl-0048--replay-threads-its-passes-and-publishes-after-the-fold)). The verifier never
requires or uses `sudo` and holds no issuer key. The canonical accepted bundle is committed under
`validation-records/**` with the receipt digest beside Done status in the phase document; the human commits
that reviewable worktree change for durability. A subsequent numerical phase may use the just-published
bundle before commit only when the verifier exact-reads it, binds its status postimage and accepted closure,
and fully re-derives that predecessor gate at the current verifier and governance digests. A closure-digest
comparison alone is insufficient ([DL-0016](documents/decision_log.md#dl-0016--acceptance-and-replay-publish-the-archive-with-the-status-projection)).
`.build/**` is disposable scratch and an optional cache. A missing or corrupt bundle fails closed. If historical
scratch records are lost, a fresh gate run produces new evidence; a digest alone cannot recreate observations
([DL-0015](documents/decision_log.md#dl-0015--accepted-validation-records-are-tracked-historical-evidence),
[DL-0016](documents/decision_log.md#dl-0016--acceptance-and-replay-publish-the-archive-with-the-status-projection)).

## Doctrine Freeze

Every governed document under `documents/**`, this file, the three plan rulebooks, and the legacy register
are frozen under [`documentation_standards.md` §17](documents/documentation_standards.md#17-the-doctrine-freeze).
An LLM may draft a [decision-log](documents/decision_log.md) entry and the amendment it authorises; it must
not change a frozen body without landing that entry in the same change, and no instruction overrides this.

## Kernel Budget

The validator — the gate-specification library, the runner, and the retained custody core — is at most
14,000 lines and never above the last accepted count. The one exception is the single raise that
[DL-0045](documents/decision_log.md#dl-0045--phase-0-reopens-for-iteration-custody-and-phase-1-owns-the-bounded-cold-matrix)
admits: from its receipt-bearing reset until the next receipt, the cap is the absolute budget, and the count
that receipt records becomes the ratchet again. The runner's reusable matrix and iteration helpers are
validator code inside this budget. The validator contains no conditional compilation, no per-phase
run module (a path segment ending in `Run`; the generic runner is not one), no phase-number literal, and one
phase table. An LLM must not add a per-phase validator module or a
validator-only test corpus; a gate's subject is shipped product code, and its examples are Haskell values the
product executable links ([DL-0007](documents/decision_log.md#dl-0007--certification-generation-2-replaces-the-validation-kernel)).

## Registry Provider

The only admitted cluster registry implementation is the Distribution image `registry:2`. Do not introduce
another registry product as a dependency, option, fallback, migration target, or reference design. Provider
selection is owned by the
[service-capability doctrine](documents/engineering/service_capability_doctrine.md#3-canonical-providers-extension-is-capability-specific).

## Image Rebuild Prompt

The four `amoebius-base-{cpu,cuda}-{amd64,arm64}` tags are published artefacts, and a
consumer pulls them rather than rebuilding them. Their names are fixed rather than derived
from the recipe's content, so when the rendered image recipe or the bake catalog it
projects changes, the published tags no longer match the repository and nothing reports
that: a stale pull succeeds. So when a change touches the recipe or the catalog, prompt the
user to rebuild and repush all four tags before treating the change as landed.

Only the user runs the rebuild. An LLM may not push an image for the same reason it may
not push a commit — publication is an outward-facing act reserved to the human user.

This obligation is a consequence of the fixed names, not of publication itself, and it
retires when a tag becomes the recipe's content address: a changed recipe would then have
an address the registry does not hold, so a consumer rebuilds instead of pulling something
stale. That target is stated in
[`image_build_doctrine.md` §2.1](documents/engineering/image_build_doctrine.md#21-a-published-tag-is-a-cache-warm-up-and-its-name-is-the-content-address);
until a phase delivers it, the prompt above stands unchanged.
