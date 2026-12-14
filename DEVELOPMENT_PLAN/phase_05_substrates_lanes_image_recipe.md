# Phase 5: Substrates, lanes, rke2 quorum, and the image recipe

> **Purpose**: Make the substrate a detected fact on every node, the rke2 quorum a payload-bearing type, placement taint-respecting, and the image recipe a rendering of the specification rather than an authored file.
> **Read this if**: the substrate claim of the plan must be judged, or a later phase needs to know which lane labels, taints, and recipe steps the corpus already carries.

This phase owns the substrate edge of the spine: `Detected` on every node, lanes derived by `lanesOf`, the
payload-bearing `Rke2Quorum`, taints in the node inventory, and the `ImageRecipe` rendered from the spec. It
does not own extensions, child clusters, or the UI language, and it renders an image recipe without
publishing an image; publication is owed by Phase 16. Its predecessor is
[Phase 4](phase_04_witness_manifests_capacity_storage.md).

<details>
<summary>Link-graph metadata</summary>

**Status**: Authoritative source
**Supersedes**: N/A
**Referenced by**: DEVELOPMENT_PLAN/README.md, DEVELOPMENT_PLAN/overview.md, DEVELOPMENT_PLAN/phase_04_witness_manifests_capacity_storage.md, DEVELOPMENT_PLAN/phase_06_extension_admission_attested_scope.md, DEVELOPMENT_PLAN/phase_12_linux_engine_bringup.md, DEVELOPMENT_PLAN/substrates.md, DEVELOPMENT_PLAN/system_components.md, documents/engineering/cluster_topology_doctrine.md, documents/engineering/dsl_doctrine.md, documents/engineering/image_build_doctrine.md, documents/engineering/substrate_doctrine.md
**Generated sections**: none

</details>

## Contents

- [Phase Status](#phase-status)
- [Phase Summary](#phase-summary)
- [Gate integrity](#gate-integrity)
- [Doctrine adopted](#doctrine-adopted)
- [Sprints](#sprints)
- [Sprint 5.1: Payload-bearing Rke2Quorum, taints, and DuplicateHostId](#sprint-51-payload-bearing-rke2quorum-taints-and-duplicatehostid-)
- [Sprint 5.2: Detected and lanes on nodes](#sprint-52-detected-and-lanes-on-nodes-)
- [Sprint 5.3: The image recipe rendered from the spec](#sprint-53-the-image-recipe-rendered-from-the-spec-)
- [Sprint 5.4: The Phase 5 gate specification](#sprint-54-the-phase-5-gate-specification-)
- [Documentation Requirements](#documentation-requirements)
- [Related Documents](#related-documents)

## Phase Status

✅ Done.
**Receipt**: 1c1d3bee8d10bf9099401a0b51f06ad3c74225906553efeb639f72a7be1f16ac

The verifier revoked the selected receipt and reopened the documentation gate after finding the missing
inherited legacy analyzer/evidence join. Earlier runs observed native constructor and factory refusals,
mutation kills and nonce-bearing compiled/fake-applied bytes. Those immutable observations do not
establish a current complete gate pass or close `LTD-DSL-004`. Fresh numerical qualification is required.

The implementation consolidates natural architecture, lane offers, and Linux frame in one private
`SubstrateProfile`. Lowering and host policy consume that catalog. The independent oracle covers the complete
catalog/architecture product, native image argv and mismatches, digest-bearing base-channel refusals,
distinct supplied resolutions, exact resource fields, and opaque factory boundaries.

The fake-process contract permits
only its transcript variable and the named runtime-added
`__CF_USER_TEXT_ENCODING` marker. GHCup/GHC version checks admit the native tools under DL-0025; no prepared
Linux bootstrap directory, compiler byte pin, hardware discovery, or particular validation host is required.

The [Phase 4](phase_04_witness_manifests_capacity_storage.md) acceptance closed witness rendering.
[DL-0068](../documents/decision_log.md#dl-0068--a-qualified-phase-4-pass-retires-the-witness-rendering-binding)
records the retirement of that binding and requires replay through Phase 4. This phase now supplies the
six observed pairs that qualify `LTD-DSL-004`, with an independent expected result for each boundary.
Image execution and publication retain their later owners.

## Phase Summary

Phase 5 puts the closed substrate catalog on the wire
([DL-0001](../documents/decision_log.md#dl-0001--substrates-are-a-closed-catalog-with-one-profile-site)).
Every host in the topology carries a `Detected` value that `classify` produces from three reads; lanes are
derived by `lanesOf`, never authored. `TopologySpec` gains an rke2 arm whose quorum is payload-bearing, so a
two-server quorum has no constructor. Taints enter the node inventory, and the placement witness of Phase 4
respects them. The bake catalog and the `ImageRecipe` steps are rendered from the spec rather than authored,
and the corpus grows by three pairs.

One corpus example runs on an Apple host with a Lima-synthesized Linux node; it is decoded and lowered but
not fake-applied, because this phase is hardware-free and the Apple substrate is absent by design. This phase
folds the former image-recipe slice into the substrate claim
([DL-0008](../documents/decision_log.md#dl-0008--plan-re-sequence-into-a-vertical-slice)).

**Phase scope:** One cohesive claim — an rke2 topology with a three-server quorum and one agent reaches fake-applied bytes whose lane labels, taint-respecting placement, and rendered recipe steps equal the substrates oracle; it splits if an extension seam, a child cluster, or a UI program is needed to settle it.
**Substrate:** `none`
**Lane:** `none`
**Register:** 2
**Depends on:** [Phase 4](phase_04_witness_manifests_capacity_storage.md)
**Forward-deferred:** publication of the base images the rendered recipe describes — [Phase 16](phase_16_base_image_registry.md) `base_image_registry`
**Gate:** `pb validate phase 05`; see [Gate integrity](#gate-integrity).

### Corpus

The corpus module is `Amoebius.Dsl.Examples.Substrates`, linked by the `amoebius` executable and rendered by
`amoebius render-examples`. It contains the Phase-4 corpus and adds at least three distinguishing pairs:

| Example | Distinguishes | Expected delta or refusal |
|---|---|---|
| `rke2-three-agent` | the rke2 topology with a three-server quorum and one agent | four node rows with server and agent roles; lane `linux-cpu/amd64` on each; the recipe carries the rke2 binaries |
| `apple-lima-rke2-arm64` | an Apple host with a Lima-synthesized Linux node | decode and lower only; lane `linux-cpu/arm64`; no fake apply; the recipe selects the arm64 tag |
| taint pair | a tainted host and its untainted sibling | placement moves off the tainted host; identities and replica counts unchanged |
| refused set | one illegal substrate dimension each | `Detected Apple Amd64` and `rke2_two_servers` do not compile; `DuplicateHostId` is refused at lowering; `TaintedOnlyHost` is refused at provision |

New tags: `rke2`, `arm64`, `lane`. Oracle rows for the lane labels and the recipe steps are authored before
`classify` returns `Detected` and before the recipe module exists.

### Gate specification

```gate-spec
capability: substrates_lanes_image_recipe
role: ordinary
claim: Supplied host observations determine every node's substrate, architecture, and lanes through one profile that also owns the Linux frame. A payload-bearing three-server rke2 quorum and agents reach fake-applied bytes with control-plane and maintenance taints respected. Required lanes determine ordered recipe steps, exact resource fields, the bake catalog, and Dockerfiles; unrequired lanes and digest-bearing base channels refuse. Pure native build argument vectors cover both image flavors and architectures and refuse observed/requested mismatches. Distinct run-local resolutions leave recipe bytes unchanged. Profiles, base channels, and base resolutions cannot be forged by construction or record update. The Apple arm64 example stops after lowering and recipe rendering. The runner plants a nonce and moves a maintenance taint between agents without changing identities or replicas, and the independent oracle judges resulting placement from that input. Extensions, children, UI, hardware discovery, image execution, and publication are excluded.
subjects: Amoebius.Vocabulary, Amoebius.Substrate.Classify, Amoebius.Topology.Rke2, Amoebius.Topology.Lanes, Amoebius.Placement.Taints, Amoebius.Image.Recipe, Amoebius.Image.Bake, Amoebius.Image.BaseChannel, Amoebius.Image.BuildArgv
suite: substrates-suite
oracle: oracle-dsl
positive: case:kind-single-objectstore | input=kind-single-objectstore.dhall | expected=objects equal the oracle rows
positive: case:shape-swap-sibling | input=shape-swap-sibling.dhall | expected=provider objects change, application bytes do not
positive: case:replicas-3-sibling | input=replicas-3-sibling.dhall | expected=one differing path
positive: case:local-import-twin | input=local-import-twin.dhall | expected=freezes to the baseline
positive: case:lanes-of | input=host grid | expected=total lane table
positive: case:round-trip | input=encode then decode | expected=equal values
positive: case:step-sequence | input=chain order | expected=frame then identity
positive: case:dry-run-zero | input=dry run | expected=no step executed
positive: case:fake-relay | input=fake kubectl | expected=stdin equals payload
positive: case:endpoint-digest | input=control-plane endpoint | expected=manifest digest
positive: case:fields-consumed | input=authored leaves | expected=each reaches a byte
positive: case:corpus-discovery | input=rendered files | expected=equals inventory
positive: case:shipped-binary | input=perturbed run | expected=nonce in every artefact
positive: case:kind-two-nodes | input=kind-two-nodes.dhall | expected=application on the second node
positive: case:exact-fit-sibling | input=exact-fit-sibling.dhall | expected=accepted on the boundary
positive: case:kind-sql-distributed3 | input=kind-sql-distributed3.dhall | expected=one claim per member
positive: case:kind-two-needs | input=kind-two-needs.dhall | expected=both providers' objects
positive: case:fits-total | input=three-valued vectors | expected=every pair judged
positive: case:volume-witness | input=volume identities | expected=names from identity
positive: case:statefulset-claims | input=statefulset render | expected=claim bytes equal the witness
negative: case:AppleNeedsArm64 | input=darwin amd64 | tag=NotNaturalArchitecture | stage=vocabulary
negative: case:WindowsNeedsAmd64 | input=windows arm64 | tag=NotNaturalArchitecture | stage=vocabulary
negative: case:ForbiddenImportEnv | input=forbidden-env.dhall | tag=ForbiddenImport | stage=freeze
negative: case:ForbiddenImportRemote | input=forbidden-remote.dhall | tag=ForbiddenImport | stage=freeze
negative: case:ForbiddenImportAlternative | input=forbidden-alternative.dhall | tag=ForbiddenImport | stage=freeze
negative: case:ForbiddenImportTransitive | input=forbidden-transitive.dhall | tag=ForbiddenImport | stage=freeze
negative: case:AbsoluteImport | input=forbidden-absolute.dhall | tag=AbsolutePath | stage=freeze
negative: case:HomeImport | input=forbidden-home.dhall | tag=HomePath | stage=freeze
negative: case:NonCodeImport | input=non-code-import.dhall | tag=NonCodeMode | stage=freeze
negative: case:ParseFailure | input=parse-failure.dhall | tag=ParseFailure | stage=freeze
negative: case:IllTypedAlternative | input=ill-typed-alternative.dhall | tag=IllTyped | stage=freeze
negative: case:RequestsAboveLimits | input=requests-above-limits.dhall | tag=RequestsAboveLimits | stage=decode
negative: case:EmptyNeeds | input=empty-needs.dhall | tag=EmptyNeeds | stage=decode
negative: case:ZeroReplicas | input=zero-replicas.dhall | tag=ZeroReplicas | stage=decode
negative: case:HeadroomAllZero | input=headroom-all-zero.dhall | tag=HeadroomAllZero | stage=decode
negative: case:ProductNamedInApp | input=product-named-in-app.dhall | tag=DhallFailure | stage=decode
negative: case:ShapeInApp | input=shape-in-app.dhall | tag=DhallFailure | stage=decode
negative: case:UnboundNeed | input=unbound-need.dhall | tag=UnboundNeed | stage=lower
negative: case:DanglingBinding | input=dangling-binding.dhall | tag=DanglingBinding | stage=lower
negative: case:UnknownDeployment | input=unknown-deployment.dhall | tag=UnknownDeployment | stage=lower
negative: case:HostShort | input=host-short.dhall | tag=InfrastructureDemandExceeded | stage=plan
negative: case:ReplicasOverCapacity | input=replicas-over-capacity.dhall | tag=PostBindExpansionOvercommit | stage=provision
negative: case:DetectedAppleAmd64 | input=Detected Apple Amd64 | tag=ConstructorNotExported | stage=compile
negative: case:BoundDeploymentOutsideLower | input=BoundDeployment construction | tag=ConstructorNotExported | stage=compile
negative: case:StepCarriesIO | input=Step with IO | tag=StepHasNoFunctionSlot | stage=compile
negative: case:TwoServerQuorum | input=two-server quorum | tag=EvenQuorumUnspellable | stage=compile
negative: case:OneShort | input=one-short-twin.dhall | tag=OneShort | stage=provision
negative: case:OverCapacity | input=over-capacity-twin.dhall | tag=OverCapacity | stage=provision
negative: case:UnitMismatch | input=cpu plus memory | tag=UnitsDoNotMix | stage=compile
negative: case:RenderWithoutWitness | input=render without a placement | tag=WitnessRequired | stage=compile
negative: case:PlacedOutsideFold | input=Placed construction | tag=ConstructorNotExported | stage=compile
negative: case:PvcWithoutStatefulSet | input=claim on a Deployment | tag=PvcWithoutStatefulSet | stage=render
negative: case:VolumeOutsideWitness | input=VolumeWitness construction | tag=ConstructorNotExported | stage=compile
positive: case:rke2-three-agent | input=rke2-three-agent.dhall | expected=substrates, placement, and recipe equal the independent rows
positive: case:rke2-cuda-three-agent | input=rke2-cuda-three-agent.dhall | expected=substrates, placement, and recipe equal the independent rows
positive: case:apple-lima-rke2-arm64 | input=apple-lima-rke2-arm64.dhall | expected=substrates, placement, and recipe equal the independent rows
positive: case:untainted-sibling | input=untainted-sibling.dhall | expected=substrates, placement, and recipe equal the independent rows
positive: case:taint-move | input=tainted-first-agent.dhall + tainted-second-agent.dhall | expected=substrates, placement, and recipe equal the independent rows
positive: case:substrate-profile | input=complete catalog and architecture product | expected=substrates, placement, and recipe equal the independent rows
positive: case:native-image-argv | input=flavor and observed/requested architecture product | expected=substrates, placement, and recipe equal the independent rows
positive: case:recipe-resource-bytes | input=exact catalog and stage resources | expected=substrates, placement, and recipe equal the independent rows
positive: case:base-resolutions | input=two distinct supplied resolutions | expected=substrates, placement, and recipe equal the independent rows
negative: case:Rke2TwoServers | input=two-server quorum | tag=EvenQuorumUnspellable | stage=compile
negative: case:DuplicateHostId | input=duplicate-host-id.dhall | tag=DuplicateHostId | stage=lower
negative: case:TaintedOnlyHost | input=tainted-only-host.dhall | tag=TaintedOnlyHost | stage=provision
negative: case:UnrequiredLaneStep | input=unrequired lane | tag=UnrequiredLaneStep | stage=recipe
negative: case:BaseChannelDigest | input=digest-bearing channel | tag=BaseChannelContainsDigest | stage=recipe
negative: case:BuildArchitectureMismatch | input=mismatched supplied architectures | tag=BuildArchitectureMismatch | stage=build-argv
negative: case:BaseResolutionDigestInvalid | input=short or uppercase digest | tag=BaseResolutionDigestInvalid | stage=resolution
negative: case:ProfileOutsideCatalog | input=SubstrateProfile construction | tag=ConstructorNotExported | stage=compile
negative: case:BaseChannelOutsideCatalog | input=BaseChannel construction or record update | tag=ConstructorNotExported | stage=compile
negative: case:BaseResolutionOutsideFactory | input=BaseResolution construction or record update | tag=ConstructorNotExported | stage=compile
mutants: stages=Amoebius.Vocabulary,Amoebius.Substrate.Classify,Amoebius.Topology.Rke2,Amoebius.Topology.Lanes,Amoebius.Placement.Taints,Amoebius.Image.Recipe,Amoebius.Image.Bake,Amoebius.Image.BaseChannel,Amoebius.Image.BuildArgv per-module=8 cap=40 kill-ratio=3/5 artefacts=Amoebius.Vocabulary:vocab.,Amoebius.Vocabulary:volume.,Amoebius.Vocabulary:case:lanes-of,Amoebius.Vocabulary:case:AppleNeedsArm64,Amoebius.Vocabulary:case:WindowsNeedsAmd64,Amoebius.Vocabulary:case:volume-witness,Amoebius.Vocabulary:case:ForbiddenImportEnv,Amoebius.Vocabulary:case:ForbiddenImportRemote,Amoebius.Vocabulary:case:ForbiddenImportAlternative,Amoebius.Vocabulary:case:ForbiddenImportTransitive,Amoebius.Vocabulary:case:AbsoluteImport,Amoebius.Vocabulary:case:HomeImport,Amoebius.Vocabulary:case:NonCodeImport,Amoebius.Vocabulary:case:IllTypedAlternative,Amoebius.Vocabulary:case:RequestsAboveLimits,Amoebius.Vocabulary:case:EmptyNeeds,Amoebius.Vocabulary:case:ZeroReplicas,Amoebius.Vocabulary:case:HeadroomAllZero,Amoebius.Vocabulary:case:ProductNamedInApp,Amoebius.Vocabulary:case:ShapeInApp,Amoebius.Vocabulary:case:UnboundNeed,Amoebius.Vocabulary:case:DanglingBinding,Amoebius.Vocabulary:case:UnknownDeployment,Amoebius.Vocabulary:freeze.,Amoebius.Vocabulary:pipeline.refusal.,Amoebius.Vocabulary:substrates.,Amoebius.Vocabulary:case:HostShort,Amoebius.Vocabulary:case:BuildArchitectureMismatch,Amoebius.Vocabulary:decode.,Amoebius.Vocabulary:lower.,Amoebius.Vocabulary:plan.,Amoebius.Vocabulary:lanes.,Amoebius.Vocabulary:case:round-trip,Amoebius.Vocabulary:case:substrate-profile,Amoebius.Vocabulary:case:DuplicateHostId,Amoebius.Vocabulary:recipe.,Amoebius.Vocabulary:bake.,Amoebius.Vocabulary:build-argv.,Amoebius.Vocabulary:case:native-image-argv,Amoebius.Vocabulary:case:recipe-resource-bytes,Amoebius.Vocabulary:case:base-resolutions,Amoebius.Vocabulary:case:UnrequiredLaneStep,Amoebius.Vocabulary:case:BaseChannelDigest,Amoebius.Vocabulary:case:BaseResolutionDigestInvalid,Amoebius.Vocabulary:case:apple-lima-rke2-arm64,Amoebius.Vocabulary:substrates.apple.,Amoebius.Vocabulary:render.,Amoebius.Vocabulary:claims.,Amoebius.Vocabulary:chain.,Amoebius.Vocabulary:dry-run.,Amoebius.Vocabulary:fake-apply.,Amoebius.Vocabulary:endpoint.,Amoebius.Vocabulary:consume.,Amoebius.Vocabulary:lanes.substrates.,Amoebius.Vocabulary:pipeline.substrates.,Amoebius.Vocabulary:pipeline.kind-single-objectstore.,Amoebius.Vocabulary:pipeline.shape-swap-sibling.,Amoebius.Vocabulary:pipeline.replicas-3-sibling.,Amoebius.Vocabulary:pipeline.local-import-twin.,Amoebius.Vocabulary:pipeline.kind-two-nodes.,Amoebius.Vocabulary:pipeline.exact-fit-sibling.,Amoebius.Vocabulary:pipeline.kind-sql-distributed3.,Amoebius.Vocabulary:pipeline.kind-two-needs.,Amoebius.Vocabulary:case:kind-single-objectstore,Amoebius.Vocabulary:case:shape-swap-sibling,Amoebius.Vocabulary:case:replicas-3-sibling,Amoebius.Vocabulary:case:local-import-twin,Amoebius.Vocabulary:case:kind-two-nodes,Amoebius.Vocabulary:case:exact-fit-sibling,Amoebius.Vocabulary:case:kind-sql-distributed3,Amoebius.Vocabulary:case:kind-two-needs,Amoebius.Vocabulary:case:rke2-three-agent,Amoebius.Vocabulary:case:rke2-cuda-three-agent,Amoebius.Vocabulary:case:untainted-sibling,Amoebius.Vocabulary:case:taint-move,Amoebius.Vocabulary:case:statefulset-claims,Amoebius.Vocabulary:case:PvcWithoutStatefulSet,Amoebius.Vocabulary:case:step-sequence,Amoebius.Vocabulary:case:dry-run-zero,Amoebius.Vocabulary:case:fake-relay,Amoebius.Vocabulary:case:endpoint-digest,Amoebius.Vocabulary:case:fields-consumed,Amoebius.Vocabulary:place.,Amoebius.Vocabulary:provision.,Amoebius.Vocabulary:taints.placement,Amoebius.Vocabulary:pipeline.refusal.one-short-twin,Amoebius.Vocabulary:pipeline.refusal.over-capacity-twin,Amoebius.Vocabulary:pipeline.refusal.replicas-over-capacity,Amoebius.Vocabulary:case:OneShort,Amoebius.Vocabulary:case:OverCapacity,Amoebius.Vocabulary:case:ReplicasOverCapacity,Amoebius.Vocabulary:case:TaintedOnlyHost,Amoebius.Substrate.Classify:vocab.,Amoebius.Substrate.Classify:case:lanes-of,Amoebius.Substrate.Classify:case:AppleNeedsArm64,Amoebius.Substrate.Classify:case:WindowsNeedsAmd64,Amoebius.Substrate.Classify:pipeline.refusal.,Amoebius.Substrate.Classify:case:RequestsAboveLimits,Amoebius.Substrate.Classify:case:EmptyNeeds,Amoebius.Substrate.Classify:case:ZeroReplicas,Amoebius.Substrate.Classify:case:HeadroomAllZero,Amoebius.Substrate.Classify:case:UnboundNeed,Amoebius.Substrate.Classify:case:DanglingBinding,Amoebius.Substrate.Classify:case:UnknownDeployment,Amoebius.Substrate.Classify:case:HostShort,Amoebius.Substrate.Classify:decode.,Amoebius.Substrate.Classify:lower.,Amoebius.Substrate.Classify:plan.,Amoebius.Substrate.Classify:lanes.,Amoebius.Substrate.Classify:case:round-trip,Amoebius.Substrate.Classify:case:substrate-profile,Amoebius.Substrate.Classify:case:DuplicateHostId,Amoebius.Substrate.Classify:recipe.,Amoebius.Substrate.Classify:bake.,Amoebius.Substrate.Classify:build-argv.,Amoebius.Substrate.Classify:case:native-image-argv,Amoebius.Substrate.Classify:case:recipe-resource-bytes,Amoebius.Substrate.Classify:case:base-resolutions,Amoebius.Substrate.Classify:case:UnrequiredLaneStep,Amoebius.Substrate.Classify:case:BaseChannelDigest,Amoebius.Substrate.Classify:case:BaseResolutionDigestInvalid,Amoebius.Substrate.Classify:case:apple-lima-rke2-arm64,Amoebius.Substrate.Classify:substrates.apple.,Amoebius.Substrate.Classify:render.,Amoebius.Substrate.Classify:claims.,Amoebius.Substrate.Classify:chain.,Amoebius.Substrate.Classify:dry-run.,Amoebius.Substrate.Classify:fake-apply.,Amoebius.Substrate.Classify:endpoint.,Amoebius.Substrate.Classify:consume.,Amoebius.Substrate.Classify:lanes.substrates.,Amoebius.Substrate.Classify:pipeline.substrates.,Amoebius.Substrate.Classify:pipeline.kind-single-objectstore.,Amoebius.Substrate.Classify:pipeline.shape-swap-sibling.,Amoebius.Substrate.Classify:pipeline.replicas-3-sibling.,Amoebius.Substrate.Classify:pipeline.local-import-twin.,Amoebius.Substrate.Classify:pipeline.kind-two-nodes.,Amoebius.Substrate.Classify:pipeline.exact-fit-sibling.,Amoebius.Substrate.Classify:pipeline.kind-sql-distributed3.,Amoebius.Substrate.Classify:pipeline.kind-two-needs.,Amoebius.Substrate.Classify:case:kind-single-objectstore,Amoebius.Substrate.Classify:case:shape-swap-sibling,Amoebius.Substrate.Classify:case:replicas-3-sibling,Amoebius.Substrate.Classify:case:local-import-twin,Amoebius.Substrate.Classify:case:kind-two-nodes,Amoebius.Substrate.Classify:case:exact-fit-sibling,Amoebius.Substrate.Classify:case:kind-sql-distributed3,Amoebius.Substrate.Classify:case:kind-two-needs,Amoebius.Substrate.Classify:case:rke2-three-agent,Amoebius.Substrate.Classify:case:rke2-cuda-three-agent,Amoebius.Substrate.Classify:case:untainted-sibling,Amoebius.Substrate.Classify:case:taint-move,Amoebius.Substrate.Classify:case:statefulset-claims,Amoebius.Substrate.Classify:case:PvcWithoutStatefulSet,Amoebius.Substrate.Classify:case:step-sequence,Amoebius.Substrate.Classify:case:dry-run-zero,Amoebius.Substrate.Classify:case:fake-relay,Amoebius.Substrate.Classify:case:endpoint-digest,Amoebius.Substrate.Classify:case:fields-consumed,Amoebius.Substrate.Classify:place.,Amoebius.Substrate.Classify:provision.,Amoebius.Substrate.Classify:taints.placement,Amoebius.Substrate.Classify:pipeline.refusal.one-short-twin,Amoebius.Substrate.Classify:pipeline.refusal.over-capacity-twin,Amoebius.Substrate.Classify:pipeline.refusal.replicas-over-capacity,Amoebius.Substrate.Classify:case:OneShort,Amoebius.Substrate.Classify:case:OverCapacity,Amoebius.Substrate.Classify:case:ReplicasOverCapacity,Amoebius.Substrate.Classify:case:TaintedOnlyHost,Amoebius.Topology.Rke2:quorum.,Amoebius.Topology.Rke2:case:Rke2TwoServers,Amoebius.Topology.Rke2:decode.,Amoebius.Topology.Rke2:lower.,Amoebius.Topology.Rke2:plan.,Amoebius.Topology.Rke2:lanes.,Amoebius.Topology.Rke2:case:round-trip,Amoebius.Topology.Rke2:case:substrate-profile,Amoebius.Topology.Rke2:case:DuplicateHostId,Amoebius.Topology.Rke2:recipe.,Amoebius.Topology.Rke2:bake.,Amoebius.Topology.Rke2:build-argv.,Amoebius.Topology.Rke2:case:native-image-argv,Amoebius.Topology.Rke2:case:recipe-resource-bytes,Amoebius.Topology.Rke2:case:base-resolutions,Amoebius.Topology.Rke2:case:UnrequiredLaneStep,Amoebius.Topology.Rke2:case:BaseChannelDigest,Amoebius.Topology.Rke2:case:BaseResolutionDigestInvalid,Amoebius.Topology.Rke2:case:apple-lima-rke2-arm64,Amoebius.Topology.Rke2:substrates.apple.,Amoebius.Topology.Rke2:render.,Amoebius.Topology.Rke2:claims.,Amoebius.Topology.Rke2:chain.,Amoebius.Topology.Rke2:dry-run.,Amoebius.Topology.Rke2:fake-apply.,Amoebius.Topology.Rke2:endpoint.,Amoebius.Topology.Rke2:consume.,Amoebius.Topology.Rke2:lanes.substrates.,Amoebius.Topology.Rke2:pipeline.substrates.,Amoebius.Topology.Rke2:pipeline.kind-single-objectstore.,Amoebius.Topology.Rke2:pipeline.shape-swap-sibling.,Amoebius.Topology.Rke2:pipeline.replicas-3-sibling.,Amoebius.Topology.Rke2:pipeline.local-import-twin.,Amoebius.Topology.Rke2:pipeline.kind-two-nodes.,Amoebius.Topology.Rke2:pipeline.exact-fit-sibling.,Amoebius.Topology.Rke2:pipeline.kind-sql-distributed3.,Amoebius.Topology.Rke2:pipeline.kind-two-needs.,Amoebius.Topology.Rke2:case:kind-single-objectstore,Amoebius.Topology.Rke2:case:shape-swap-sibling,Amoebius.Topology.Rke2:case:replicas-3-sibling,Amoebius.Topology.Rke2:case:local-import-twin,Amoebius.Topology.Rke2:case:kind-two-nodes,Amoebius.Topology.Rke2:case:exact-fit-sibling,Amoebius.Topology.Rke2:case:kind-sql-distributed3,Amoebius.Topology.Rke2:case:kind-two-needs,Amoebius.Topology.Rke2:case:rke2-three-agent,Amoebius.Topology.Rke2:case:rke2-cuda-three-agent,Amoebius.Topology.Rke2:case:untainted-sibling,Amoebius.Topology.Rke2:case:taint-move,Amoebius.Topology.Rke2:case:statefulset-claims,Amoebius.Topology.Rke2:case:PvcWithoutStatefulSet,Amoebius.Topology.Rke2:case:step-sequence,Amoebius.Topology.Rke2:case:dry-run-zero,Amoebius.Topology.Rke2:case:fake-relay,Amoebius.Topology.Rke2:case:endpoint-digest,Amoebius.Topology.Rke2:case:fields-consumed,Amoebius.Topology.Rke2:place.,Amoebius.Topology.Rke2:provision.,Amoebius.Topology.Rke2:taints.placement,Amoebius.Topology.Rke2:pipeline.refusal.one-short-twin,Amoebius.Topology.Rke2:pipeline.refusal.over-capacity-twin,Amoebius.Topology.Rke2:pipeline.refusal.replicas-over-capacity,Amoebius.Topology.Rke2:case:OneShort,Amoebius.Topology.Rke2:case:OverCapacity,Amoebius.Topology.Rke2:case:ReplicasOverCapacity,Amoebius.Topology.Rke2:case:TaintedOnlyHost,Amoebius.Topology.Lanes:decode.,Amoebius.Topology.Lanes:lower.,Amoebius.Topology.Lanes:plan.,Amoebius.Topology.Lanes:lanes.,Amoebius.Topology.Lanes:case:round-trip,Amoebius.Topology.Lanes:case:substrate-profile,Amoebius.Topology.Lanes:case:DuplicateHostId,Amoebius.Topology.Lanes:recipe.,Amoebius.Topology.Lanes:bake.,Amoebius.Topology.Lanes:build-argv.,Amoebius.Topology.Lanes:case:native-image-argv,Amoebius.Topology.Lanes:case:recipe-resource-bytes,Amoebius.Topology.Lanes:case:base-resolutions,Amoebius.Topology.Lanes:case:UnrequiredLaneStep,Amoebius.Topology.Lanes:case:BaseChannelDigest,Amoebius.Topology.Lanes:case:BaseResolutionDigestInvalid,Amoebius.Topology.Lanes:case:apple-lima-rke2-arm64,Amoebius.Topology.Lanes:substrates.apple.,Amoebius.Topology.Lanes:render.,Amoebius.Topology.Lanes:claims.,Amoebius.Topology.Lanes:chain.,Amoebius.Topology.Lanes:dry-run.,Amoebius.Topology.Lanes:fake-apply.,Amoebius.Topology.Lanes:endpoint.,Amoebius.Topology.Lanes:consume.,Amoebius.Topology.Lanes:lanes.substrates.,Amoebius.Topology.Lanes:pipeline.substrates.,Amoebius.Topology.Lanes:pipeline.kind-single-objectstore.,Amoebius.Topology.Lanes:pipeline.shape-swap-sibling.,Amoebius.Topology.Lanes:pipeline.replicas-3-sibling.,Amoebius.Topology.Lanes:pipeline.local-import-twin.,Amoebius.Topology.Lanes:pipeline.kind-two-nodes.,Amoebius.Topology.Lanes:pipeline.exact-fit-sibling.,Amoebius.Topology.Lanes:pipeline.kind-sql-distributed3.,Amoebius.Topology.Lanes:pipeline.kind-two-needs.,Amoebius.Topology.Lanes:case:kind-single-objectstore,Amoebius.Topology.Lanes:case:shape-swap-sibling,Amoebius.Topology.Lanes:case:replicas-3-sibling,Amoebius.Topology.Lanes:case:local-import-twin,Amoebius.Topology.Lanes:case:kind-two-nodes,Amoebius.Topology.Lanes:case:exact-fit-sibling,Amoebius.Topology.Lanes:case:kind-sql-distributed3,Amoebius.Topology.Lanes:case:kind-two-needs,Amoebius.Topology.Lanes:case:rke2-three-agent,Amoebius.Topology.Lanes:case:rke2-cuda-three-agent,Amoebius.Topology.Lanes:case:untainted-sibling,Amoebius.Topology.Lanes:case:taint-move,Amoebius.Topology.Lanes:case:statefulset-claims,Amoebius.Topology.Lanes:case:PvcWithoutStatefulSet,Amoebius.Topology.Lanes:case:step-sequence,Amoebius.Topology.Lanes:case:dry-run-zero,Amoebius.Topology.Lanes:case:fake-relay,Amoebius.Topology.Lanes:case:endpoint-digest,Amoebius.Topology.Lanes:case:fields-consumed,Amoebius.Topology.Lanes:place.,Amoebius.Topology.Lanes:provision.,Amoebius.Topology.Lanes:taints.placement,Amoebius.Topology.Lanes:pipeline.refusal.one-short-twin,Amoebius.Topology.Lanes:pipeline.refusal.over-capacity-twin,Amoebius.Topology.Lanes:pipeline.refusal.replicas-over-capacity,Amoebius.Topology.Lanes:case:OneShort,Amoebius.Topology.Lanes:case:OverCapacity,Amoebius.Topology.Lanes:case:ReplicasOverCapacity,Amoebius.Topology.Lanes:case:TaintedOnlyHost,Amoebius.Placement.Taints:place.,Amoebius.Placement.Taints:provision.,Amoebius.Placement.Taints:taints.placement,Amoebius.Placement.Taints:pipeline.refusal.one-short-twin,Amoebius.Placement.Taints:pipeline.refusal.over-capacity-twin,Amoebius.Placement.Taints:pipeline.refusal.replicas-over-capacity,Amoebius.Placement.Taints:case:OneShort,Amoebius.Placement.Taints:case:OverCapacity,Amoebius.Placement.Taints:case:ReplicasOverCapacity,Amoebius.Placement.Taints:case:TaintedOnlyHost,Amoebius.Placement.Taints:render.,Amoebius.Placement.Taints:claims.,Amoebius.Placement.Taints:chain.,Amoebius.Placement.Taints:dry-run.,Amoebius.Placement.Taints:fake-apply.,Amoebius.Placement.Taints:endpoint.,Amoebius.Placement.Taints:consume.,Amoebius.Placement.Taints:lanes.substrates.,Amoebius.Placement.Taints:pipeline.substrates.,Amoebius.Placement.Taints:pipeline.kind-single-objectstore.,Amoebius.Placement.Taints:pipeline.shape-swap-sibling.,Amoebius.Placement.Taints:pipeline.replicas-3-sibling.,Amoebius.Placement.Taints:pipeline.local-import-twin.,Amoebius.Placement.Taints:pipeline.kind-two-nodes.,Amoebius.Placement.Taints:pipeline.exact-fit-sibling.,Amoebius.Placement.Taints:pipeline.kind-sql-distributed3.,Amoebius.Placement.Taints:pipeline.kind-two-needs.,Amoebius.Placement.Taints:case:kind-single-objectstore,Amoebius.Placement.Taints:case:shape-swap-sibling,Amoebius.Placement.Taints:case:replicas-3-sibling,Amoebius.Placement.Taints:case:local-import-twin,Amoebius.Placement.Taints:case:kind-two-nodes,Amoebius.Placement.Taints:case:exact-fit-sibling,Amoebius.Placement.Taints:case:kind-sql-distributed3,Amoebius.Placement.Taints:case:kind-two-needs,Amoebius.Placement.Taints:case:rke2-three-agent,Amoebius.Placement.Taints:case:rke2-cuda-three-agent,Amoebius.Placement.Taints:case:untainted-sibling,Amoebius.Placement.Taints:case:taint-move,Amoebius.Placement.Taints:case:statefulset-claims,Amoebius.Placement.Taints:case:PvcWithoutStatefulSet,Amoebius.Placement.Taints:case:step-sequence,Amoebius.Placement.Taints:case:dry-run-zero,Amoebius.Placement.Taints:case:fake-relay,Amoebius.Placement.Taints:case:endpoint-digest,Amoebius.Placement.Taints:case:fields-consumed,Amoebius.Placement.Taints:taints.,Amoebius.Image.Recipe:freeze.,Amoebius.Image.Recipe:pipeline.refusal.,Amoebius.Image.Recipe:substrates.,Amoebius.Image.Recipe:case:HostShort,Amoebius.Image.Recipe:case:BuildArchitectureMismatch,Amoebius.Image.Recipe:decode.,Amoebius.Image.Recipe:lower.,Amoebius.Image.Recipe:plan.,Amoebius.Image.Recipe:lanes.,Amoebius.Image.Recipe:case:round-trip,Amoebius.Image.Recipe:case:substrate-profile,Amoebius.Image.Recipe:case:DuplicateHostId,Amoebius.Image.Recipe:recipe.,Amoebius.Image.Recipe:bake.,Amoebius.Image.Recipe:build-argv.,Amoebius.Image.Recipe:case:native-image-argv,Amoebius.Image.Recipe:case:recipe-resource-bytes,Amoebius.Image.Recipe:case:base-resolutions,Amoebius.Image.Recipe:case:UnrequiredLaneStep,Amoebius.Image.Recipe:case:BaseChannelDigest,Amoebius.Image.Recipe:case:BaseResolutionDigestInvalid,Amoebius.Image.Recipe:case:apple-lima-rke2-arm64,Amoebius.Image.Recipe:substrates.apple.,Amoebius.Image.Recipe:render.,Amoebius.Image.Recipe:claims.,Amoebius.Image.Recipe:chain.,Amoebius.Image.Recipe:dry-run.,Amoebius.Image.Recipe:fake-apply.,Amoebius.Image.Recipe:endpoint.,Amoebius.Image.Recipe:consume.,Amoebius.Image.Recipe:lanes.substrates.,Amoebius.Image.Recipe:pipeline.substrates.,Amoebius.Image.Recipe:pipeline.kind-single-objectstore.,Amoebius.Image.Recipe:pipeline.shape-swap-sibling.,Amoebius.Image.Recipe:pipeline.replicas-3-sibling.,Amoebius.Image.Recipe:pipeline.local-import-twin.,Amoebius.Image.Recipe:pipeline.kind-two-nodes.,Amoebius.Image.Recipe:pipeline.exact-fit-sibling.,Amoebius.Image.Recipe:pipeline.kind-sql-distributed3.,Amoebius.Image.Recipe:pipeline.kind-two-needs.,Amoebius.Image.Recipe:case:kind-single-objectstore,Amoebius.Image.Recipe:case:shape-swap-sibling,Amoebius.Image.Recipe:case:replicas-3-sibling,Amoebius.Image.Recipe:case:local-import-twin,Amoebius.Image.Recipe:case:kind-two-nodes,Amoebius.Image.Recipe:case:exact-fit-sibling,Amoebius.Image.Recipe:case:kind-sql-distributed3,Amoebius.Image.Recipe:case:kind-two-needs,Amoebius.Image.Recipe:case:rke2-three-agent,Amoebius.Image.Recipe:case:rke2-cuda-three-agent,Amoebius.Image.Recipe:case:untainted-sibling,Amoebius.Image.Recipe:case:taint-move,Amoebius.Image.Recipe:case:statefulset-claims,Amoebius.Image.Recipe:case:PvcWithoutStatefulSet,Amoebius.Image.Recipe:case:step-sequence,Amoebius.Image.Recipe:case:dry-run-zero,Amoebius.Image.Recipe:case:fake-relay,Amoebius.Image.Recipe:case:endpoint-digest,Amoebius.Image.Recipe:case:fields-consumed,Amoebius.Image.Recipe:place.,Amoebius.Image.Recipe:provision.,Amoebius.Image.Recipe:taints.placement,Amoebius.Image.Recipe:pipeline.refusal.one-short-twin,Amoebius.Image.Recipe:pipeline.refusal.over-capacity-twin,Amoebius.Image.Recipe:pipeline.refusal.replicas-over-capacity,Amoebius.Image.Recipe:case:OneShort,Amoebius.Image.Recipe:case:OverCapacity,Amoebius.Image.Recipe:case:ReplicasOverCapacity,Amoebius.Image.Recipe:case:TaintedOnlyHost,Amoebius.Image.Bake:freeze.,Amoebius.Image.Bake:pipeline.refusal.,Amoebius.Image.Bake:substrates.,Amoebius.Image.Bake:case:HostShort,Amoebius.Image.Bake:case:BuildArchitectureMismatch,Amoebius.Image.Bake:decode.,Amoebius.Image.Bake:lower.,Amoebius.Image.Bake:plan.,Amoebius.Image.Bake:lanes.,Amoebius.Image.Bake:case:round-trip,Amoebius.Image.Bake:case:substrate-profile,Amoebius.Image.Bake:case:DuplicateHostId,Amoebius.Image.Bake:recipe.,Amoebius.Image.Bake:bake.,Amoebius.Image.Bake:build-argv.,Amoebius.Image.Bake:case:native-image-argv,Amoebius.Image.Bake:case:recipe-resource-bytes,Amoebius.Image.Bake:case:base-resolutions,Amoebius.Image.Bake:case:UnrequiredLaneStep,Amoebius.Image.Bake:case:BaseChannelDigest,Amoebius.Image.Bake:case:BaseResolutionDigestInvalid,Amoebius.Image.Bake:case:apple-lima-rke2-arm64,Amoebius.Image.Bake:substrates.apple.,Amoebius.Image.Bake:render.,Amoebius.Image.Bake:claims.,Amoebius.Image.Bake:chain.,Amoebius.Image.Bake:dry-run.,Amoebius.Image.Bake:fake-apply.,Amoebius.Image.Bake:endpoint.,Amoebius.Image.Bake:consume.,Amoebius.Image.Bake:lanes.substrates.,Amoebius.Image.Bake:pipeline.substrates.,Amoebius.Image.Bake:pipeline.kind-single-objectstore.,Amoebius.Image.Bake:pipeline.shape-swap-sibling.,Amoebius.Image.Bake:pipeline.replicas-3-sibling.,Amoebius.Image.Bake:pipeline.local-import-twin.,Amoebius.Image.Bake:pipeline.kind-two-nodes.,Amoebius.Image.Bake:pipeline.exact-fit-sibling.,Amoebius.Image.Bake:pipeline.kind-sql-distributed3.,Amoebius.Image.Bake:pipeline.kind-two-needs.,Amoebius.Image.Bake:case:kind-single-objectstore,Amoebius.Image.Bake:case:shape-swap-sibling,Amoebius.Image.Bake:case:replicas-3-sibling,Amoebius.Image.Bake:case:local-import-twin,Amoebius.Image.Bake:case:kind-two-nodes,Amoebius.Image.Bake:case:exact-fit-sibling,Amoebius.Image.Bake:case:kind-sql-distributed3,Amoebius.Image.Bake:case:kind-two-needs,Amoebius.Image.Bake:case:rke2-three-agent,Amoebius.Image.Bake:case:rke2-cuda-three-agent,Amoebius.Image.Bake:case:untainted-sibling,Amoebius.Image.Bake:case:taint-move,Amoebius.Image.Bake:case:statefulset-claims,Amoebius.Image.Bake:case:PvcWithoutStatefulSet,Amoebius.Image.Bake:case:step-sequence,Amoebius.Image.Bake:case:dry-run-zero,Amoebius.Image.Bake:case:fake-relay,Amoebius.Image.Bake:case:endpoint-digest,Amoebius.Image.Bake:case:fields-consumed,Amoebius.Image.Bake:place.,Amoebius.Image.Bake:provision.,Amoebius.Image.Bake:taints.placement,Amoebius.Image.Bake:pipeline.refusal.one-short-twin,Amoebius.Image.Bake:pipeline.refusal.over-capacity-twin,Amoebius.Image.Bake:pipeline.refusal.replicas-over-capacity,Amoebius.Image.Bake:case:OneShort,Amoebius.Image.Bake:case:OverCapacity,Amoebius.Image.Bake:case:ReplicasOverCapacity,Amoebius.Image.Bake:case:TaintedOnlyHost,Amoebius.Image.BaseChannel:freeze.,Amoebius.Image.BaseChannel:pipeline.refusal.,Amoebius.Image.BaseChannel:substrates.,Amoebius.Image.BaseChannel:case:HostShort,Amoebius.Image.BaseChannel:case:BuildArchitectureMismatch,Amoebius.Image.BaseChannel:decode.,Amoebius.Image.BaseChannel:lower.,Amoebius.Image.BaseChannel:plan.,Amoebius.Image.BaseChannel:lanes.,Amoebius.Image.BaseChannel:case:round-trip,Amoebius.Image.BaseChannel:case:substrate-profile,Amoebius.Image.BaseChannel:case:DuplicateHostId,Amoebius.Image.BaseChannel:recipe.,Amoebius.Image.BaseChannel:bake.,Amoebius.Image.BaseChannel:build-argv.,Amoebius.Image.BaseChannel:case:native-image-argv,Amoebius.Image.BaseChannel:case:recipe-resource-bytes,Amoebius.Image.BaseChannel:case:base-resolutions,Amoebius.Image.BaseChannel:case:UnrequiredLaneStep,Amoebius.Image.BaseChannel:case:BaseChannelDigest,Amoebius.Image.BaseChannel:case:BaseResolutionDigestInvalid,Amoebius.Image.BaseChannel:case:apple-lima-rke2-arm64,Amoebius.Image.BaseChannel:substrates.apple.,Amoebius.Image.BaseChannel:render.,Amoebius.Image.BaseChannel:claims.,Amoebius.Image.BaseChannel:chain.,Amoebius.Image.BaseChannel:dry-run.,Amoebius.Image.BaseChannel:fake-apply.,Amoebius.Image.BaseChannel:endpoint.,Amoebius.Image.BaseChannel:consume.,Amoebius.Image.BaseChannel:lanes.substrates.,Amoebius.Image.BaseChannel:pipeline.substrates.,Amoebius.Image.BaseChannel:pipeline.kind-single-objectstore.,Amoebius.Image.BaseChannel:pipeline.shape-swap-sibling.,Amoebius.Image.BaseChannel:pipeline.replicas-3-sibling.,Amoebius.Image.BaseChannel:pipeline.local-import-twin.,Amoebius.Image.BaseChannel:pipeline.kind-two-nodes.,Amoebius.Image.BaseChannel:pipeline.exact-fit-sibling.,Amoebius.Image.BaseChannel:pipeline.kind-sql-distributed3.,Amoebius.Image.BaseChannel:pipeline.kind-two-needs.,Amoebius.Image.BaseChannel:case:kind-single-objectstore,Amoebius.Image.BaseChannel:case:shape-swap-sibling,Amoebius.Image.BaseChannel:case:replicas-3-sibling,Amoebius.Image.BaseChannel:case:local-import-twin,Amoebius.Image.BaseChannel:case:kind-two-nodes,Amoebius.Image.BaseChannel:case:exact-fit-sibling,Amoebius.Image.BaseChannel:case:kind-sql-distributed3,Amoebius.Image.BaseChannel:case:kind-two-needs,Amoebius.Image.BaseChannel:case:rke2-three-agent,Amoebius.Image.BaseChannel:case:rke2-cuda-three-agent,Amoebius.Image.BaseChannel:case:untainted-sibling,Amoebius.Image.BaseChannel:case:taint-move,Amoebius.Image.BaseChannel:case:statefulset-claims,Amoebius.Image.BaseChannel:case:PvcWithoutStatefulSet,Amoebius.Image.BaseChannel:case:step-sequence,Amoebius.Image.BaseChannel:case:dry-run-zero,Amoebius.Image.BaseChannel:case:fake-relay,Amoebius.Image.BaseChannel:case:endpoint-digest,Amoebius.Image.BaseChannel:case:fields-consumed,Amoebius.Image.BaseChannel:place.,Amoebius.Image.BaseChannel:provision.,Amoebius.Image.BaseChannel:taints.placement,Amoebius.Image.BaseChannel:pipeline.refusal.one-short-twin,Amoebius.Image.BaseChannel:pipeline.refusal.over-capacity-twin,Amoebius.Image.BaseChannel:pipeline.refusal.replicas-over-capacity,Amoebius.Image.BaseChannel:case:OneShort,Amoebius.Image.BaseChannel:case:OverCapacity,Amoebius.Image.BaseChannel:case:ReplicasOverCapacity,Amoebius.Image.BaseChannel:case:TaintedOnlyHost,Amoebius.Image.BuildArgv:freeze.,Amoebius.Image.BuildArgv:pipeline.refusal.,Amoebius.Image.BuildArgv:substrates.,Amoebius.Image.BuildArgv:case:HostShort,Amoebius.Image.BuildArgv:case:BuildArchitectureMismatch,Amoebius.Image.BuildArgv:decode.,Amoebius.Image.BuildArgv:lower.,Amoebius.Image.BuildArgv:plan.,Amoebius.Image.BuildArgv:lanes.,Amoebius.Image.BuildArgv:case:round-trip,Amoebius.Image.BuildArgv:case:substrate-profile,Amoebius.Image.BuildArgv:case:DuplicateHostId,Amoebius.Image.BuildArgv:recipe.,Amoebius.Image.BuildArgv:bake.,Amoebius.Image.BuildArgv:build-argv.,Amoebius.Image.BuildArgv:case:native-image-argv,Amoebius.Image.BuildArgv:case:recipe-resource-bytes,Amoebius.Image.BuildArgv:case:base-resolutions,Amoebius.Image.BuildArgv:case:UnrequiredLaneStep,Amoebius.Image.BuildArgv:case:BaseChannelDigest,Amoebius.Image.BuildArgv:case:BaseResolutionDigestInvalid,Amoebius.Image.BuildArgv:case:apple-lima-rke2-arm64,Amoebius.Image.BuildArgv:substrates.apple.,Amoebius.Image.BuildArgv:render.,Amoebius.Image.BuildArgv:claims.,Amoebius.Image.BuildArgv:chain.,Amoebius.Image.BuildArgv:dry-run.,Amoebius.Image.BuildArgv:fake-apply.,Amoebius.Image.BuildArgv:endpoint.,Amoebius.Image.BuildArgv:consume.,Amoebius.Image.BuildArgv:lanes.substrates.,Amoebius.Image.BuildArgv:pipeline.substrates.,Amoebius.Image.BuildArgv:pipeline.kind-single-objectstore.,Amoebius.Image.BuildArgv:pipeline.shape-swap-sibling.,Amoebius.Image.BuildArgv:pipeline.replicas-3-sibling.,Amoebius.Image.BuildArgv:pipeline.local-import-twin.,Amoebius.Image.BuildArgv:pipeline.kind-two-nodes.,Amoebius.Image.BuildArgv:pipeline.exact-fit-sibling.,Amoebius.Image.BuildArgv:pipeline.kind-sql-distributed3.,Amoebius.Image.BuildArgv:pipeline.kind-two-needs.,Amoebius.Image.BuildArgv:case:kind-single-objectstore,Amoebius.Image.BuildArgv:case:shape-swap-sibling,Amoebius.Image.BuildArgv:case:replicas-3-sibling,Amoebius.Image.BuildArgv:case:local-import-twin,Amoebius.Image.BuildArgv:case:kind-two-nodes,Amoebius.Image.BuildArgv:case:exact-fit-sibling,Amoebius.Image.BuildArgv:case:kind-sql-distributed3,Amoebius.Image.BuildArgv:case:kind-two-needs,Amoebius.Image.BuildArgv:case:rke2-three-agent,Amoebius.Image.BuildArgv:case:rke2-cuda-three-agent,Amoebius.Image.BuildArgv:case:untainted-sibling,Amoebius.Image.BuildArgv:case:taint-move,Amoebius.Image.BuildArgv:case:statefulset-claims,Amoebius.Image.BuildArgv:case:PvcWithoutStatefulSet,Amoebius.Image.BuildArgv:case:step-sequence,Amoebius.Image.BuildArgv:case:dry-run-zero,Amoebius.Image.BuildArgv:case:fake-relay,Amoebius.Image.BuildArgv:case:endpoint-digest,Amoebius.Image.BuildArgv:case:fields-consumed,Amoebius.Image.BuildArgv:place.,Amoebius.Image.BuildArgv:provision.,Amoebius.Image.BuildArgv:taints.placement,Amoebius.Image.BuildArgv:pipeline.refusal.one-short-twin,Amoebius.Image.BuildArgv:pipeline.refusal.over-capacity-twin,Amoebius.Image.BuildArgv:pipeline.refusal.replicas-over-capacity,Amoebius.Image.BuildArgv:case:OneShort,Amoebius.Image.BuildArgv:case:OverCapacity,Amoebius.Image.BuildArgv:case:ReplicasOverCapacity,Amoebius.Image.BuildArgv:case:TaintedOnlyHost
binary-fact: command=compile --input {input} --out {run}/compiled | input=root.dhall | perturbation=staged(pre=render-examples --example tainted-first-agent --output {input} post=apply --executor fake --input {input} --out {run}/applied then=sentinel-to-nonce(0b5e17e11a0c0ffee0de1e9a7e5ba5ed),rewrite(hostName = "agent-a" => hostName = "taint-moving"),rewrite(hostName = "agent-b" => hostName = "agent-a"),rewrite(hostName = "taint-moving" => hostName = "agent-b")) | outputs={run}/compiled/frozen.dhall,{run}/compiled/decoded.dump,{run}/compiled/lowered.dump,{run}/compiled/image-recipe.tsv,{run}/compiled/bake-catalog.tsv,{run}/compiled/image-build-arguments.tsv,{run}/compiled/images/cpu-amd64.Dockerfile,{run}/compiled/plan.dump,{run}/compiled/provisioned.dump,{run}/compiled/manifest.json,{run}/compiled/chain.dump,{run}/compiled/dry-run.dump,{run}/applied/fake/stdin.combined
spine-fact: rendered=compiled/manifest.json | stages=freeze,decode,lower,recipe,bake,plan,provision,render,chain,dry-run,fake-apply | applied-digest=applied/fake/applied.sha256
substrate: none
```

## Gate integrity

**Contract check**: BOUND — the block above is the compiled specification rendered by
`amoebius-validate spec phase 05`. Native `verifySpec` accepts the actual package closure and oracle hygiene;
the documentation checker reports no contract mismatch. Generated-mutant qualification and the complete
gate remain required before this contract can supply a phase pass.

| Key | Contract |
|---|---|
| `Claim` | The rke2 corpus example, rewritten by the runner with a nonce and a taint moved to a different host, passes through `amoebius compile` and `amoebius apply --executor fake`. Every node row carries the lane `lanesOf` derives from its `Detected` value; placement respects the moved taint; the rendered `ImageRecipe` steps equal the substrates oracle. The Apple example is decoded and lowered only. `Detected Apple Amd64` and `rke2_two_servers` do not compile. Extensions, children, and UI are excluded. |
| `Subject` | The nine modules named in the gate specification, every one inside the closure of `executable amoebius`. `Amoebius.Vocabulary` is re-subjected because `Detected` and `Lane` now reach the wire. |
| `Command` | Future public spelling is `pb validate phase 05`, inadmissible before `BOOTSTRAP_HANDOFF`. The agent runs `amoebius-validate accept --phase 05`, which records the receipt and applies one phase's status patch; `preview` is optional and mints nothing, and a red run is reworked per [the failure-driven iteration slice](../documents/engineering/testing_failure_iteration.md#15-failure-driven-iteration) before the next full run. The runner spawns the shipped `amoebius` binary as a child for `render-examples`, `compile`, and `apply --executor fake`. |
| `Oracle` | `test/oracle/dsl/Main.hs`, `DslSubstrates.hs`, `DslRecipe.hs`, `DslTwins.hs`, and `DslBinarySubstrates.hs` independently judge the supplied profile grid, decoded dump, manifest, exact recipe budgets, catalog, emitted build arguments, base-channel and resolution boundaries, compiler twins, and fake stdin. Literal expectations import no product declarations. |
| `Positive controls` | Every accepted example yields its independently stated lane labels, placement, recipe steps, resource fields, and build-argument vector. The eight substrate/architecture pairs name their required architecture and frame. CPU/CUDA build argv cover both architectures. Two distinct supplied resolutions preserve recipe bytes. Fake stdin equals compile output; Apple stops after lowering and recipe rendering. |
| `Paired negatives` | Illegal natural-architecture and two-server quorum twins refuse; duplicate hosts and tainted-only placement refuse at their named stages. Unrequired lanes, digest-bearing channels, invalid resolution digests, and supplied architecture mismatches have accepted siblings. Direct construction, record updates, and generic construction cannot forge opaque profiles or observations; base-channel and resolution constructors and record updates are compiler-negative twins. |
| `Mutants` | The fixed operator catalogue generates up to eight mutants per subject and forty per gate. The viable kill ratio must reach 0.6, with a kill for each subject. The declared prefixes cover independently judged detail and dependent corpus summaries for classification, quorum, lanes, placement, recipes, catalog, channels, and native build arguments. Unrelated controls must stay green. |
| `Discovery` | The package description's stanza module map is compared two-way with the subjects; the corpus example count equals the rendered file count; the substrate catalog's arity equals the vocabulary's; empty discovery refuses. |
| `Challenge` | After the run starts, the runner rewrites the rendered example's sentinel to a nonce and moves the taint to a different host. The nonce must appear in the decoded dump, the manifest, and the fake's stdin; the moved taint must move the placement. |
| `Observer` | `ProcessObserver` over the shipped binary and the fake `kubectl`, which is a separate process image; argv, environment policy, exit, and complete output are runner-captured. No real host is read: the three reads `classify` consumes are supplied as fake inputs. |
| `Authority/bypass` | Subjects must belong to the shipped executable closure; the oracle has no product dependency. Opaque profile, observation, channel, and resolution factories are paired with constructor/update/generic negatives where applicable. The shipped compiler consumes the build-argument generator and emits its plan without starting an engine. Hardware work refuses before its barrier receipt. |
| `Freshness` | A unique run root; a fresh render every run; the verifier digest equals the seed's; opening and closing source identities are equal. |
| `Qualification` | The generated-mutant matrix over the nine subject modules precedes the clean candidate in the same run. |
| `Cleanroom` | Everything generated lives beneath `.build/runs/phase-05/**` and is absent afterward; no image is built or pushed; the kernel ratchet is recorded. A matrix gate may leave declared diagnostic residue beneath `.build/diagnostics/phase-05/**`, which no gate reads and no candidate admits. |
| `Legacy closure` | `LTD-DSL-004` closes its substrate-enum share here, the last of its three shares. The verifier also requires the independent substrate-recipes qualification over quorum arity, duplicate hosts, taint placement, required recipe lanes, base channels, and requested architecture. |
| `Predecessor` | The Phase 4 receipt in certification generation 2, chained by the digest of Phase 4's product closure plus the verifier and governance digests. |
| `Residue` | Phases 6 through 9 and every phase from 10 onward remain explicit limitations. Until the human rebuilds and repushes the four `amoebius-base-{cpu,cuda}-{amd64,arm64}` tags from the rendered recipe, this row states that the rendered recipe is not the published one. `LTD-HELPER-001` remains visible until Phase 10. |
| `Pass criterion` | `qualified-gate-pass` — every row succeeds in one complete qualified run for the exact current source, and `accept` records it. |

## Doctrine adopted

- [`substrate_doctrine.md` §1 — the substrate is a fact about the host](../documents/engineering/substrate_doctrine.md#1-the-substrate-is-a-fact-about-the-host-not-a-knob) — no authored substrate reaches the spec.
- [`substrate_doctrine.md` §2 — detection as a pure classification](../documents/engineering/substrate_doctrine.md#2-detection-a-pure-classification-over-three-reads) — `classify` over three reads returns `Detected`.
- [`substrate_doctrine.md` §8 — the node inventory](../documents/engineering/substrate_doctrine.md#8-the-node-inventory-the-single-owner-of-hosts-capacity-and-taints) — taints have one owner.
- [`cluster_topology_doctrine.md` §4 — a cluster is a fold over its nodes](../documents/engineering/cluster_topology_doctrine.md#4-topology-a-cluster-is-a-fold-over-its-nodes-and-cardinality-is-by-construction) — the payload-bearing quorum fixes cardinality by construction.
- [`image_build_doctrine.md` §2 — the single distribution rule](../documents/engineering/image_build_doctrine.md#2-the-single-distribution-rule-bake-the-binaries-build-the-amoebius-image-pull-only-in-cluster) — the recipe bakes binaries and the cluster only pulls.
- [`image_build_doctrine.md` §2.1 — a published tag is a cache warm-up](../documents/engineering/image_build_doctrine.md#21-a-published-tag-is-a-cache-warm-up-and-its-name-is-the-content-address) — the reason the rebuild prompt applies until the tag is a content address.
- [`gate_runner_doctrine.md` §2 — the gate-specification vocabulary](../documents/engineering/gate_runner_doctrine.md#2-the-gate-specification-vocabulary) — the `BinaryFact` this phase carries and the hardware token it refuses.
- [`testing_doctrine.md` §9 — derivation](../documents/engineering/testing_doctrine.md#9-derivation-generated-enumeration-authored-expectation) — the example corpus rule.

## Sprints

## Sprint 5.1: Payload-bearing Rke2Quorum, taints, and DuplicateHostId ✅

**Status**: Done
**Implementation**: `src/capacity-topology/Amoebius/Topology/Rke2.hs`, `src/capacity-topology/Amoebius/Placement/Taints.hs`, and `src/dsl-spine/Amoebius/Dsl/Lower.hs`
**Blocked by**: [Phase 4](phase_04_witness_manifests_capacity_storage.md) gate pass
**Independent Validation**: `Rke2Quorum` carries its server hosts as payload in `Three` and `Five` arms, so `rke2_two_servers` is a compile-negative twin of the accepted three-server value. A topology naming one host twice is refused at lowering as `DuplicateHostId` with the distinct-id twin accepted. A tainted host receives no placement, and a topology whose only host is tainted is refused at provision as `TaintedOnlyHost`.
**Oracle**: `test/oracle/dsl/DslSubstrates.hs` states the node roles, host identities, and taint-respecting placement per example from literals.
**Legacy IDs**: `LTD-DSL-004` — duplicated vocabularies, substrate-enum share
**Docs to update**: `documents/engineering/cluster_topology_doctrine.md`

### Objective

Make the rke2 quorum and its taints representable only in their legal cardinalities.

### Deliverables

- `TopologySpec` extended with `Rke2Topology Rke2Quorum [AgentSpec]`; `Rke2Quorum` with payload-bearing `Three` and `Five` arms.
- `Taint` in the node inventory and `place` refusing a tainted host.
- `DuplicateHostId` and `TaintedOnlyHost` as typed refusals at their stages.

### Validation

Lower and provision the rke2 example and the taint pair; compare the roles and placement with the oracle;
require each twin to fail at its named locus.

### Remaining Work

Qualify the quorum, duplicate-host, and taint controls in the current gate, including the legacy pairs.

## Sprint 5.2: Detected and lanes on nodes ✅

**Status**: Done
**Implementation**: `src/capacity-topology/Amoebius/Substrate/Classify.hs`, `src/capacity-topology/Amoebius/Topology/Lanes.hs`, `src/vocabulary/Amoebius/Vocabulary.hs`, `src/vocabulary/Amoebius/Vocabulary/Frame.hs`, `src/Amoebius/Host/Frame.hs`, and `src/Amoebius/Host/Substrate.hs`
**Blocked by**: Sprint 5.1
**Independent Validation**: `classify` is a pure function of three reads and returns either the `Detected` value of Phase 3's vocabulary or its typed `HostRefusal`; every node row on the wire carries the lane `lanesOf` derives from it. A `classify` that constructs `Detected` outside the vocabulary is a compile-negative twin. The Apple example lowers to lane `linux-cpu/arm64` and is not fake-applied.
**Oracle**: `test/oracle/dsl/DslSubstrates.hs` states the `(os, arch, gpu)` reads and expected lane per node from literals.
**Legacy IDs**: `LTD-DSL-004` — duplicated vocabularies, substrate-enum share
**Docs to update**: `documents/engineering/substrate_doctrine.md`

### Objective

Make the detected substrate, not an authored label, the source of every lane on the wire.

### Deliverables

- `classify :: Reads -> Either HostRefusal Detected` over the fake-supplied reads.
- One private `SubstrateProfile` catalog for required architecture, lane offers, and Linux frame; lowering and host policy project it.
- `laneLabels` rendering the derived lane onto each node object.
- The `apple-lima-rke2-arm64` example as a decode-and-lower-only positive.

### Validation

Classify each example's fake reads and compare the lane labels with the oracle; require the outside
constructor to fail at the type.

### Remaining Work

Qualify supplied-read classification, the profile and frame catalog, derived lanes, and the opaque
construction boundaries. The Apple example stops at lowering and recipe rendering.

## Sprint 5.3: The image recipe rendered from the spec ✅

**Status**: Done
**Implementation**: `src/Amoebius/Image/Recipe.hs`, `src/Amoebius/Image/Bake.hs`, `src/Amoebius/Image/BaseChannel.hs`, and `src/Amoebius/Image/BuildArgv.hs`
**Blocked by**: Sprint 5.2
**Independent Validation**: `renderRecipe` produces the ordered `ImageRecipe` steps and the bake catalog from the spec's substrate and lane set, equal to the oracle's rows for each example; the Apple example selects the arm64 tag. A recipe carrying a step for a lane no node requires is refused as `UnrequiredLaneStep`. A mutant that drops a step is killed at the recipe digest.
**Oracle**: `test/oracle/dsl/DslRecipe.hs` states the ordered recipe steps, catalog entries, Dockerfile requirements, and unrequired-lane refusals from literals.
**Legacy IDs**: none
**Docs to update**: `documents/engineering/image_build_doctrine.md`

### Objective

Render the image recipe and the bake catalog from the specification so that the recipe cannot drift from the
substrates the corpus names.

### Deliverables

- `ImageRecipe` as closed step data rendered by `renderRecipe`.
- The bake catalog projected from the recipe beneath `.build/**`; no authored catalog remains.
- `image-build-arguments.tsv` emitted by the shipped compiler from the same pure generator that forms native build invocations; it binds no engine and runs no build.
- Private base-channel and resolution factories, exact resource-field observations, and supplied architecture-mismatch refusals.
- `UnrequiredLaneStep` as a typed refusal.

### Validation

Render the recipe for each example and compare with the oracle; require the unrequired step to be refused at
its tag. The four `amoebius-base-{cpu,cuda}-{amd64,arm64}` tags require a human rebuild and repush before
consumption, after `DSL_BARRIER` and at the Phase-16 publication boundary. No image build, rebuild,
publication, engine, or particular hardware is a prerequisite for this phase's `accept`. Its `Residue` row
states that the rendered recipe is not the published one.

### Remaining Work

Qualify the recipe, catalog, base-channel, and native argument outputs against the independent oracle.
The legacy pairs cover an unrequired lane, a digest-bearing channel, and a requested architecture that
differs from the supplied observation. Image execution and publication remain explicit residue.

## Sprint 5.4: The Phase 5 gate specification ✅

**Status**: Done
**Implementation**: `src/gate-spec/Amoebius/Validation/GateSpec/Registry.hs` and `amoebius.cabal`
**Blocked by**: Sprint 5.3
**Independent Validation**: The compiled specification equals the fenced block above; `verifySpec` accepts it; the corpus module contains the Phase-4 corpus; the substrate token is `HardwareFree` and a catalog member in its place is refused before the barrier receipt exists.
**Oracle**: `test/oracle/runner/Main.hs` judges the generic smart-constructor and package-graph controls from literals; `Amoebius.Doc.Governance.checkGateSpecBlocks` checks the documentation block against the compiled contract. Native actual-package `verifySpec` is a component diagnostic, not a phase pass.
**Legacy IDs**: none
**Docs to update**: `DEVELOPMENT_PLAN/README.md` only through `accept`

### Objective

Author the specification the runner executes for this phase.

### Deliverables

- The Phase 5 `GateSpec` with its `BinaryFact`, the recipe output, and the nine subjects.
- The `substrates-suite` stanza writing the lane and recipe bytes the oracle judges.

### Validation

Run `accept --phase 05`, which must find every row green and record exactly one phase's patch; a red
run is reworked per [the failure-driven iteration slice](../documents/engineering/testing_failure_iteration.md#15-failure-driven-iteration)
until `diagnose` reports `ready-for-gate`.

### Remaining Work

Run one complete acceptance on the current verifier after reproducing Phase 4. The binary challenge must
carry the nonce and moved taint through all declared outputs and produce matching compile and fake-apply
digests.

## Documentation Requirements

**Engineering docs to update (after the complete gate passes, never before):**

- `documents/engineering/substrate_doctrine.md` — only if the detection reads or the lane derivation change.
- `documents/engineering/cluster_topology_doctrine.md` — only if the quorum arms or the taint model change.
- `documents/engineering/image_build_doctrine.md` — only if the recipe steps or the bake catalog projection change.

**Cross-references to add:**

- Phase 4 predecessor gate pass, Phase 6 consumer links, and the Phase 16 publication owner.

## Related Documents

- [Development-plan tracker](README.md)
- [Phase 4](phase_04_witness_manifests_capacity_storage.md) — the predecessor
- [Phase 6](phase_06_extension_admission_attested_scope.md) — the next slice over the same corpus
- [Phase 9](phase_09_dsl_barrier.md) — re-runs this corpus through the shipped binary
- [Phase 16 base image registry](phase_16_base_image_registry.md) — publishes the images the recipe describes
- [Reader-facing legacy register](legacy_tracking_for_deletion.md)
- [Substrate doctrine](../documents/engineering/substrate_doctrine.md)
- [Cluster topology doctrine](../documents/engineering/cluster_topology_doctrine.md)
- [Image build doctrine](../documents/engineering/image_build_doctrine.md)
- [Gate-runner doctrine](../documents/engineering/gate_runner_doctrine.md)
