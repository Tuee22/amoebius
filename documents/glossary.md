# Amoebius Glossary

> **Purpose**: Routing table from every amoebius term and acronym to the section that owns it.
> **Read this if**: a term met in a doctrine or plan document is unfamiliar and its owning document is unknown.

This document routes; it does not define. Each row links the section that owns a term and adds a gloss short
enough to confirm the reader has the right term — **where a gloss and its owning section disagree, the owning section is correct and the gloss is the defect**, per
[documentation_standards.md §12](./documentation_standards.md#12-naming-what-the-reader-does-not-know). A term
with no owning section is not listed here; its absence is evidence that the concept has no Single Source of
Truth yet. No term row is normative and no rule may cite one. The single exception is the acronym registry of
[§10](#10-governed-acronyms), which
[documentation_standards.md §12](./documentation_standards.md#12-naming-what-the-reader-does-not-know) names
as the set its first-use rule ranges over.

<details>
<summary>Link-graph metadata</summary>

**Status**: Reference only
**Supersedes**: N/A
**Referenced by**: README.md, documents/README.md, documents/documentation_standards.md, documents/reading_order.md
**Generated sections**: none

</details>

## Contents

- [1. The spine — from accepted input to running cluster](#1-the-spine--from-accepted-input-to-running-cluster)
- [2. Foreclosure, gates, and where a check lands](#2-foreclosure-gates-and-where-a-check-lands)
- [3. Evidence, testing, and the plan](#3-evidence-testing-and-the-plan)
- [4. Clusters, hosts, and topology](#4-clusters-hosts-and-topology)
- [5. Capabilities and platform services](#5-capabilities-and-platform-services)
- [6. Capacity and storage](#6-capacity-and-storage)
- [7. Content addressing and the formal model](#7-content-addressing-and-the-formal-model)
- [8. Applications, tenancy, and the UI surface](#8-applications-tenancy-and-the-ui-surface)
- [9. Migration, release, and the seed projects](#9-migration-release-and-the-seed-projects)
- [10. Governed acronyms](#10-governed-acronyms)
- [Related Documents](#related-documents)

<a id="1-the-spine--from-authored-spec-to-running-cluster"></a>

## 1. The spine — from accepted input to running cluster

- [tracked source boundary](./engineering/repository_layout_doctrine.md#1-classification-rule) — behavioral/runtime/test/gate/generator source is Haskell; bounded Python under `pb/**` is the sole source-language exception and may only bootstrap, build, and `exec` Haskell.
- [operator input](./engineering/repository_layout_doctrine.md#1-classification-rule) — an external or local-untracked value supplied at a trust boundary; it is not repository source and its format does not create a tracked-language exception.
- [`RootInForceSpec` and `DeploymentRules`](./engineering/dsl_doctrine.md#the-typed-spec-records) — the typed records spelled once: the root every stage consumes, and the six dials that say how an app runs.
- [`InForceSpec`](./engineering/cluster_lifecycle_doctrine.md#4-the-root-inforcespec-is-the-persistent-contract) — the typed whole-cluster desired-state value decoded from external operator input and from which effects are derived; the central noun of the system.
- [`renderAll`](./engineering/manifest_generation_doctrine.md#2-the-typed-manifest-model-renderall-is-the-sole-public-pure-function-to-objects) — the sole public pure function from a sealed spec to Kubernetes objects.
- [`ProvisionedSpec`](./engineering/manifest_generation_doctrine.md#2-the-typed-manifest-model-renderall-is-the-sole-public-pure-function-to-objects) — the constructor-private seal that `renderAll` alone accepts.
- [provision seal](./engineering/resource_capacity_folds.md#4-the-total-fold-fits-carve-place-and-the-nesting) — the whole-deployment fold that mints that seal or returns a typed rejection.
- [capability binding](./engineering/service_capability_doctrine.md#4-capability--provider--shape-the-binding) — the stage resolving an abstract capability to a concrete provider and per-cluster shape.
- [`chain` / `Step`](./engineering/dsl_doctrine.md#2-two-languages-one-system-dhall-carries-params-haskell-carries-logic) — the step algebra whose renderable shape makes a dry run byte-exact.
- [the `Check` algebra](./engineering/preflight_validation_doctrine.md#2-the-check-algebra) — the free structure behind admission, with a short-circuit bind and accumulating combinators.
- [`Lift`](./engineering/preflight_validation_doctrine.md#2-the-check-algebra) — the single effectful probe constructor inside that algebra.
- [the reconciler](./engineering/cluster_lifecycle_doctrine.md#9-how-bring-up-and-teardown-are-implemented-the-reconciler-not-a-state-machine) — the observe-diff-enact loop; explicitly not a state machine.
- [`discover`](./engineering/cluster_lifecycle_doctrine.md#9-how-bring-up-and-teardown-are-implemented-the-reconciler-not-a-state-machine) — the three-valued observation, and how an unreachable result is treated.

## 2. Foreclosure, gates, and where a check lands

- [unrepresentable](./engineering/dsl_doctrine.md#5-the-illegal-state-unrepresentable-contract) — admitting no value through a specified type-construction boundary; each claimed foreclosure requires evidence for that boundary.
- [illegal state](./illegal_state/illegal_state_catalog.md#3-the-catalog--states-a-valid-spec-cannot-represent) — an enumerated cluster configuration a valid spec must be unable to express.
- [foreclosure layer](./illegal_state/illegal_state_techniques.md#6-three-layers-of-foreclosure-and-the-honesty-they-force) — the three-valued axis: type-foreclosed, decode-foreclosed, or runtime-checked.
- [validation-locus](./illegal_state/illegal_state_techniques.md#61-the-validation-locus-axis--where-each-illegal-state-is-caught-orthogonal-to-the-foreclosure-layer) — the six-valued axis naming where a state is actually caught; orthogonal to the layer.
- [the typing techniques](./illegal_state/illegal_state_techniques.md#4-the-typing-techniques) — the nine construction patterns by which the catalog's entries are foreclosed.
- [dhall-typecheck](./engineering/dsl_doctrine.md#dhall-typecheck--the-dhall-typechecker) — the authoring-time Dhall typecheck, total and pure, before any effect.
- [gadt-decode](./engineering/dsl_doctrine.md#gadt-decode--the-haskell-typed-decoder) — the total Haskell decoder specified to reject a well-typed but incoherent value; owed by Phase 3.
- [extension-astcheck](./engineering/dsl_doctrine.md#extension-astcheck--the-extension-ast-checker) — the parse-tree check over extension source, specified to run at build time before link; owed by Phase 6.

## 3. Evidence, testing, and the plan

- [honesty (proven / tested / assumed)](./documentation_standards.md#6-honesty-the-proventestedassumed-discipline) — the rule that a claim names the verification layer it actually reaches.
- [validation register](./engineering/testing_doctrine.md#2-the-registers-of-amoebius-testing) — the tiers of evidence: pure, boundary-with-fakes, deterministic simulation, and live.
- [the per-run ledger](./engineering/testing_doctrine.md#4-no-skips-fail-fast-and-the-per-run-ledger-artifact) — the artifact a validation run emits recording what each layer actually established.
- [derivation](./engineering/testing_doctrine.md#9-derivation-generated-enumeration-authored-expectation) — the rule that Haskell generates coverage enumeration while a separately authored Haskell module supplies the semantic expectation.
- [spoof-resistant gate](./engineering/testing_spoof_resistance.md#12-spoof-resistant-evidence) — a gate required to distinguish actual subject behavior from fabricated observations under its declared threat model.
- [mutant](../DEVELOPMENT_PLAN/development_plan_gate_integrity.md#m3-mutants-must-prove-that-they-changed-the-subject) — a Haskell-declared production change tested at its exact assigned failure set with unaffected controls; disposable materializations remain beneath `.build/**`.
- [decision log](./decision_log.md#1-entry-contract) — the append-only register of decisions that changed frozen doctrine or the plan.
- [frozen doctrine](./documentation_standards.md#17-the-doctrine-freeze) — the governed set whose bodies change only through a decision-log entry.
- [gate runner and `GateSpec`](./engineering/gate_runner_doctrine.md#2-the-gate-specification-vocabulary) — the one runner and the typed specification it consumes per phase.
- [`BinaryFact` and `SpineFact`](./engineering/gate_runner_doctrine.md#2-the-gate-specification-vocabulary) — the runner-perturbed command through the shipped binary, and the barrier's end-to-end digest fact.
- [example corpus](./engineering/testing_doctrine.md#the-example-corpus) — Haskell example values linked by the executable, growing phase by phase, re-run at the barrier.
- [`preview`, `accept`, and `replay`](./engineering/gate_runner_doctrine.md#6-commands-generations-and-receipts) — `preview` mints nothing and is never required; `accept` records one phase's reproducible receipt; `replay` voids receipts that no longer reproduce ([DL-0046](./decision_log.md#dl-0046--failure-driven-iteration-precedes-one-full-cold-gate)).
- [unit (gate unit) and unit key](./engineering/testing_failure_iteration.md#151-units-and-keys) — the smallest part of a gate that can be observed and rerun alone, and its key, which survives unrelated edits ([DL-0046](./decision_log.md#dl-0046--failure-driven-iteration-precedes-one-full-cold-gate)).
- [cold unit and warm unit](./engineering/testing_failure_iteration.md#152-cold-gate-units-and-warm-diagnostic-units) — a gate unit built from absent products in its own tree; a diagnostic unit rebuilt incrementally in a retained tree ([DL-0046](./decision_log.md#dl-0046--failure-driven-iteration-precedes-one-full-cold-gate)).
- [matrix width](./engineering/gate_runner_doctrine.md#3-the-runner) — the verifier-derived number of cold units built at once, bounded by host capacity and a compiled cap ([DL-0046](./decision_log.md#dl-0046--failure-driven-iteration-precedes-one-full-cold-gate)).
- [`diagnose`](./engineering/gate_runner_doctrine.md#6-commands-generations-and-receipts) — the non-minting command that reruns selected units, incrementally where a warm tree exists; its outcomes are never evidence ([DL-0046](./decision_log.md#dl-0046--failure-driven-iteration-precedes-one-full-cold-gate)).
- [iteration ledger](./engineering/testing_failure_iteration.md#153-the-loop) — the per-unit record of latest outcomes from which failed and unreached units are read; never evidence ([DL-0046](./decision_log.md#dl-0046--failure-driven-iteration-precedes-one-full-cold-gate)).
- [`ready-for-gate`](./engineering/testing_failure_iteration.md#154-readiness) — the diagnostic report that every unit's latest outcome meets the gate's own aggregate, licensing one full cold `accept` ([DL-0046](./decision_log.md#dl-0046--failure-driven-iteration-precedes-one-full-cold-gate)).
- [gate-instructed full run](./engineering/testing_failure_iteration.md#155-gate-instructed-full-runs) — a full run in one of three instructed cases: a refusal naming replay, predecessor re-derivation, or a decision requiring replay ([DL-0046](./decision_log.md#dl-0046--failure-driven-iteration-precedes-one-full-cold-gate)).
- [gate integrity](../DEVELOPMENT_PLAN/development_plan_standards.md#m-gate-integrity-a-gate-cannot-be-passed-by-a-stub) — the eighteen-row acceptance contract and required execution boundaries; a completed table alone establishes no pass.
- [accepted baseline](../DEVELOPMENT_PLAN/development_plan_gate_integrity.md#m0-accepted-baseline-and-certification-generation) — the required protected Haskell acceptance specification and verifier identity against which a candidate is judged.
- [certification generation](../DEVELOPMENT_PLAN/development_plan_gate_integrity.md#m0-accepted-baseline-and-certification-generation) — the required Haskell authority separating admitted certification from receipts withdrawn by a reset.
- [evidence custody](../DEVELOPMENT_PLAN/development_plan_gate_integrity.md#m0-accepted-baseline-and-certification-generation) — the protected execution and publication boundary that prevents a candidate from manufacturing verifier authority.
- [current compatibility](../DEVELOPMENT_PLAN/development_plan_gate_integrity.md#m6-candidate-evidence-and-gate-pass) — the accepted dependency-closure decision required before historical evidence can apply to current source.
- [harness qualification](../DEVELOPMENT_PLAN/development_plan_gate_integrity.md#m4-harness-qualification-precedes-every-candidate) — execution against deliberate sabotage of the actual acceptance path, with exact refusals and restored clean controls.
- [natural architecture](./engineering/substrate_doctrine.md#11-the-natural-architecture-rule) — the architecture a detected host executes without translation; the only one its lanes may be validated at.
- [substrate](./engineering/substrate_doctrine.md#1-the-substrate-is-a-fact-about-the-host-not-a-knob) — the detected hardware platform family; it always derives a `linux-cpu` execution lane at its natural architecture and may add an accelerator lane. A pristine Linux lane uses Incus on Linux, Lima on Apple, or WSL2 on Windows.
- [status vocabulary](../DEVELOPMENT_PLAN/development_plan_standards.md#c-status-vocabulary) — the three phase and sprint statuses: Done, Active — NOT VALIDATED, and Blocked — NOT VALIDATED.
- [Single Source of Truth](./documentation_standards.md#1-philosophy) — the rule that exactly one document owns a concept and the rest link to it.

## 4. Clusters, hosts, and topology

- [`SubstrateProfile`](./engineering/substrate_doctrine.md#1-the-substrate-is-a-fact-about-the-host-not-a-knob) — the one site mapping each of the four catalog substrates to its natural architecture, lanes, and host frame.
- [amoebic spawning](./engineering/cluster_lifecycle_doctrine.md#3-amoebic-spawning--the-recursive-forest) — a parent cluster creating a child, producing the recursive cluster forest.
- [`ComputeEngine`](./engineering/cluster_topology_doctrine.md#2-computeengine-a-closed-union-eks-a-first-class-arm) — the closed union of cluster engines, declared rather than detected.
- [`Topology`](./engineering/cluster_topology_doctrine.md#4-topology-a-cluster-is-a-fold-over-its-nodes-and-cardinality-is-by-construction) — a cluster as a fold over its nodes, with cardinality fixed by construction.
- [context and role](./engineering/daemon_topology_doctrine.md#2-context--role-an-orthogonal-grid) — the orthogonal grid of where the binary runs against what job it does.
- [control-plane daemon](./engineering/daemon_topology_doctrine.md#3-the-control-plane-daemon) — the single-replica pod holding cluster and secret authority under a lease.
- [pre-binary handoff](./engineering/substrate_doctrine.md#6-the-pre-binary-handoff-contract) — the bounded `pb/**` Python path that makes only the minimal platform-adapter distinction, establishes a contained toolchain, builds the source-bound Haskell binary, and replaces itself with it using unchanged argv; it is never the Haskell `BootstrapCoordinator`, an operator runtime, a test oracle, or a source of a gate verdict.
- [in-cluster role](./engineering/daemon_topology_doctrine.md#2-context--role-an-orthogonal-grid) — what job the one binary is doing in a pod: control-plane daemon, capacity scheduler, or a worker of some kind. Not the Kubernetes *node* role, and not an RBAC role; three unrelated senses share the word.
- [worker kind](./engineering/daemon_topology_doctrine.md#4-worker-daemons--n-unelected) — which worker a `Worker` role is, and the parameters that identify what it serves.
- [validation frame](./engineering/validation_frame_doctrine.md#1-native-haskell-is-the-validation-environment) — native, hardware-free Haskell validation first; effectful supervisors use fixed-count challenges and explicit resource envelopes, while a later `amoebius-base` replay checks portability only after that barrier is accepted. Unrelated to *frame config* below: two senses of "frame", one about where replay executes and one about what a running binary reads.
- [`amoebius-base`](./engineering/image_build_doctrine.md#2-the-single-distribution-rule-bake-the-binaries-build-the-amoebius-image-pull-only-in-cluster) — the base image a consumer pulls rather than builds. Content-addressed tags are the target ([§2.1](./engineering/image_build_doctrine.md#21-a-published-tag-is-a-cache-warm-up-and-its-name-is-the-content-address)); until that phase is delivered, the four fixed published tags require the human rebuild/repush rule in [`AGENTS.md`](../AGENTS.md#image-rebuild-prompt).
- [the Playwright image](./engineering/testing_doctrine.md#13-end-to-end-tests-run-in-the-playwright-image-against-three-browsers) — the test-only image carrying Chromium, Firefox, and WebKit, built on demand by the host binary and never published.
- [Colima](./engineering/substrate_doctrine.md#41-colima-and-lima-on-apple-the-provider-follows-the-workload) — the Apple-host container-engine provider: an ephemeral VM for `docker build` and `docker run --rm`, and the provider for kind clusters. Lima is its sibling, used where a full Linux distribution is required.
- [frame config](./engineering/dsl_doctrine.md#3-the-orchestration-surface-parameters-context-witness) — an external or local-untracked `amoebius.dhall` value a running copy of the binary reads to learn which frame it inhabits and which role it holds; never repository source and never the `InForceSpec`.
- [ensure](./engineering/substrate_doctrine.md#3-the-no-environment--no-path-lazy-tool-ensure-contract) — to probe for a tool, install it when absent, resolve its absolute path, and invoke it by that path.
- [the floor](./engineering/substrate_doctrine.md#31-the-per-substrate-floor-what-only-the-operator-can-supply) — the per-substrate set of things only the operator can supply: the package-manager root, a hardware or firmware fact, and a credentialed account.
- [a refusal](./engineering/substrate_doctrine.md#31-the-per-substrate-floor-what-only-the-operator-can-supply) — a floor check's failure carried as a value naming the prerequisite and the remedy, so a plan for one substrate stays decidable on another.
- [the handoff](./engineering/bootstrap_sequence_doctrine.md#4-the-host-daemon--control-plane-daemon-handoff) — the instant the host daemon stops being the authority and the control-plane daemon starts.
- [Channel 1 and Channel 2](./engineering/host_cluster_comms_doctrine.md#1-the-host-origin-surface-two-channels-both-localhost-only) — the two host-origin communication paths and their reach restriction.
- [wild ingress](./engineering/platform_services_doctrine.md#9-the-loadbalancer-and-the-single-wild-ingress-path) — all traffic originating outside the host, entering by one centralized path.
- [gateway migration](./engineering/gateway_migration_doctrine.md#5-the-migration-as-a-typed-edge-observed-state-machine) — moving wild-ingress ownership between clusters, as an edge-observed state machine.
- [the `Planned` branch](./engineering/gateway_migration_doctrine.md#2-the-planned-branch--a-coordinated-strong-consistency-handover) — the coordinated lossless handover arm of that migration.
- [the `Failover` branch](./engineering/gateway_migration_doctrine.md#3-the-failover-branch--an-availability-first-emergency-takeover) — the emergency survivor-takeover arm, with bounded rather than zero data loss.
- [readiness edge](./engineering/readiness_ordering_doctrine.md#3-readiness-is-a-condition-never-a-duration) — an observed dependency-ready condition; ordering never gates on elapsed time.

## 5. Capabilities and platform services

- [capability](./engineering/service_capability_doctrine.md#2-the-capability-set) — an abstract service role an application names instead of naming a product.
- [canonical provider](./engineering/service_capability_doctrine.md#3-canonical-providers-extension-is-capability-specific) — the implementation fixed for a capability; only a capability whose doctrine explicitly exposes an extension seam can admit alternates.
- [Registry capability](./engineering/service_capability_doctrine.md#3-canonical-providers-extension-is-capability-specific) — the closed in-cluster Distribution `registry:2` provider; it has no alternate provider seam.
- [namespace layout](./engineering/namespace_layout_doctrine.md#2-one-namespace-per-platform-capability--the-derived-set) — the derived one-namespace-per-capability set; a namespace is computed, never authored.
- [`SecretRef`](./engineering/vault_pki_doctrine.md#3-the-secretref-contract-a-name-never-a-value) — a secret name carried in the spec; values live only in the secret store.
- [bake versus build](./engineering/image_build_doctrine.md#7-what-amoebius-bakes-vs-builds--the-base-container-is-the-supply-chain) — the rule fixing which third-party binaries are baked into the base image.

## 6. Capacity and storage

- [`Quantity` / `Capacity` / `Demand` / `Budget`](./engineering/resource_capacity_types.md#3-the-types-quantity-capacity-demand-budget) — the four types the whole resource-provisioning model is expressed in.
- [`fits` / `carve` / `place`](./engineering/resource_capacity_folds.md#4-the-total-fold-fits-carve-place-and-the-nesting) — the nested total folds that admit a deployment or reject it as infeasible.
- [`StorageBudget`](./engineering/resource_capacity_storage.md#5-storagebudget-bounded-by-construction-single-owner-ceiling-per-arm) — the closed union of storage ceilings, each naming exactly one owner.
- [`Growable` / `ScalingPolicy`](./engineering/resource_capacity_storage.md#6-growable--scalingpolicy-the-quota-bounded-dynamic-provisioning-arm) — the quota-capped arm through which capacity is allowed to grow.
- [deterministic rebind](./engineering/storage_lifecycle_doctrine.md#6-the-lossless-teardown-guarantee-deterministic-rebind) — recreating a cluster onto preserved bytes with no restore step.
- [shrink as verified migration](./engineering/storage_lifecycle_doctrine.md#8-shrinking-storage-without-representing-data-destruction) — contracting storage without any representable destruction of data.

## 7. Content addressing and the formal model

- [content address](./engineering/content_addressing_doctrine.md#1-a-content-derived-name-that-cannot-be-forged) — a name that is a total function of the bytes it names, so it cannot be forged.
- [blobs, manifests, pointers](./engineering/content_addressing_doctrine.md#2-the-three-tier-store-blobs--manifests--pointers) — the three store tiers, and which of them is mutable.
- [`experimentHash`](./engineering/content_addressing_doctrine.md#3-experimenthash-identity-is-what-was-requested--where-it-ran) — the identity joining what was requested to where it ran.
- [the `Model`](./engineering/formal_model_doctrine.md#2-the-model-is-data) — the reifiable value that is the single source for both runtime and model-checking.
- [`interpret` and `emitTLA`](./engineering/formal_model_doctrine.md#3-two-total-renderings) — the two total renderings of that one value.
- [what a green model-check establishes](./engineering/formal_model_doctrine.md#6-what-a-green-model-check-proves-and-what-it-does-not) — the boundary between the model's claim and the running code's.

## 8. Applications, tenancy, and the UI surface

- [business logic](./engineering/app_vs_deployment_doctrine.md#2-the-application-logic-surface--what-an-app-is) — tenant-parameterised, total, first-order rules over typed state and events, expressed as `UiSource` update rules.
- [deployment rules and application logic](./engineering/app_vs_deployment_doctrine.md#1-two-surfaces-one-app-written-once) — the split letting one application be written once and run many ways.
- [tenant](./engineering/tenancy_doctrine.md#3-what-a-tenant-is) — the isolation unit on an axis orthogonal to the cluster axis.
- [`TenantSpec` / `SubjectSpec` / `Membership`](./engineering/tenancy_doctrine.md#4-the-typed-shapes-tenantspec--subjectspec--membership--owner--rolebinding) — the typed shapes from which access control is derived rather than authored.
- [`ClientPlan` and `UiServerPlan`](./engineering/low_code_ui_runtime_doctrine.md#3-one-checked-value-two-runtime-plans) — the public browser projection and the private server projection of one checked program.
- [typed effect port](./engineering/low_code_ui_runtime_doctrine.md#8-effects-are-typed-ports-not-network-operations) — the declared interface by which application logic reaches an effect.

## 9. Migration, release, and the seed projects

- [the migration law](./engineering/migration_doctrine.md#2-the-law) — one create-new, verify, retire-old discipline instantiated across the whole system.
- [`Release` and `releaseHash`](./engineering/release_lifecycle_doctrine.md#2-release-and-the-immutable-release-ledger-releasehash) — the immutable ledger entry and the content key identifying it.
- [`Environment`](./engineering/release_lifecycle_doctrine.md#3-environment-and-the-etag-cas-promotion-pointer) — the closed set of promotion targets, each a single compare-and-swap pointer.
- [`PromotionGate`](./engineering/release_lifecycle_doctrine.md#4-promotiongate-promote-unverifiedprod-is-unrepresentable) — the evidence requirement making an unverified promotion to production unrepresentable.
- [lift and compose](./engineering/lift_and_compose_doctrine.md#1-why-this-doctrine-exists) — amoebius depends on no seed project and re-derives what it must prove.
- [the re-derivation map](./engineering/lift_and_compose_doctrine.md#5-the-re-derivation-map) — one row per seed: the structure re-derived, and the guarantee amoebius must add.
- [the lift calculus](./engineering/substrate_doctrine.md#10-the-lift-calculus) — the closed layer set, the total transition relation, and the witness each transition consumes.
- [a calculus](./engineering/extension_conformance_doctrine.md#3-the-obligation-surface-one-component-per-calculus) — one of the five components of the core algebra: artifact, budget, lift, workflow, evidence.
- [conformance, and the verdict seal](./engineering/extension_conformance_doctrine.md#6-the-verdict-seal) — the value a generated gate mints, and the only thing that admits an extension to a link set.
- [a law family](./engineering/extension_conformance_doctrine.md#4-the-four-law-families) — L1–L5 per extension, C1–C7 over composition, S1–S6 for security, P1–P6 for transactions.
- [the skolem scope](./illegal_state/illegal_state_techniques.md#48-the-skolem-scope--a-runtime-tenant-becomes-a-compile-time-index) — a tenant learned at run time becomes a fresh type variable, so cross-scope use fails to unify.
- [the closed transaction vocabulary](./illegal_state/illegal_state_techniques.md#49-the-closed-transaction-vocabulary--only-valid-transactions-have-a-constructor) — the relational surface as a closed union of the transactions the domain has, with no query language.
- [a grant](./engineering/jit_budget_doctrine.md#2-the-grant-is-the-authority-to-exist) — the authority a byte needs in order to exist, carrying its ceiling and its concurrency inseparably.
- [to reap](./engineering/jit_artifact_doctrine.md#5-materialize-consume-reap) — what leaving an artifact region does to everything materialized in it and not promoted to retained.
- [a covering](./documentation_standards.md#16-the-illegal-state-catalogue-is-a-covering-not-a-list) — a catalogue measured against a declared taxonomy, where an unjustified empty cell is a defect.

## 10. Governed acronyms

A document expands each of these once at its first use in the body, then uses the bare form thereafter, per
[documentation_standards.md §12](./documentation_standards.md#12-naming-what-the-reader-does-not-know).

| Acronym | Expansion | Note |
|---|---|---|
| ABI | application binary interface | |
| CAS | content-addressed storage, **or** compare-and-swap | Two senses. The pointer-update sense is usually written `ETag-CAS`. |
| CBOR | Concise Binary Object Representation | The message bus's only payload encoding. |
| CNI | Container Network Interface | |
| CRD | custom resource definition | |
| CSI | Container Storage Interface | |
| CSP | Content Security Policy | |
| CSRF | cross-site request forgery | |
| DAG | directed acyclic graph | |
| DST | deterministic simulation testing | The activity of validation register 2.5. |
| EBS | Elastic Block Store | The per-volume durable backing on the cloud provider. |
| EKS | Elastic Kubernetes Service | A declared managed engine, not a substrate. |
| FLP | Fischer–Lynch–Paterson | The consensus impossibility result. |
| GADT | generalised algebraic data type | The indexing mechanism behind the total decoder. |
| IR | intermediate representation | |
| mTLS | mutual transport layer security | |
| MSL | Metal Shading Language | |
| OCI | Open Container Initiative | The image and manifest-list format. |
| OIDC | OpenID Connect | |
| PACELC | under a partition, availability or consistency; else latency or consistency | The consistency-tradeoff framing. |
| PKI | public key infrastructure | |
| PV / PVC | PersistentVolume / PersistentVolumeClaim | |
| RBAC | role-based access control | Derived from the tenancy shapes, never authored. |
| RPO / RTO | recovery point objective / recovery time objective | The data-loss and downtime budgets. |
| SBOM | software bill of materials | |
| SKU | stock-keeping unit | A cloud instance type. |
| SLO | service level objective | |
| SPA | single-page application | |
| SSA | server-side apply | The mechanism the object reconciler applies through. |
| SSoT | Single Source of Truth | |
| STS | Security Token Service | The identity join in credential admission. |
| TLA+ / TLC | Temporal Logic of Actions / its model checker | Generated from the `Model`, never committed. |
| TSDB | time-series database | |
| TTL | time to live | |
| VRAM | video random-access memory | Accelerator memory, accounted like every other capacity axis. |
| WAL | write-ahead log | |
| WORM | write once, read many | |
| XSS | cross-site scripting | |

---

## Related Documents
- [Documentation Standards](./documentation_standards.md) — [§12](./documentation_standards.md#12-naming-what-the-reader-does-not-know) governs what this file may and may not contain
- [Reading Order](./reading_order.md) — the sequenced path this glossary supports
- [Engineering Doctrine Index](./engineering/README.md) — the documents most rows point into
- [Illegal State Catalog](./illegal_state/illegal_state_catalog.md) — the enumerated states the foreclosure vocabulary describes
- [Development Plan](../DEVELOPMENT_PLAN/README.md) — phase order and status, which this file never restates
