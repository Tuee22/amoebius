# Phase 2: Repository layout conformance and source closure

> **Purpose**: Specify the Haskell capability that classifies every tracked path: behavioural source is `.hs` outside `pb/**`, the admitted non-Haskell set is exactly six files, the bounded bootstrap is admitted through a deny-by-default grammar, and every generated foreign product is absent from the tracked tree.
> **Read this if**: Phase 2 is next in the queue, or a later phase depends on what its gate establishes.

Phase 2 moves the layout classifier out of the validator and into the product. `amoebius layout-report`
classifies every tracked path, and the independent oracle compares the report with the layout rule it restates
from literals. Its predecessor is [Phase 1](phase_01_toolchain_spike.md).

<details>
<summary>Link-graph metadata</summary>

**Status**: Authoritative source
**Supersedes**: N/A
**Referenced by**: DEVELOPMENT_PLAN/README.md, DEVELOPMENT_PLAN/development_plan_gate_integrity.md, DEVELOPMENT_PLAN/overview.md, DEVELOPMENT_PLAN/phase_00_documentation_suite.md, DEVELOPMENT_PLAN/phase_01_toolchain_spike.md, DEVELOPMENT_PLAN/phase_03_typed_spine.md, DEVELOPMENT_PLAN/phase_10_host_assert_cli.md, documents/engineering/gate_runner_doctrine.md, documents/engineering/jit_artifact_doctrine.md, documents/engineering/substrate_doctrine.md, documents/engineering/validation_frame_doctrine.md
**Generated sections**: none

</details>

## Contents

- [Phase Status](#phase-status)
- [Phase Summary](#phase-summary)
- [Gate integrity](#gate-integrity)
- [Doctrine adopted](#doctrine-adopted)
- [Sprints](#sprints)
- [Sprint 2.1: `test/**` is Haskell modules only](#sprint-21-test-is-haskell-modules-only-)
- [Sprint 2.2: The package-only roots become cabal stanzas](#sprint-22-the-package-only-roots-become-cabal-stanzas-)
- [Sprint 2.3: Tracked foreign roots enter typed ownership](#sprint-23-tracked-foreign-roots-enter-typed-ownership-)
- [Sprint 2.4: Every authored name loses its phase ordinal](#sprint-24-every-authored-name-loses-its-phase-ordinal-)
- [Sprint 2.5: Ignore policy from the closed roots](#sprint-25-ignore-policy-from-the-closed-roots-)
- [Sprint 2.6: The layout report, the bounded bootstrap, and the six-file admitted set](#sprint-26-the-layout-report-the-bounded-bootstrap-and-the-six-file-admitted-set-)
- [Documentation Requirements](#documentation-requirements)
- [Related Documents](#related-documents)

## Phase Status

✅ Done.
**Receipt**: ae06539367b9ee28b18b5da1fc12103536178987c8cc70f85656e4675aa56f5a

**Reset note — DL-0045.** The receipt-bearing reset that
[DL-0045](../documents/decision_log.md#dl-0045--phase-0-reopens-for-iteration-custody-and-phase-1-owns-the-bounded-cold-matrix)
names moves the frontier to Phase 0 and blocks this phase until Phases 0 and 1 pass again.

**Predecessor checkpoint on 2026-10-28 — DL-0042.** The repaired Phase-0 replay and the
separate complete Phase-1 preview and acceptance had finished. That numerical reproduction issued
Phase-1 receipt `f553c8e9abcc4b3f8e8d6d303c4bfe496309a13a9e8a5315fa2b51896769aa9c` at
2026-10-28 22:04:20.921435 UTC. Current predecessor evidence belongs to the verifier-owned
[status projection](phase_01_toolchain_spike.md#phase-status).
[DL-0042](../documents/decision_log.md#dl-0042--qualified-image-and-completion-custody-retires-runner-authority)
retains the qualified runner boundary and every inherited guard. Source changes made for this phase require
fresh numerical predecessor replay before its complete acceptance. The earlier
interrupted Phase-2 previews and component observations supply no current phase pass.

The native layout component baseline on 2026-10-28 returned 1,437 unique independent judgments and
revealed three failures: the unavailable static-text boundary, its absent full-payload expectation, and the
external-method inventory's three additional contracts. The complete layout oracle now has separate
source-tree inventories and challenged completion frames. Nineteen focused transport checks preserved
every original judgment and its known red result. A separately parsed complete-module reference matched
all 2,774 static-text observations across that retained baseline's 898 Haskell modules.

The repaired native capture and independent oracle pass 170 focused checks. An earlier supplied-AST
compatibility oracle passed 151 checks across native, shared helpful and unhelpful locations, and 38
opaque-surface checks bind a successful getter client and eleven exact compiler refusals to the suite
image and actual layout unit in its build plan. Those checks cover exact
input bytes and modes, structural occurrence identities, complete query/dependency traces, repeated
origins, shadowing, aliases, cycles, malformed syntax, invalid UTF-8, the configured position-pragma refusal,
empty and incomplete inventories, extra files, symlinks, and actual mode/byte/add/remove/link edits between
observation and closing acquisition. A matching control uses the same closing path. The external-method
expectation now names the three additional `Show` contracts explicitly. A decoder correction admits only the two declared static-text example projection kinds while retaining
reserved-record and ordering refusals; fourteen checks cover actual report decoding, malformed pairs and
a lossless retained encoding. Source observations record paths, modes, byte lengths and content digests,
while producer and oracle compare actual bytes; the complete diagnostic shrinks from 9,052,752 to 611,058
bytes without losing its query traces or recorded observations.

A subsequent source-bound native component returned 1,808 green independent judgments over its
906-module Haskell inventory. Follow-up observations bound all seven actual process returns, three
challenged completion frames, the independently declared namespaces, unchanged source and both actual
executable images. Changing the recorded report outcome produced exactly `finding-set` red while
retaining all ordinary rows and the complete red frame; restoring it returned every judgment to green.
These observations precede the transport repair below and supply no current phase pass.

The shipped-binary follow-up then refused `SourceByteLimit`: the complete graph report was
154,483,478 bytes, above the runner's unchanged 16 MiB artifact read. Large graph and static-text
observation groups now use lossless field-table, gzip and base64 row blocks. Path classification and
findings remain visible. The independent `test/oracle/layout/ReportTransport.hs` reader reconstructs
every ordered row before the existing semantic checks; counts, complete bytes and their digest must
agree, and malformed, nested, trailing and oversized blocks refuse. Packing supplies no source
authority and removes no graph or query observation. Thirty transport checks cover exact reconstruction
of the retained native report, the packing threshold and its one-byte-over twin, malformed tables and
streams, and the exact 512 MiB inflated limit and its one-byte-over twin.

Fresh source-bound integration of the packed representation returned 1,809 green independent judgments
over 907 Haskell modules. Twelve independent observation checks bind the complete ledger, both
namespaces, all seven actual process returns, three challenged frames, unchanged source and both actual
executable images. The main and syntax reports are respectively 11,228,000 and 11,226,426 bytes.
The shipped binary's three foreign-path challenges then completed with their required refusals and
recovered nonces, unchanged source and unchanged product bytes; all three reports fit the unchanged
16 MiB read. The separate gate profile returned all 1,815 judgments green. Removing only the required
Python finding made exactly `binary.python.finding` red while retaining every ordinary row and the
complete red frame. Exact restoration returned all 1,815 judgments to green with the same complete
prefix digest. All six independent binary-profile checks passed, including actual product and oracle
byte stability.

An independent review then found that a short field table could repeat one large dictionary field and
allocate beyond the reconstructed-report limit before the postimage check. The reader now charges each
field's strict UTF-8 byte length, every tab and every newline against the remaining declared byte count
before joining a row; that count is already bounded by the report's remaining 512 MiB allowance. Sixteen
focused controls pass under a 64 MiB heap limit, including a one-MiB field referenced 1,024 times, cumulative
rows and blocks, multibyte characters, exact boundaries and malformed-index guards. The captured earlier
reader exhausts that same heap before returning its first judgment. The repaired reader also passes all
twenty-eight retained format controls, including exact reconstruction of the 154,483,478-byte native report.

The changed production-subject matrix, all seven owning legacy qualifications in the numerical gate,
fresh numerical predecessor replay, and one complete Phase-2 acceptance remain
required. These component observations mint no phase evidence and change no status.

The subsequent complete native preview returned failure. Its mutation ratio met the threshold at
25 kills among 35 viable mutants, with five compiler-refused mutants, but none of the six sampled
Lexical mutants was killed. The Mutants, Qualification and Pass criterion rows were red; the other
fifteen rows were green. Export also refused because at least one complete evidence record exceeded
the existing 16 MiB bound. The preview cleaned its owned tree, so the oversized member, its byte count
and the internal per-mutant completion joins are not retained by its terminal summary. This failed run
issued no receipt. That failure prompted repairs to independent local-group ordering, complete
observation of individual case refusals, and lossless evidence capacity. The later component observations
below do not replace a fresh complete acceptance.

The expanded supplied-AST component now passes 205 independent judgments over 33 cases in the same
three span modes, preserving its earlier semantic checks and adding explicit case outcomes and ordered
empty-local-group facts and literal expectations for current-module-qualified declaration keys.
Individual graph, static-text, ignore-policy and report refusals now retain
explicit outcomes while the producer continues its remaining controls; independent success still requires
the complete successful payload. The oracle separately declares all 77 fixture graph calls in order.
The native targets build successfully. A separate retained-encoding diagnostic recovered all fourteen selected
historical fields byte-for-byte, passed twelve threshold and Unicode vectors, and rejected thirty-seven
malformed encodings. Base64 retains the two historical native envelopes' exact gzip bytes while reducing
their combined representation by 4,417,620 bytes. Large legacy and matrix-control native-run snapshots use
the same lossless encoding. These observations do not establish the next Phase-2 archive's size or its
mutation results; the unchanged per-record limit and complete fresh gate remain mandatory.

A serial diagnostic of the subsequent sampled Lexical changes completed all 202 then-current judgments
for every compiling row: three changed subjects produced red judgments and two completed green. A sixth
row exposed a generic mutator defect: field drop had selected a list-comprehension `let` qualifier and the
compiler refused the following line. Eligibility now requires assignment immediately after the field
identifier; exact compiler-refusal attribution remains unchanged. The fixed five operators, six subjects,
eight-per-module sampling, forty-row cap and mutation threshold remain intact. The repaired inventory
requires fresh sampling and complete gate qualification; those earlier diagnostics supply neither.

Fresh sampling exposed a native graph API gap: structural-query failures could escape before callers
recorded their observations. The product boundary now forces its complete result inside a synchronous
refusal boundary, retains the actual error with an unavailable graph result, and performs its normal
closing source acquisition. A private refused state keeps the unavailable finding even when the two
physical acquisitions agree; asynchronous interruption propagates. The repaired native targets build,
and seven actual-source checks distinguish list qualifiers from real record fields. The fresh native
control on 2026-10-29 passed all 1,865 independent judgments and twelve custody and protocol checks:
complete full/gate inventories, seven actual native runs, three challenged oracle responses, source-copy
closure and executable readbacks. The actual sampled structural-field mutation subsequently produced a
complete red ledger over the same 1,865 judgments. Twenty-seven checks bind that changed source and
executable to both complete native protocols; thirty-seven further checks retain the actual query error,
unavailable result and closing acquisitions across both unchanged controls and five physical edits,
without fabricated graph facts. These are component observations, not a qualified matrix kill or phase
pass; current numerical predecessor reproduction and one complete fresh acceptance
remain required.

**Resumed checkpoint on 2026-11-04.** The native product, verifier and toolchain diagnostic targets
build with GHC 9.12.4. Put its installed tool directory first on PATH as well as selecting the compiler
explicitly: the first replay refused because the compiler wrapper was paired with ambient `ghc-pkg`
9.14.1. Its verifier-issued revocation markers remain immutable. The earlier handoff's disposable
scratch notes are absent; its interrupted Phase-1 run supplies no current phase pass.

The corrected complete replay issued Phase-0 receipt
`6d4101d70afadc87b0cd6bf0002bf721aff09e29fde211210939c19a1e607c8c` at
2026-11-04 21:29:41.905091142 UTC: all eighteen gate categories, 1,120 ordinary oracle judgments and
549 qualification judgments were green. The verifier refreshed the receipt field in
[Phase 0](phase_00_documentation_suite.md#phase-status). Its separate complete predecessor
re-derivation then admitted Phase 1, whose three owning qualifications returned 32 green judgments.
Phase 1's unmodified matrix control nevertheless refused because the cached `supernova-0.0.3`
archive was absent; its offline shipped-product build then refused an unavailable
`typed-process-0.2.13.0` input. The replay exited 1, issued no Phase-1 pass and retained the
verifier's revocation records. The forty-row mutation matrix was not admitted.

The upstream archive, product dependencies and the three native units needed by the isolated
`proto-lens-protoc` build (`ghc-paths-0.1.0.12`, `ghc-source-gen-0.4.7.0` and
`proto-lens-runtime-0.7.0.8`) are now restored. A fresh complete toolchain component produced the
two generated Haskell modules and passed all 135 independent judgments, with a complete all-green
response and empty stderr. The three pinned fork-dependency units also remain registered uniquely.
These component observations mint no phase evidence and change no status.

**Compiler JSON transport checkpoint on 2026-11-05.** The subsequent complete ordered replay passed
both predecessors. It refreshed Phase 0 with receipt
`d3b02b0cc1e9babfa6cd990828a6ad8414f78cb0bc48fe43eb5e6049e3dbc86b` and issued
Phase-1 receipt `064fc47af5af47e825ae858c2c3553f0c8e6b0cafbfc7e17ad2e6bf82bf144b6` at
2026-11-05 02:55:22.655307111 UTC. At that source, Phase 1 passed all eighteen gate categories and
139 ordinary oracle judgments; its complete forty-row matrix killed 35 of 39 viable mutants, with
one exact compiler refusal and a kill for every named subject. The verifier published both immutable
bundles and refreshed their receipt fields. Earlier revocation records remain historical evidence.

A Phase-2 preview then re-derived both complete predecessor gates before reaching its owning
qualifications. Whole-source graph discovery refused because the planned Pulsar client's exact
`crc32c-0.2.2` unit was not registered. The preview was interrupted after that observed failure and
supplies no complete gate result or receipt. Restoring the exact planned unit exposed a separate
cold-build refusal: the whole graph left the intentionally illegal `CheckedExtensionSource` call
opaque. A fresh-source qualification reproduced that result with twelve green judgments and
`source-graph.discovery` red. The actual compiler still refused the call with diagnostic 1928 at
the expected path and position, but a fresh-copy process trace showed Cabal writing its stale-index
advisory before that JSON diagnostic. Strict parsing of the complete mixed stderr correctly refused it.

The product's compile-negative carrier and the independent layout compiler checks now use
`cabal exec -v0`, preserving `--jobs=1` and `ghc -j1`. They still parse every stderr byte; no banner
filter or permissive diagnostic parser was added. Separate cold controls observed 133 advisory bytes
at normal verbosity and empty stderr with the quiet carrier. The quiet compiler control retained
exactly the expected GHC-9.12.4 diagnostic 1928, source path and position. The rebuilt native targets
pass all 38 independent static-text surface checks. A distinct untraced qualification built a fresh
source copy, resolved the whole graph, passed all thirteen independent source-graph judgments and
its source/image/native-return checks, and removed the copied source. The diagnostic command
qualified that binding but exited 1 because the other uncollected legacy bindings remained unavailable.
These are component observations only. The changed product and oracle source requires fresh
numerical predecessor reproduction before this phase's complete acceptance.

**Complete preview checkpoint on 2026-11-06.** The fresh ordered replay at the quiet-carrier source
passed both predecessors, refreshing Phase 0 with receipt
`6f150582a9e188466cf12bd40b6885aad98312ae9c395131c5db34d13239f7f1` and Phase 1 with
`e44f4870e94e19548dda33c6050f4c0d141ae52e10171c88022164e9d9b76f59`. The subsequent complete
Phase-2 preview re-derived both predecessor gates before admitting its own work. Its seven owning
qualifications returned 65 green judgments. The complete forty-row matrix returned 34 qualified kills
among forty viable mutants, no stillborn mutants, and a kill for every named subject. All eighteen
candidate categories were green, including the independent clean-suite oracle, source and executable
closure, challenge, cleanup and residue checks.

The preview nevertheless failed: its `candidate.tsv` was 114,117,283 bytes, above the unchanged
16 MiB per-record archive limit. It issued no receipt and did not admit acceptance. The verifier's
complete terminal verdict and forty-row kill table are retained in ignored diagnostic output; its
owned source tree was removed by normal cleanup. The archive representation requires another
lossless capacity repair. Every actual native return, complete oracle frame and source/image join
must remain recoverable; neither dropping observations nor increasing the archive limit qualifies.
These candidate observations supply no phase pass.

The repaired native representation now interns complete tuple fragments rather than alphanumeric
runs, preserving its existing recoverable `interned-gzip-utf8-base64.v2` table schema. The independent
layout oracle's large diagnostics retain an uncompressed `interned-utf8.v3` tuple dictionary so that
the outer native dictionary can share their common fragments across changed subjects. Every ordered
finding and observation remains present; neither codec supplies a semantic expectation.

Four retained native fields recover byte-for-byte. Their combined repeated-envelope diagnostic
shrinks from 1,833,733 to 397,057 bytes. A separate codec stress test varied one captured digest across
forty synthetic fields derived from those four inputs; all forty fields and both combined envelopes
recover exactly. The envelopes occupy 3,794,790 bytes together. All nine threshold and Unicode
vectors and fourteen selected archived observations also recover exactly. These are encoding
diagnostics, not forty new native executions, qualified mutants, or a complete candidate archive.
The repaired verifier and layout oracle build successfully, the kernel remains exactly 3,353 lines,
and documentation checking returns zero findings. The actual next candidate must still fit every
unchanged archive bound.

**Complete preview checkpoint on 2026-11-08.** Fresh predecessor replays passed and the subsequent
preview re-derived both gates before executing Phase 2. All eighteen candidate categories were green;
the seven owning qualifications had 65 green judgments, and the forty-row matrix had 34 kills among
40 viable mutants, no stillborn mutants, and a kill for every named subject. Nevertheless the preview
failed `ARCHIVE-RECORD-OVERSIZED`: `candidate.tsv` was 36,803,670 bytes and `oracle-ledger.tsv`
was 17,113,087 bytes, each above the unchanged 16 MiB per-record bound. No Phase 2 receipt was
issued. The complete verdict and captured candidate are retained in ignored diagnostic output.
The candidate's completion-context observation and native call and image evidence dominate its size;
the encoding needs further lossless repair and another complete ordered validation, not a status change.

The follow-up representation interns a second layer of repeated escaped fields in large native
diagnostics. The clean completion transcript is encoded in the candidate and restored exactly for
archival; large ledger values are encoded individually, preserving readable row identities and
verdicts. Against the captured preview, the completion-context field round-trips from 17,656,938
characters to 506,393 encoded characters. The retained call and image dictionaries round-trip with
their encoded sizes reduced from 5,172,501 and 10,891,421 bytes to 3,211,544 and 8,023,712 bytes.
The 17,113,087-byte clean ledger recovers byte-for-byte from its 2,301,755-byte encoded form.
These are component diagnostics on retained observations, not a new gate or archive verdict; the
actual regenerated candidate and every archive member must still pass the fixed limit.

Repeat complete numerical predecessor reproduction at this repaired source with matching native
tools and restored software inputs, then run this phase's complete fresh
acceptance.
Every gate category, the full forty-mutant matrix, complete viable-mutant observations and each named
subject kill remain required. Preserve the per-record archive bounds, independent oracles, source
closure and per-build serial compiler execution. All seven owning legacy bindings remain open. After actual
acceptance, reconcile all six Remaining Work sections and those bindings before proceeding to Phase 3.
Continue numerically through hardware-free work; stop at the first phase requiring a specific
hardware substrate.

The contract is reopened under [§N](development_plan_phase_model.md#n-reopening-and-amending-a-phase) by
[DL-0008](../documents/decision_log.md#dl-0008--plan-re-sequence-into-a-vertical-slice): the subject moves
from the validator into product code and absorbs the source queries of the retired tool-generation phase.
Under §N step 3, every generation-1 receipt for this phase was incompatible with certification generation 2 and
supplied no authority. Earlier verifier runs recorded receipts and immutable observations beneath
`validation-records/`, including replays after
[DL-0022](../documents/decision_log.md#dl-0022--phase-2-accepted-its-owed-by-paragraphs-become-observed-implementations)
re-mooded the paragraphs that had named this phase as owing. A subsequent audit found the missing
inherited legacy analyzer/evidence join. The verifier revoked the selected receipts and reopened the
documentation gate; that reset checkpoint required fresh numerical qualification of this phase.

The historical layout runs remain bounded source and mutation observations. They do not establish a
current complete gate pass or discharge the inherited legacy obligations.

The independent oracle requires all 297 external class-method contracts, including the exact
`NFData Detected` and `NFData SubstrateProfile` contracts from `Control.DeepSeq` and the three
`Show` contracts for `RetainedPlanBytes`, `NativeStopped` and `NativeJournalUnclosed` in the retained
runner core. Their method is `show`, their provider is `Prelude` from `base`, and their import is implicit. Per-contract interface,
package, import, and source-membership checks remain mandatory, with no uncontracted method admitted.
Later closure changes require fresh replay under
[§N](development_plan_phase_model.md#n-reopening-and-amending-a-phase).

## Phase Summary

Phase 2 closes the tracked source boundary. `Amoebius.Layout.Classify` assigns every tracked path exactly one
class from the closed rule in the repository-layout doctrine; `Amoebius.Layout.PbGrammar` admits the bounded
bootstrap through a deny-by-default syntax, import, call, and effect graph; `amoebius layout-report` prints the
classification for the oracle to judge. No Markdown row, count, or tracker status is an input to any of them.

The static-text observation owns complete physical source acquisition beneath the selected root, using
the closed state/Git/archive exclusions already used by the source-snapshot boundary. The producer parses
the captured strict UTF-8 Haskell bytes, retains every demanded occurrence, structural path, raw span,
lookup, literal origin and issue, forces those observations, and reacquires every protected byte and mode.
Only a complete manifest, a nonempty Haskell inventory and equal native acquisitions close the capture
state. The skipped, incomplete or changed boundary retains an unavailable finding; an observed syntax or
encoding refusal remains a finding. Serialized diagnostics supply observations only. The separate oracle
reopens the physical tree and independently parses complete modules to derive the expected relations and
query traces. Its scope is native syntax and compatibility-query facts; type checking, Haskell evaluation,
continuous filesystem monitoring and arbitrary runtime effects remain outside this claim.

The admitted non-Haskell tracked **metadata** set is exactly six files, named by class rather than by name:
the package description and the project description, the two ignore files, the licence text, and one
packaging-metadata file. Markdown is excluded from that count, and `pb/__main__.py` is the separately admitted
bounded bootstrap. Accepted bundles and red-replay void markers under the exact `validation-records/**` archive grammar are a
separate non-source class. A seventh metadata file or an unexpected archive file is a refusal, whatever its
extension or claimed role ([DL-0018](../documents/decision_log.md#dl-0018--plan-claims-follow-the-keyless-gates-observed-scope),
[DL-0019](../documents/decision_log.md#dl-0019--red-replay-leaves-an-immutable-revocation-record)).

This phase absorbs the source queries the retired tool-generation phase owned: the tool root, the Pulumi
program root, and the non-Haskell test inputs are refused here as paired negatives. Dhall, Proto, and UI roots
are classified to their owners — Phase 3 for Dhall and Proto, Phase 8 for the UI language share, and Phase 32 for the UI generated-artifact share — and reported as owed, never admitted.

**Phase scope:** One cohesive claim — the shipped binary's layout report classifies every tracked path against the closed rule, the admitted non-Haskell metadata set is exactly six files plus the exact accepted historical-evidence class, every Phase-2 source query is zero, and a compiler-backed graph resolves Haskell imports, calls, control flow, potential effects, content roles, provenance, dynamic loads, sinks, and consumers across the complete source inventory. Product behaviour and host effects remain with their later owners.
**Substrate:** `none`
**Lane:** `none`
**Register:** 2
**Depends on:** [Phase 1](phase_01_toolchain_spike.md)
**Forward-deferred:** Dhall and Proto declarations rendered from Haskell — [Phase 3](phase_03_typed_spine.md) `typed_spine` / `LTD-SRC-002`, `LTD-SRC-003`; UI language share — [Phase 8](phase_08_ui_program_language_binding.md) `ui_program_language_binding` / `LTD-SRC-004`; UI generated-artifact share — [Phase 32](phase_32_ui_program_release.md) `ui_program_release` / `LTD-UI-001`
**Gate:** `pb validate phase 02`; see [Gate integrity](#gate-integrity).

### Gate specification

```gate-spec
capability: repository_layout_conformance
role: ordinary
claim: The shipped layout-report classifies every present source path, enforces the six admitted metadata paths and bounded bootstrap bytes, and resolves the compiler-backed whole-source graph. Complete stable native source bytes and modes bind its static-text observations to one parsed forest; an independent full-module reference judges structural identities and complete query traces, supplied-AST compatibility and opaque compiler clients. Planted foreign inputs and typed legacy ownership are independently judged. Archive custody remains verifier-owned; runtime evaluation and hardware remain outside the claim.
subjects: Amoebius.Layout.Classify, Amoebius.Layout.PackageMap, Amoebius.Layout.PbGrammar, Amoebius.Layout.Report, Amoebius.Layout.SourceGraph, Amoebius.Internal.SourceText.Lexical
suite: layout-suite
oracle: oracle-layout
positive: case:positive.bootstrap | input=pb/__main__.py | expected=admitted
positive: case:six-metadata-files | input=six metadata paths | expected=six classes
positive: case:positive.archive | input=accepted bundle path | expected=historical-evidence
positive: case:graph-qualified | input=whole source inventory | expected=resolved
positive: static-text.discovery | input=shipped native text corpus | expected=complete independent inventory
positive: static-text.closing-control.findings | input=stable native source | expected=no finding
positive: lexical.discovery | input=supplied whole AST corpus | expected=complete independent inventory
positive: opaque.getters.compiler | input=client of built layout unit | expected=exact compiler success
negative: case:negative.python | input=src/example.py | tag=NonHaskellSource | stage=classify
negative: case:negative.dhall | input=dhall/example.dhall | tag=ForeignSourceOwed | stage=classify
negative: case:negative.pulumi | input=pulumi/Pulumi.yaml | tag=TrackedPulumiProgram | stage=classify
negative: case:negative.test-table | input=test/layout/expected.tsv | tag=NonHaskellTestInput | stage=classify
negative: case:negative.ignore-root | input=ui/output | tag=RetiredIgnoreRoot | stage=classify
negative: case:negative.ordinal | input=src/Amoebius/Phase42Runtime.hs | tag=OrdinalRuntimeIdentity | stage=classify
negative: case:graph.ambiguous-import | input=ambiguous import fixture | tag=AmbiguousSourceImport | stage=graph
negative: case:graph.module-path-mismatch | input=misdeclared module fixture | tag=ModuleDeclarationPathMismatch | stage=graph
negative: static-text.closing-bytes.findings | input=bytes changed before closing read | tag=StaticTextSourceChanged | stage=capture
negative: static-text.closing-mode.findings | input=mode changed before closing read | tag=StaticTextSourceChanged | stage=capture
negative: static-text.manifest-empty.findings | input=omitted native source | tag=StaticTextSourceInventoryMismatch | stage=capture
negative: static-text.source-symlink.findings | input=symlink native input | tag=StaticTextCaptureUnavailable | stage=capture
negative: static-text.invalid-utf8.findings | input=invalid UTF-8 source | tag=HaskellSourceEncodingInvalid | stage=parse
negative: opaque.result-constructor.compiler | input=forged diagnostic carrier | tag=ConstructorNotExported | stage=compile
negative: opaque.result-read.compiler | input=decoded diagnostic carrier | tag=NoReadInstance | stage=compile
negative: opaque.result-generic.compiler | input=generic diagnostic carrier | tag=NoGenericInstance | stage=compile
mutants: stages=Amoebius.Layout.Classify,Amoebius.Layout.PackageMap,Amoebius.Layout.PbGrammar,Amoebius.Layout.Report,Amoebius.Layout.SourceGraph,Amoebius.Internal.SourceText.Lexical per-module=8 cap=40 kill-ratio=3/5 artefacts=Amoebius.Layout.Classify:path:,Amoebius.Layout.Classify:test-source.,Amoebius.Layout.Classify:tool-source.,Amoebius.Layout.Classify:pulumi-source.,Amoebius.Layout.Classify:runtime-identity.,Amoebius.Layout.Classify:ignore-context.,Amoebius.Layout.Classify:path-set,Amoebius.Layout.Classify:finding-set,Amoebius.Layout.Classify:challenge-set,Amoebius.Layout.Classify:challenge-finding:,Amoebius.Layout.Classify:case:positive.,Amoebius.Layout.Classify:case:negative.,Amoebius.Layout.Classify:case:challenge.,Amoebius.Layout.Classify:case:owner.,Amoebius.Layout.Classify:case:six-metadata-files,Amoebius.Layout.Classify:source-graph.,Amoebius.Layout.PackageMap:route-,Amoebius.Layout.PackageMap:challenge-finding:,Amoebius.Layout.PackageMap:case:graph-qualified,Amoebius.Layout.PackageMap:case:fork.,Amoebius.Layout.PackageMap:source-graph.discovery,Amoebius.Layout.PackageMap:finding-set,Amoebius.Layout.PackageMap:compiler-,Amoebius.Layout.PackageMap:package-imports.,Amoebius.Layout.PackageMap:case:package.,Amoebius.Layout.PackageMap:case:graph.package-,Amoebius.Layout.PackageMap:compiler-cabal-dependency,Amoebius.Layout.PackageMap:compiler-component,Amoebius.Layout.PackageMap:fork-declared-packages,Amoebius.Layout.PbGrammar:challenge-finding:,Amoebius.Layout.PbGrammar:bootstrap-source.,Amoebius.Layout.PbGrammar:bootstrap-call-sites,Amoebius.Layout.PbGrammar:bootstrap-effect-sites,Amoebius.Layout.PbGrammar:case:positive.bootstrap,Amoebius.Layout.PbGrammar:case:negative.bootstrap,Amoebius.Layout.PbGrammar:finding-set,Amoebius.Layout.Report:path-set,Amoebius.Layout.Report:path:,Amoebius.Layout.Report:finding-set,Amoebius.Layout.Report:challenge-set,Amoebius.Layout.Report:challenge-finding:,Amoebius.Layout.Report:compiler-,Amoebius.Layout.Report:source-graph.,Amoebius.Layout.Report:bootstrap-source.,Amoebius.Layout.Report:bootstrap-call-sites,Amoebius.Layout.Report:bootstrap-effect-sites,Amoebius.Layout.Report:static-text.,Amoebius.Layout.Report:consumer-,Amoebius.Layout.Report:case:identity.layout,Amoebius.Layout.Report:case:graph-qualified,Amoebius.Layout.Report:case:report.,Amoebius.Layout.Report:case:challenge.,Amoebius.Layout.Report:forward-owned-generated-proto,Amoebius.Layout.Report:route-,Amoebius.Layout.Report:fork-declared-packages,Amoebius.Layout.Report:sink-catalogue-recomputed,Amoebius.Layout.Report:test-source.product-examples,Amoebius.Layout.Report:tool-source.product-examples,Amoebius.Layout.Report:pulumi-source.product-examples,Amoebius.Layout.Report:runtime-identity.product-examples,Amoebius.Layout.Report:ignore-context.product-examples,Amoebius.Layout.Report:lexical.product-examples,Amoebius.Layout.Report:opaque.product-examples,Amoebius.Layout.SourceGraph:finding-set,Amoebius.Layout.SourceGraph:fixture-routes,Amoebius.Layout.SourceGraph:static-text.,Amoebius.Layout.SourceGraph:challenge-finding:syntax,Amoebius.Layout.SourceGraph:source-graph.,Amoebius.Layout.SourceGraph:compiler-,Amoebius.Layout.SourceGraph:case:graph.,Amoebius.Layout.SourceGraph:case:graph-qualified,Amoebius.Layout.SourceGraph:fixture-graph-,Amoebius.Layout.SourceGraph:route-,Amoebius.Layout.SourceGraph:sink-,Amoebius.Layout.SourceGraph:consumer-,Amoebius.Layout.SourceGraph:forward-owned-generated-proto,Amoebius.Layout.SourceGraph:standalone-,Amoebius.Internal.SourceText.Lexical:lexical.,Amoebius.Internal.SourceText.Lexical:static-text.,Amoebius.Internal.SourceText.Lexical:compiler-,Amoebius.Internal.SourceText.Lexical:case:graph.,Amoebius.Internal.SourceText.Lexical:route-,Amoebius.Internal.SourceText.Lexical:sink-,Amoebius.Internal.SourceText.Lexical:consumer-,Amoebius.Internal.SourceText.Lexical:finding-set,Amoebius.Internal.SourceText.Lexical:standalone-,Amoebius.Internal.SourceText.Lexical:case:graph-qualified,Amoebius.Internal.SourceText.Lexical:fork-declared-packages,Amoebius.Internal.SourceText.Lexical:fixture-,Amoebius.Internal.SourceText.Lexical:package-imports.,Amoebius.Internal.SourceText.Lexical:source-graph.,Amoebius.Internal.SourceText.Lexical:challenge-finding:syntax,Amoebius.Internal.SourceText.Lexical:forward-owned-generated-proto
binary-fact: command=layout-report --root {tree} --paths-file {input} --output {run}/layout-report.tsv | input=paths.txt | perturbation=plant-foreign-paths(src/Challenge{nonce}.py=NonHaskellSource,dhall/Challenge{nonce}.dhall=ForeignSourceOwed,pulumi/Pulumi{nonce}.yaml=TrackedPulumiProgram) | outputs={run}/layout-report.tsv
substrate: none
```

## Gate integrity

**Contract check**: BOUND — the gate specification above is the compiled value the runner executes; the
documentation checker refuses a block that differs from it. Execution evidence remains phase-local.

The current verifier refuses missing stage attribution and mixed owned and unowned red rows. Explicit layout
row families are now declared above; their changed-source coverage and this phase's receipt must be reproduced
under the current verifier. The existing Done status remains historical until verifier action.
Each declared family matches at least one row in the independently declared full oracle inventory, and every
stage has a family; that inventory check is not mutation coverage or a replay.

The ordered current-verifier replay reproduced Phases 0 and 1, then returned red for Phase 2's Positive
controls, Paired negatives, Mutants, Qualification, and Pass criterion. The verifier published a revocation
marker for the earlier receipt and left the Done projection in place. Its mutation matrix did not proceed past
the clean control; diagnosis and a complete fresh ordered replay remain necessary before successor reuse.
The independent layout oracle's generated-import control still expected 22 entries after the source graph
acquired two additional declared imports. Its exact inventory and independent count now both require 24.
A source-bound clean-control diagnostic completed all 1,884 oracle rows green, with seven observed processes,
matching opening and closing source, and the generated-import control green at `(24,24)`. This diagnostic
does not run the mutation matrix and is not a phase-gate pass.

The next complete ordered replay again reproduced Phases 0 and 1. Phase 2 reached all forty sampled
mutations and returned red for `Mutants`, `Qualification`, and `Pass criterion`; its other gate rows were
green. The verifier left the prior Phase-2 receipt revoked. Retained scratch observations identify a
pattern-binder truncation whose compiler error may move away from the changed line, and a changed snapshot
walker that interrupted the source-graph fixture before its complete inventory was emitted. The sampler now
refuses list patterns followed by `<-`, and the fixture records a snapshot exception explicitly while continuing
the other observations. A source-bound diagnostic of the same changed walker then completed the subject and
the independent oracle's full 1,884-row inventory; the oracle reported 1,204 red rows caused by its missing
report. The report stage now declares those downstream output families explicitly. A runner diagnostic passed
all 1,083 oracle rows, including the pattern-binder guard. A fresh clean source-bound layout control then
completed all 1,884 oracle rows green with a matching source recheck. A selected lexical field-shape change also
completed the full 1,884-row oracle inventory and made 374 rows red; the lexical stage now declares the
downstream graph and package-route families that those observations exercise. A separate selected lexical
scope-identifier change completed the same inventory with 22 red rows, all within those declared families; a
scope-fact truncation retained the full inventory with 137 red rows in those families. The checked changed suite
images differ from the clean image, and their source rechecks matched. A fresh complete
ordered replay remains required; none of these component checks is a phase-gate pass.

**Replay checkpoint on 2026-11-24.** The ordered replay refreshed both predecessor receipts.
Phase 2 returned green in all eighteen candidate categories, with 65 green owning qualification
judgments and 30 attributed kills among 38 viable mutants. Every named subject had a kill.
Two additional changed subjects were refused by the compiler. The verifier rejected publication
with `ARCHIVE-RECORD-OVERSIZED` because `candidate.tsv` occupied 50,826,092 bytes against its
16 MiB limit. The native call and image-event projections account for about 45.5 MB of the candidate.
The earlier receipt remains revoked. The next ordered replay must demonstrate that the complete,
recoverable evidence fits the existing archive bounds and publish a new receipt before successor use.

The verifier now shares one dictionary across each ordered native call and image-event inventory.
The `native-scope-dictionary.v1` payload is a gzip-compressed, base64-encoded Haskell `Binary` pair
of UTF-8 text fragments and eight byte planes for the fragment indices, least significant plane first.
A diagnostic using the captured candidate reconstructed both observations and matched their original
SHA-256 digests. Replacing the two fields in that candidate projects 15,167,423 bytes before the
final cleanup observation, within the existing 16 MiB limit. The complete replay must still reproduce
the gate and verify the actual archive.

**Interrupted replay on 2026-11-25.** The new verifier published green replay receipts for both
predecessors and re-derived them before admitting Phase 2. All 65 owning qualification judgments
were green. Of the 25 completed mutation cases, 17 were killed, six survived, and two failed to compile.
Case 26 stopped the run with `NativeJournalUnclosed`. Its last compiler call lacks a return record,
the aggregate return file is empty, and the window has no close record. A serial diagnostic retry of
the same mutant build in a fresh journal window succeeded, with 62 paired compiler calls and a
recorded aggregate return of `ExitSuccess`. The interrupted run issued no receipt. A fresh ordered
replay is required to complete the matrix and verify archive publication.

**Historical component checkpoint:** All seven owning bindings recorded component qualification. The whole-snapshot
`bootstrap-source` factory passes nine focused oracle checks and all forty-three independent
qualification-join checks. The captured-bootstrap regression passes all twenty-eight independent join
checks, including refusal to borrow its proof for the whole-snapshot owner. The complete layout
regression passes 1,424 independent checks and the runner regression passes 745; documentation checking
reports zero findings. These component results do not advance status. A complete phase acceptance
remains required. The source-bound `source-graph` factory passes thirteen focused oracle checks and all
fifty-two independent qualification-join checks. The source-bound `ignore-context`
factory passes seven focused oracle checks and forty-two independent qualification-join checks. The source-bound `runtime-identity`
factory passes nine focused oracle checks and forty-seven independent qualification-join checks. The `pulumi-source`
factory passes seven focused oracle checks and thirty-two independent qualification-join checks. The `tool-source`
factory passes seven focused oracle checks and thirty-two independent qualification-join checks. The
`test-source` factory passes thirteen focused checks and thirty-seven qualification-join checks, including
exact original-tree discovery and four changed-production-source refusals. The complete phase
still requires all seven canonical bindings in one numerical gate.
The repaired Phase-1 predecessor acceptance on 2026-10-23 recorded receipt
`1d571c43452ba121ef5c3b17c29502dc1dc85ab6a9b20a767531580f02d96d20` with a green unmodified control and
named kills in every shipped subject. Its three owning bindings retire under
[DL-0038](../documents/decision_log.md#dl-0038--a-qualified-repaired-toolchain-pass-retires-its-three-bindings); all identities, queries and canonical guards remain.
Numerical replay through Phase 1 then completed on 2026-10-23, publishing Phase-0
[receipt `62e40f509f659bcf35b03708801d157fbdf6e0a4af18b87cc74ccb862d20f6b7`](../validation-records/generation-6352fd459f49b622/receipts/phase-00-62e40f509f659bcf35b03708801d157fbdf6e0a4af18b87cc74ccb862d20f6b7-a4d0d4d9bcf65a4fe1714f057d26b2cfd4479b38f73963d03c37ad7e526d345b/receipt.tsv) and Phase-1
[receipt `c6d4a39786a4050aad934eaabdc8c6b55497e977e21a0714e117aefe16238d47`](../validation-records/generation-6352fd459f49b622/receipts/phase-01-c6d4a39786a4050aad934eaabdc8c6b55497e977e21a0714e117aefe16238d47-5095c6263590a45337f1d635637494f5708ce5f17ebcc33bda9c699b639fa81c/receipt.tsv) in the current worktree. The next
Phase-2 preview exited 1 before executing its gate, with `PredecessorNotCommitted` and
`PREDECESSOR-GATE-UNAVAILABLE`: recursive custody compared Phase 0's older whole-status postimage with
the later Phase-1 surface. This refusal supplies no Phase-2 evidence. The publication and recursive-admission
repair specified by [DL-0039](../documents/decision_log.md#dl-0039--recursive-custody-preserves-accepted-completed-prefixes)
reopened the earliest owner through the [reset receipt](../validation-records/generation-d7ecfa4c132f6845/receipts/phase-00-35b097c8a6c5efe44b0d0e0966c92b1e04a3b333fa26fe67086e630733951e26-35c947452b34e28599086c516ec4b4fbc7bbbb34ccc038ef52643625495251b7/receipt.tsv), completed by the new source-bound verifier
on 2026-10-23 at 17:41:25 UTC with product gap `LTD-VAL-003` and validator gap
`recursive uncommitted predecessor postimage admission`. This nongate reset supplies no phase pass.
Focused custody components recorded 67 green oracle rows and 52 green independent evidence-binding
checks; all seven changed production subjects produced their exact expected red-row sets. The subsequent
complete Phase-0 acceptance is recorded by [receipt `6d072c6371298209b4b1baaf77be7e6010a77e6ad84bdb17e71e137ec8bf02ee`](../validation-records/generation-d7ecfa4c132f6845/receipts/phase-00-6d072c6371298209b4b1baaf77be7e6010a77e6ad84bdb17e71e137ec8bf02ee-dd94cde77cf45d3cbe84a0cbf6b43c1623e00bb60dfa1dd6186a016d3b16f8e4/receipt.tsv), issued at
2026-10-23 19:25:31.985079 UTC and completed at 2026-10-23 19:25:32 UTC.
Its [bounded owning observations](phase_00_documentation_suite.md#phase-status) qualify the reopened binding;
[DL-0040](../documents/decision_log.md#dl-0040--qualified-recursive-custody-retires-its-reopened-binding) retires exactly that binding. Complete numerical Phase-0 replay at the amended source and governance
must precede a fresh complete Phase-1 acceptance, and only then another complete
Phase-2 acceptance. Existing layout
components and historical receipts cannot replace that authority. All seven Phase-2 owning bindings remain
Active until this phase's own qualified pass. The
whole-snapshot `bootstrap-source` qualification remains distinct from the finite predecessor's
captured-bootstrap scope and Phase 10's runtime handoff.

The first fresh layout baseline after Phase-1 acceptance produced 1,312 green independent oracle rows
and two red rows: `compiler-residual-ownership-control` and `case:graph-qualified`. It left two imports
qualified with the package name `amoebius` unresolved, producing three opaque calls and keeping the graph
at `partial-calls`. A subsequent source-bound build and complete layout diagnostic passed all 1,339
independent rows, including both original failures. Its report is `resolved`, with no unresolved imports
or opaque calls. These are component observations and supply no phase evidence.

The package-import component passes 23 independent checks over eleven source fixtures. Named source
imports retain their requested package, declared library provider and exact compiler-plan unit. Aliases
distinguish a colliding home module; class, constructor, selector and re-export routes retain that binding.
Wrong packages, absent or ambiguous metadata, ambiguous providers, undeclared source dependencies and
missing compiler-unit dependencies refuse. The missing-unit negative first produced its assigned red
row with the other 22 checks green; after the fix all 23 passed. The oracle checks source literals, exact
call spans and raw graph rows. The existing graph's open-declaration and refusal conditions remain required.

The compiled specification requires every named case to have a green
independent oracle row, and `case:graph-qualified` requires the report's graph stage to be `resolved` — a stage
the product derives from its own rows, with zero unresolved imports, zero unscanned expressions, zero open
declaration rows, and zero opaque call sites. Native GHCup/GHC versions must be compatible; the compiler-backed graph also needs a dependency store with
exactly one registered unit of each pinned version of the maintained fork's three declared external packages
(`logging-3.0.6`, `managed-1.0.11`, and `unagi-chan-0.4.1.4`), installed from Hackage into the user-level Cabal
store (for example with `cabal install --lib`) because no tracked file can carry them. A missing or ambiguous pinned unit is the
named finding `ForkDependencyUnregistered`, never a silent degradation; other versions of the same packages in the
store are ignored. The graph claim is bounded by the limits in the `Residue` row below.

Before this cycle's first gate, a `diagnose phase 02 --units clean` component run on 2026-11-28 recorded
`case:graph-qualified`, `route-instance-coverage` and `source-graph.discovery` red. Two validator source forms
introduced with the bounded matrix caused all three: a triple-constructor call site that the graph reports as
opaque, which leaves the stage at `partial-calls`, and an instance declared after a semicolon, which the
oracle's line-anchored instance count does not see. Both were rewritten without changing the kernel line
count, and the rerun recorded the clean unit green with the binary fact observed. The same component run
measured the layout oracle at a 7.64 GiB peak, so the bounded matrix's per-unit memory budget rose from 4 to
8 GiB; this host's derived width is 6. These component observations are not a phase-gate pass.

| Key | Contract |
|---|---|
| `Claim` | `amoebius layout-report` classifies every tracked path exactly once against the closed rule: behavioural source is `.hs` outside `pb/**`, the admitted non-Haskell metadata set is exactly six files, the exact `validation-records/**` accepted bundles and void markers are non-source historical evidence, the bounded bootstrap admits through the deny-by-default grammar, and the source query for every Phase-2 identifier is zero. The Phase-2 gate also resolves the compiler-backed whole-source graph required by the frozen gate-integrity rule. Product behaviour and hardware remain later claims ([DL-0018](../documents/decision_log.md#dl-0018--plan-claims-follow-the-keyless-gates-observed-scope), [DL-0019](../documents/decision_log.md#dl-0019--red-replay-leaves-an-immutable-revocation-record)). |
| `Subject` | The layout stage modules, including `Amoebius.Layout.PackageMap` and the compiler-backed `Amoebius.Layout.SourceGraph`, plus the `layout-report` subcommand in `app/amoebius/Main.hs`. Every subject must be inside the closure of `executable amoebius`. |
| `Command` | Future public spelling is `pb validate phase 02`, inadmissible before `BOOTSTRAP_HANDOFF`. The agent runs `amoebius-validate accept --phase 02`, which records the receipt and applies one phase's status patch; `preview` is optional and mints nothing, and a red run is reworked per [the failure-driven iteration slice](../documents/engineering/testing_failure_iteration.md#15-failure-driven-iteration) before the next full run. The runner spawns the shipped `amoebius` binary as a child for `layout-report` over the tracked tree and over each planted copy. |
| `Oracle` | `test/oracle/layout/Main.hs` restates the classification rule, the six metadata-file classes, the exact accepted-bundle and void-marker archive classes, the grammar's refused node families, and the expected finding per planted negative from literals; its own text scanner `test/oracle/layout/SourceScan.hs` recounts derivation clauses, standalone derivings, instance declarations, sink uses, and each use's consumer literals from raw source; it holds its own sink catalogue and expected fixture rows as literals and depends on no `amoebius` library. |
| `Positive controls` | The tracked tree classifies with zero findings; the bootstrap admits through the grammar; the metadata set matches the oracle's six classes, exact accepted bundles and void markers classify as non-source evidence, the ordinal-identity query is zero, and the whole-source graph is `resolved` with both import partitions closed. |
| `Paired negatives` | A seventh metadata file, an unexpected archive file, a tracked `.py` outside `pb/`, a tracked `.dhall`, a tracked Pulumi YAML, a tracked mutant body, a retired generated root re-admitted in an ignore file, an ordinal-bearing runtime identity, and one forbidden node per grammar family — each refused at its exact locus with the positive twin accepted. For the graph stage, one fixture per way it can stay open (an unresolved import, an unresolved standalone import, an unresolved derivation route, an opaque call site, an unscanned expression, an unscanned declaration) beside a clean twin that is `resolved`, and fork-registration fixtures for a missing, duplicated, wrong-version, and unrelated-version unit. The report's own refusals are fixtures too: an unreadable paths file and a failing Git inventory each exit 2, a bad option exits 2, a finding exits 1, and `--no-graph` states `graph-stage not-computed`; a declared module whose source is absent and is not the forward-owned generated Proto pair is a finding and is never recorded as owed. |
| `Mutants` | Runner-generated from the fixed operator catalogue over the six product subjects, eight per module, at most forty per gate, kill ratio at least 0.6; a mutant in `Amoebius.Layout.Classify` that admits a foreign extension is killed by the planted negatives. No authored mutant seam exists in any subject. |
| `Discovery` | The package description's stanza module map is compared two-way with the subjects; the report's path set equals the present cached-and-untracked Git source inventory, with deleted index paths bound separately by source-snapshot capture; empty discovery refuses. |
| `Challenge` | After the run starts, the runner stages one file whose name carries a nonce into a run-local copy of the tracked tree — once as a `.py` outside `pb/`, once as `.dhall`, once as Pulumi YAML — and the report must refuse each by class with the nonce in the finding. |
| `Observer` | `ProcessObserver` over the shipped binary; executable identity, argv, environment policy, exit, and complete output are runner-captured. No subject log is trusted. |
| `Authority/bypass` | `SUBJECT-NOT-SHIPPED` refuses a subject outside the executable's closure; the oracle stanza's hygiene refuses a product dependency; `pb` is inadmissible as transport; no Markdown row, count, or tracker status reaches the classifier, checked by a compile-negative twin. |
| `Freshness` | A unique run root; a fresh copy of the tracked tree per planted negative; the verifier digest equals the seed's; opening and closing source identities are equal. |
| `Qualification` | The runner-generated mutant matrix over the six product subjects — eight per module, at most forty, kill ratio at least 0.6 — precedes the clean candidate in the same run. |
| `Cleanroom` | Everything generated lives beneath `.build/runs/phase-02/**` and is absent afterward; the kernel ratchet is recorded. A matrix gate may leave declared diagnostic residue beneath `.build/diagnostics/phase-02/**`, which no gate reads and no candidate admits. |
| `Legacy closure` | `LTD-SRC-000`, `LTD-SRC-001`, `LTD-SRC-005`, `LTD-SRC-006`, `LTD-SRC-008`, `LTD-META-001`, and `LTD-NAME-001` close here through the compiled inventory. `LTD-SRC-002` and `LTD-SRC-003` are reported as owed by Phase 3, the UI language share under `LTD-SRC-004` by Phase 8, and the UI generated-artifact share under `LTD-UI-001` by Phase 32; none is closed here. |
| `Predecessor` | The Phase-1 receipt in certification generation 2, chained by the digest of Phase 1's product closure plus the verifier and governance digests. |
| `Residue` | The runtime handoff of the bootstrap remains Phase 10's claim; Phases 3 through 9 and every phase from 10 onward remain explicit limitations. The graph is a potential-route model over the resolved imports and compiler interfaces, and every attribution in it is at the level of names: a call, derivation, or import is attributed to a candidate that could supply it, never proven to be the one that runs. Runtime dispatch, higher-order flow, the internals of external packages (interfaces are digest-recorded, bodies and instance lists are not read), and the values of non-literal path expressions remain explicit `UNVERIFIED` limitations. A forward-owned, deferred-seed, or available-unit import records an absence or an ownership, not a resolution; a non-buildable component (`lib:infernix`, `lib:jitml`) and the maintained fork are accounted, not compiled. An `external-instance` derivation route records that the delegate's instance is presumed to come from the class's external provider, not that it was found; derived-instance delegation is recorded as routes without being folded into potential-effect reachability. The sink catalogue is a closed list of effect primitives (process, file, environment, network, dynamic-load, and unsafe entities) authored separately in the product and the oracle rather than derived from the libraries' interfaces, so an effect outside it, including ambient clock, randomness, and standard-stream use, is not a sink; a consumer is only a literal path fragment at a catalogued argument position read through path-preserving forms, and a fragment behind a non-literal operand is `dynamic-root`. The graph stage is judged on the report the suite produces from the same library the shipped binary links; the gate's shipped-binary runs plant foreign paths and judge their classification, and their own graph rows are computed but not judged. Native version-compatible tools and the declared dependency units are explicit inputs; the retired bootstrap archive set is not required. |
| `Pass criterion` | `qualified-gate-pass` — every row succeeds in one complete qualified run for the exact current source, and `accept` records it. |

## Doctrine adopted

- [`repository_layout_doctrine.md` §1 — classification rule](../documents/engineering/repository_layout_doctrine.md#1-classification-rule) — the closed rule the classifier realises.
- [`repository_layout_doctrine.md` §2 — complete repository structure](../documents/engineering/repository_layout_doctrine.md#2-complete-repository-structure) — the final tree and its fixed roots.
- [`repository_layout_doctrine.md` §2.1 — when a unit warrants its own build package](../documents/engineering/repository_layout_doctrine.md#21-when-a-unit-warrants-its-own-build-package) — the criterion a package-only root fails.
- [`repository_layout_doctrine.md` §6 — `.gitignore` contract](../documents/engineering/repository_layout_doctrine.md#6-gitignore-contract) and [§7 — `.dockerignore` contract](../documents/engineering/repository_layout_doctrine.md#7-dockerignore-contract) — the ignore policy derived from the closed roots.
- [`jit_artifact_doctrine.md` §2 — the rule, and the closed exception list](../documents/engineering/jit_artifact_doctrine.md#2-the-rule-and-the-closed-exception-list) — every foreign or generated product is derived lazily beneath `.build/**`.
- [`generated_artifacts_doctrine.md` §3 — the rule](../documents/engineering/generated_artifacts_doctrine.md#3-the-rule) — a generated destination cannot hold bytes until its generator runs.
- [`gate_runner_doctrine.md` §2 — the gate-specification vocabulary](../documents/engineering/gate_runner_doctrine.md#2-the-gate-specification-vocabulary) — the `BinaryFact` this phase carries.

## Sprints

## Sprint 2.1: `test/**` is Haskell modules only ✅

**Status**: Done
**Implementation**: `src/Amoebius/Layout/Classify.hs`
**Blocked by**: [Phase 1](phase_01_toolchain_spike.md) gate pass
**Independent Validation**: Every path beneath `test/**` classifying as a Haskell module is the positive control; a tracked script, table, golden, patch, or mutant body beneath `test/**` is a paired negative refused by name. A generated mutant that widens the test-tree arm is killed by the planted negatives.
**Oracle**: `test/oracle/layout/Main.hs` states the test-tree rule from literals.
**Legacy IDs**: `LTD-SRC-006` — non-Haskell test inputs
**Docs to update**: `documents/engineering/repository_layout_doctrine.md`

### Objective

Make the test tree Haskell only: a fixture is a typed value, an oracle a separately authored predicate, and a
mutant a runner-applied operator. Serialized forms exist only beneath `.build/test-corpora/**` during a run.

### Deliverables

- The `test/**` arm of the classifier, with one refusal per non-Haskell class.
- No filename-based exemption for any behavioural test input.

### Validation

Classify the tree; plant each negative in a run-local copy; compare the findings with the oracle.

### Remaining Work

The owner-0 runner boundary was qualified under [DL-0042](../documents/decision_log.md#dl-0042--qualified-image-and-completion-custody-retires-runner-authority).
Retain this sprint's semantic deliverables and all prior guards. Resume from the dated handoff in
[Phase Status](#phase-status): complete fresh numerical predecessor reproduction, then this phase's full
acceptance. The interrupted run and historical component observations below
supply no current phase pass; no sprint status or legacy binding closes before actual acceptance.

Retain the qualified `test-source` factory and its guards in the complete phase gate while implementation
continues with Sprint 2.2. The shipped classifier exposes its complete test-tree query and
fourteen typed foreign-input examples for the five canonical reintroductions: script, table, expected output,
patch and mutant body. The shipped report projects the example identities. `test/layout/TestSourceCases.hs`
copies the actual test inventory into fresh scratch, acquires each planted file and its bytes, and records
the classifier's results beside a Haskell twin. The separate `test/oracle/layout/TestSourceOracle.hs` states
all paths, bytes, findings and discovery from independent literals. Its focused component has thirteen green
rows, including empty/duplicate inventory and cleanup controls, and independently matched all 398 test
sources observed in that run in both directions. The verifier's factory requires the same
captured source, exact native images, complete oracle ledger and source-copy cleanup; these component rows
alone do not close the binding or validate the phase.

The strengthened source-bound qualification passed thirty-seven independent join checks. The permissive
classifier produced exactly the five required negative refusals; missing empty/duplicate checks each
produced exactly their inventory refusal. A fourth production weakening omitted
`test/layout/ClassEffectRoute.hs`: the subject reported 397 paths, and the independent original-tree walk
found 398, naming that exact missing path with only the discovery row red. All four changed native subject
images were bound to their source witnesses and refused, and all copied source trees were removed. Wrong
source, owner, lifecycle, duplicate evidence and forged observations also refused. The complete layout
regression passed all 1,355 rows after the original-tree strengthening, with a resolved graph and no layout
findings. The runner regression exposed four stale expectations that still listed the now-supported
`LTD-SRC-006` as unavailable. Correcting only that literal list preserves the early refusals for the thirteen
remaining unavailable analyzers in those later-phase fixtures; all 745 runner oracle checks then passed.

## Sprint 2.2: The package-only roots become cabal stanzas ✅

**Status**: Done
**Implementation**: `src/Amoebius/Layout/Classify.hs` and `amoebius.cabal`
**Blocked by**: Sprint 2.1
**Independent Validation**: One authored package description whose stanzas cover every Haskell source root is the positive control; a second package description outside the probe exception, an `hs-source-dirs` reaching outside the repository, and a tracked tool root are paired negatives refused by name.
**Oracle**: `test/oracle/layout/Main.hs` states the package-root rule from literals.
**Legacy IDs**: `LTD-SRC-001` — the tool root
**Docs to update**: `documents/engineering/repository_layout_doctrine.md`

### Objective

Adopt [`repository_layout_doctrine.md` §2.1](../documents/engineering/repository_layout_doctrine.md#21-when-a-unit-warrants-its-own-build-package):
one authored package, and a third-party program declared in Haskell and materialized beneath `.build/tools/**`
rather than tracked under a root of its own.

### Deliverables

- The package-description arm of the classifier.
- The tool-root refusal; any emitted helper lives beneath `.build/tools/**`.

### Validation

Classify the package description; plant each negative; compare with the oracle.

### Remaining Work

The owner-0 runner boundary was qualified under [DL-0042](../documents/decision_log.md#dl-0042--qualified-image-and-completion-custody-retires-runner-authority).
Retain this sprint's semantic deliverables and all prior guards. Resume from the dated handoff in
[Phase Status](#phase-status): complete fresh numerical predecessor reproduction, then this phase's full
acceptance. The interrupted run and historical component observations below
supply no current phase pass; no sprint status or legacy binding closes before actual acceptance.

Retain the qualified `tool-source` factory for the tracked Python gate and renamed tool root in the complete
phase gate while implementation continues with Sprint 2.3. At that component checkpoint, the complete layout regression passed
all 1,365 independent oracle rows with a resolved graph and no layout findings; the runner regression passes
all 745 oracle checks.
Its five typed product examples cover Python in the original and renamed roots, Haskell in a renamed root,
an extensionless renamed program, and a regular file named `dist-newstyle`. `test/layout/SourcePathCases.hs` materializes each negative beneath
fresh scratch and observes the shipped classifier over the complete protected source inventory; the
separate `test/oracle/layout/ToolSourceOracle.hs` independently walks the original snapshot, compares the
inventory in both directions and requires each exact path, byte sequence and finding. Three changed
`Amoebius.Layout.Classify` builds must independently demonstrate sensitivity to the old tool root, Python
outside the bootstrap and arbitrary renamed roots. The focused suite and independent oracle pass seven
rows over ten positive/negative observations and an exactly matched 1,040-path protected source inventory.
The regular `dist-newstyle` file remains visible and is refused. The shared test-source acquisition also
passes thirteen checks, independently matching all 400 test files in that run. The source-bound factory
passed its seven native oracle rows. Three changed classifier builds each produced exactly their assigned
negative refusal with the other six rows green: admitting the old tool root, admitting Python outside
`pb`, and admitting unknown renamed roots. All thirty-two independent join checks passed, binding each
changed source and native image and confirming wrong-source, owner, lifecycle, duplicate-evidence and forged
observation refusals. All copied source trees were removed.

The shared acquisition encodes canonical slash-separated paths on every native platform and checks directory
kind before excluding state or archive roots; a regular file with a state-root name remains observable.
The test-source apparatus uses that canonical acquisition and retains its separate original-test-tree walk.

The existing product classifier refuses tracked tool roots and admits the one package
description and the probe exception. `Amoebius.Layout.PackageMap` parses both Cabal descriptions with Cabal's own
parser and maps their declared modules against the present Haskell inventory in both directions; the two absent
generated Proto bindings appear as exact `package-owed` rows that the independent oracle checks as forward-owned by
Phase 3. Standalone test inputs and the maintained fork set are bound by source role, and the fork set is
cross-checked against toolchain provenance.

The shipped report parses every Haskell source with the version-compatible GHC parser and joins it to the build. Each
component-owned import is accounted as exactly one of an internal provider, a selected external unit, an available
unit, a forward-owned generated module, a deferred seed module, or an open unresolved row; each import of a
source with no component (a standalone source) is accounted as a source provider, an available registered unit,
a recorded owed module, or an open unresolved row. An external account attributes the import to the module's
registered unit and reads the compiler's interface files for the Prelude and for imported names, recording their
digests; a forward-owned, deferred-seed, or available-unit account records an absence or an ownership, not a
resolution to a definition.

The maintained fork has no Cabal component, so its three external packages are declared once in
`Amoebius.Layout.PackageMap` with the versions the fork tracks (`logging-3.0.6`, `managed-1.0.11`,
`unagi-chan-0.4.1.4`). The loader requires exactly one registered unit of each pinned version, ignores other
versions in the store, treats the unit as an available unit for standalone sources, and reports
`ForkDependencyUnregistered` otherwise; the suite exercises the same seam with a missing, a duplicated, a
wrong-version, and an unrelated-version unit. Adding the packages to a planned component would re-solve the whole
project, so they are deliberately not build dependencies and the units are restored into the user-level store from
Hackage by the operator.

Every call site is attributed to a candidate or explicitly accounted (compiler-rejected, closed-export refusal),
and the reported opaque count is zero. The independent oracle recomputes the two import partitions, the call-site
partition, the lexical and record joins, the class-method dispatch routes, and the potential-effect closure from
the report's own rows and, where it can, from raw source text through its own scanner.

## Sprint 2.3: Tracked foreign roots enter typed ownership ✅

**Status**: Done
**Implementation**: `src/Amoebius/Layout/Classify.hs`, the separate Phase-2 suite, and `src/plan-decisions/Amoebius/Plan/Legacy.hs`
**Blocked by**: Sprint 2.2
**Independent Validation**: A tracked Pulumi YAML is refused at the layout locus, closing `LTD-SRC-005`. A tracked Dhall file, a tracked Proto schema, and a tracked UI root are each classified to their typed owner — Phase 3 for `LTD-SRC-002` and `LTD-SRC-003`, Phase 8 for `LTD-SRC-004` — and reported as owed, never admitted. Phase 32 owns the generated-artifact share under `LTD-UI-001`.
**Oracle**: `test/oracle/layout/Main.hs` states the owner-by-class table from literals.
**Legacy IDs**: `LTD-SRC-005`; `LTD-SRC-002`, `LTD-SRC-003`, `LTD-SRC-004`, and `LTD-UI-001` reported as owed
**Docs to update**: `DEVELOPMENT_PLAN/legacy_tracking_for_deletion.md`

### Objective

Account for every foreign root through the compiled owner map without admitting any of them as source or
treating PureScript, Dhall, Proto, or YAML as an admitted language.

### Deliverables

- The product classifier reports the foreign class without importing validator code. The Phase-2
  suite joins its observed class to `Amoebius.Plan.Legacy` and the separate oracle's owner table.
- The Pulumi refusal; provider declarations render beneath `.build/pulumi/**`.

### Validation

Classify each foreign class; compare the owner with the oracle's table; refuse the Pulumi negative.

### Remaining Work

The owner-0 runner boundary was qualified under [DL-0042](../documents/decision_log.md#dl-0042--qualified-image-and-completion-custody-retires-runner-authority).
Retain this sprint's semantic deliverables and all prior guards. Resume from the dated handoff in
[Phase Status](#phase-status): complete fresh numerical predecessor reproduction, then this phase's full
acceptance. The interrupted run and historical component observations below
supply no current phase pass; no sprint status or legacy binding closes before actual acceptance.

Retain the qualified `pulumi-source` factory for tracked YAML and renamed YAML, TypeScript and Python
programs. Four typed product inputs feed the shared whole-source apparatus; the separate
`test/oracle/layout/PulumiSourceOracle.hs` owns their expected paths, bytes, findings and discovery. The
source-bound factory and three changed classifier builds must demonstrate sensitivity to the original
Pulumi root, arbitrary renamed roots and Python outside `pb`. The focused suite and independent oracle
pass all seven rows over eight positive/negative observations and an exactly matched 1,041-path source
inventory. The source-bound factory also passes its seven native rows. Three changed classifier builds
each produce exactly their assigned negative refusal with the other six rows green: admitting the original
Pulumi root, admitting unknown renamed roots, and admitting Python outside `pb`. All thirty-two independent
join checks pass, binding source witnesses and changed native images, refusing wrong source, owner,
lifecycle, duplicate evidence and forged observations, and confirming removal of every copied source tree.
At that component checkpoint, the complete layout regression passed all 1,374 independent oracle rows with a resolved graph
and no layout findings, and the runner regression passed all 745 oracle checks. Implementation can
continue with Sprint 2.4; the complete numerical phase gate remains required. Later-owned source findings
remain explicit debt.

The existing classifier refuses Pulumi paths and reports Dhall, Proto, and UI paths as owed, the
suite joins those classes to typed legacy owners with literals in the separate oracle, and the runner's
shipped-binary challenge plants fresh Python, Dhall, and Pulumi paths in separate copied trees and requires the
exact nonce-bearing finding for each. The owners close their own rows in their own gates.

## Sprint 2.4: Every authored name loses its phase ordinal ✅

**Status**: Done
**Implementation**: `src/Amoebius/Layout/Classify.hs`, `src/Amoebius/Layout/PackageMap.hs`, the separate layout suite, and `src/plan-decisions/Amoebius/Plan/PhaseIdentity.hs`
**Blocked by**: Sprint 2.3
**Independent Validation**: Zero ordinal-bearing runtime identities is the positive control; a runtime path, build component, or product diagnostic name carrying a phase ordinal is refused; a phase-labelled validation contract is the unaffected control.
**Oracle**: `test/oracle/layout/RuntimeIdentityOracle.hs` states source, component and validation-only expectations from literals; `test/oracle/layout/Main.hs` includes it in the complete suite.
**Legacy IDs**: `LTD-NAME-001`
**Docs to update**: `DEVELOPMENT_PLAN/development_plan_gate_integrity.md`

### Objective

Strip the ordinal from every product and runtime identity and replace it with a capability name derived from
the compiled phase-identity table, which is what makes
[§U](development_plan_gate_integrity.md#u-the-final-repository-layout) clause 3 true.

### Deliverables

- The ordinal arm of the product classifier, with the separate Phase-2 suite checking
  capability names against `Amoebius.Plan.PhaseIdentity`; the product has no validator dependency.
- Phase-labelled validation contracts left phase-labelled and forbidden as runtime identities.

### Validation

Run the ordinal query; plant an ordinal-bearing name; require the refusal at that path and no other.

### Remaining Work

The owner-0 runner boundary was qualified under [DL-0042](../documents/decision_log.md#dl-0042--qualified-image-and-completion-custody-retires-runner-authority).
Retain this sprint's semantic deliverables and all prior guards. Resume from the dated handoff in
[Phase Status](#phase-status): complete fresh numerical predecessor reproduction, then this phase's full
acceptance. The interrupted run and historical component observations below
supply no current phase pass; no sprint status or legacy binding closes before actual acceptance.

Retain the qualified `runtime-identity` factory for stale, copied and phase-named runtime identities in the
complete phase gate while implementation continues with Sprint 2.5. At that earlier component checkpoint, the complete layout regression
passed all 1,386 independent oracle rows with a resolved graph and no layout findings; the runner regression
passed all 745 oracle checks.
Fifteen typed product inputs cover runtime text, copied paths with mixed-case and separator spellings,
executable/library/benchmark/foreign-library names, empty disabled components and conditional source roots.
The product parses Cabal component identities independently of module claims, so empty components remain
observable. A root such as `test/../src` cannot grant a validation-only exemption. Separate source and component
controls preserve phase-labelled validation contracts, and malformed package bytes must refuse.

`test/layout/RuntimeIdentityCases.hs` observes the shipped path, text and parsed-Cabal checks over fresh copies
of the complete protected source inventory. Its separate oracle owns exact paths, bytes, line/component loci,
original-tree discovery and cleanup. Six changed product builds must independently demonstrate sensitivity
to text ordinals, path ordinals, component ordinals, case folding, validation-component exemptions and
foreign-library component discovery. An initial focused run found two block-comment references and an actual
runtime diagnostic still carrying an ordinal. The product now excludes nested block and inline comments
while retaining quoted comment-looking text; the diagnostic names the content-addressed cache capability.
A paired comment/literal control checks this distinction. The fresh focused suite and independent oracle
pass all nine rows over thirty positive/negative observations, four separate controls and an exactly matched
1,043-path source inventory. The source-bound factory also passes its nine native rows. All six changed
product builds produce exactly their independently assigned refusals: stale text, copied paths, component
names, both text and path case folding, the validation-only component control, and foreign-library
component discovery. All forty-seven join checks pass, binding changed source and native images, preserving
the required context/evidence refusals and confirming removal of every copied source tree.

## Sprint 2.5: Ignore policy from the closed roots ✅

**Status**: Done
**Implementation**: `src/Amoebius/Layout/Classify.hs`
**Blocked by**: Sprint 2.4
**Independent Validation**: Both ignore files derived from the closed roots `.build/**`, `.data/**`, and `.test_data/**` are the positive control; a retired generated-root pattern in either file and an ignored path beside authored source are paired negatives refused by name.
**Oracle**: `test/oracle/layout/IgnoreContextOracle.hs` states exact policy edits and refusals from literals; `test/oracle/layout/Main.hs` includes it in the complete suite.
**Legacy IDs**: `LTD-META-001`
**Docs to update**: `documents/engineering/repository_layout_doctrine.md`

### Objective

Adopt [`repository_layout_doctrine.md` §6](../documents/engineering/repository_layout_doctrine.md#6-gitignore-contract)
and [§7](../documents/engineering/repository_layout_doctrine.md#7-dockerignore-contract): ignoring a path cannot
make it an authorized state root.

### Deliverables

- The ignore-policy arm of the classifier.
- No generated material gaining an additional home through metadata.

### Validation

Classify both ignore files; plant each negative; compare with the oracle.

### Remaining Work

The owner-0 runner boundary was qualified under [DL-0042](../documents/decision_log.md#dl-0042--qualified-image-and-completion-custody-retires-runner-authority).
Retain this sprint's semantic deliverables and all prior guards. Resume from the dated handoff in
[Phase Status](#phase-status): complete fresh numerical predecessor reproduction, then this phase's full
acceptance. The interrupted run and historical component observations below
supply no current phase pass; no sprint status or legacy binding closes before actual acceptance.

Retain the qualified `ignore-context` factory for retired generated roots and undeclared state roots
in both ignore policies. Sixteen typed product edits cover all six retired roots in both files and
undeclared source-adjacent and scratch roots. The shared original snapshot and each file's actual bytes
are acquired separately by the suite and independent oracle. Seven further controls cover missing state
patterns, missing tool-spill patterns, hidden validation records and comment-only edits.

`test/layout/IgnoreContextCases.hs` edits policies in a fresh complete-source copy and records the exact
bytes of both files and the shipped classifier's findings. The independent oracle compares those bytes
against its own acquisition of the original files and requires two-way source discovery and cleanup.
Five changed classifier builds independently demonstrate sensitivity to retired roots, undeclared
roots, required roots, required patterns and validation-archive visibility. The focused suite and independent
oracle pass all seven rows over thirty-two positive/negative observations, seven additional controls and an
exactly matched 1,045-path source inventory. All forty-two independent qualification-join checks pass;
each changed product produces exactly its assigned red row with the other six rows green. The source
witnesses, changed binaries, refusal loci and teardown are checked independently, and no copied source
tree remains. These component results supply no phase evidence. The original policy files are unchanged.

## Sprint 2.6: The layout report, the bounded bootstrap, and the six-file admitted set ✅

**Status**: Done
**Implementation**: `src/Amoebius/Layout/PbGrammar.hs`, `src/Amoebius/Layout/Report.hs`, `src/Amoebius/Layout/SourceGraph.hs`, `src/internal-source-text/Amoebius/Internal/SourceText/Lexical.hs`, `test/layout/StaticTextCases.hs`, `test/layout/LexicalCases.hs`, `test/layout/StaticTextSurfaceCases.hs`, `app/amoebius/Main.hs`, `src/gate-spec/Amoebius/Validation/GateSpec/Registry.hs`, and `amoebius.cabal`
**Blocked by**: Sprint 2.5
**Independent Validation**: `amoebius layout-report` classifies every tracked path exactly once and reports the admitted non-Haskell set as exactly six files by class; `pb/__main__.py` admits through the deny-by-default grammar; one forbidden node per family and a seventh non-Haskell file are refused; the compiled specification equals the fenced block above.
**Oracle**: `test/oracle/layout/Main.hs`, `test/oracle/layout/SourceScan.hs`, `test/oracle/layout/StaticTextExpected.hs`, `test/oracle/layout/StaticTextCaptureOracle.hs`, `test/oracle/layout/StaticTextCasesOracle.hs`, `test/oracle/layout/LexicalCasesOracle.hs`, `test/oracle/layout/StaticTextSurfaceOracle.hs`, and `test/oracle/layout/ReportTransport.hs` for the report, lossless transport, grammar, native text facts, supplied compiler values and opaque client surface; `test/oracle/runner/Main.hs` for the specification digest.
**Legacy IDs**: `LTD-SRC-000`, `LTD-SRC-008`
**Docs to update**: `DEVELOPMENT_PLAN/README.md` only through `accept`

### Objective

Make the classifier a product subcommand whose output the oracle judges, and close static source admission for
the bootstrap so that Phase 10 can observe its runtime handoff.

### Deliverables

- The six-file admitted set as a Haskell value: the package description and the project description, the two ignore files, the licence text, and one packaging-metadata file; Markdown excluded; `pb/__main__.py` as the separately admitted bounded bootstrap.
- `Amoebius.Layout.PbGrammar`: a closed syntax, import, resolved-direct-call, control-flow, and effect graph that rejects dynamic execution, reflection, import hooks, decorators, metaclasses, and any effect outside the injected `BootstrapAdapter`.
- `layout-report` as a subcommand of the shipped binary; the Phase-2 `GateSpec` with its `BinaryFact`.
- Deletion of the validator-side layout runner and its oracle.

### Validation

Run `accept --phase 02`, which must find every row green and record exactly one phase's patch; a red
run is reworked per [the failure-driven iteration slice](../documents/engineering/testing_failure_iteration.md#15-failure-driven-iteration)
until `diagnose` reports `ready-for-gate`.

### Remaining Work

The owner-0 runner boundary was qualified under [DL-0042](../documents/decision_log.md#dl-0042--qualified-image-and-completion-custody-retires-runner-authority).
Retain this sprint's semantic deliverables and all prior guards. Resume from the dated handoff in
[Phase Status](#phase-status): complete fresh numerical predecessor reproduction, then this phase's full
acceptance. The interrupted run and historical component observations below
supply no current phase pass; no sprint status or legacy binding closes before actual acceptance.

Retain the qualified whole-snapshot `source-graph` and `bootstrap-source` bindings in the complete numerical
phase gate. The source-graph comparator and independent oracle cover path omission, mode change,
byte change, disguised foreign behavior and unattributed effects. All thirteen focused rows and fifty-two
independent source-bound qualification-join checks pass over an exact 1,047-path original and copied
inventory. Seven changed production builds produce exactly their assigned red rows; source witnesses,
changed binaries, refusal loci, binding audits and cleanup are checked independently. No copied source
tree remains. These are component observations, not a complete phase pass.

The shipped report exposes path, kind, complete permission mode and byte digest observations and accepts
an independently supplied snapshot reference. Its matching reference succeeds and its changed-mode twin
refuses at the exact path. Mode and kind negatives use supplied Haskell values; no host chmod behavior
is required. The complete graph uses the exact built source root and its native package inputs, while
the separate copy supplies file-change observations. A parse failure keeps the graph stage incomplete.
The first source-bound attempt exposed source-adjacent Cabal state and correctly refused
`SourceCopyInventoryChanged`; the package-catalog query now uses
`cabal path --jobs=1 --builddir=.build/dist-native`, and fresh qualification passes with the original custody
guards intact. Their operands remain recorded for diagnosis.

The whole-bootstrap implementation and independent oracle pass all nine focused checks for changed
bootstrap bytes, an extra bootstrap role and rewritten argv, over an exact 1,049-path source inventory.
Six positive/negative observations preserve actual copied bytes and complete inventory projections.
Missing and extra bootstrap files and duplicate and empty input inventories refuse exactly; cleanup is
verified. Five changed production builds produce exactly their assigned red rows, and all forty-three
independent qualification-join rows pass, including the explicit snapshot-scope check. Source, binary and
cleanup witnesses are verified, and no copied source tree remains. The captured-bootstrap scope regression passes all twenty-eight independent join checks;
its scope swap and attempted proof borrowing remain refused. At that earlier component checkpoint,
complete layout and runner regressions passed all 1,424 and 745 independent checks respectively;
documentation checking reported zero findings. Those observations remain historical. The
recorded earliest-owner reset and completed custody components supply no owning gate pass. The distinct
new Phase-0 acceptance and separate retirement are recorded under Gate integrity; complete Phase-0 replay
and a fresh Phase-1 acceptance remain required before this phase's complete acceptance. Its typed scope is
separate from the Phase-0 captured
bootstrap; that earlier proof cannot qualify or retire the whole-snapshot binding. The protected source
inventory, actual copied bytes, independently authored graph expectations, exact source joins, changed
production subjects and cleanup remain required. Python is inspected statically and is not executed.
Only the complete numerical gate may close these bindings.

The shipped `layout-report`, its six named product subjects, the layout suite, the separate
oracle, and the compiled gate specification are present, and the report's graph stage is derived from its rows:
it is `resolved` only when no import, standalone import, expression, declaration, route, or call site remains
open, and each of those six conditions has a paired fixture. `layout-report --no-graph` skips the graph and states
`graph-stage not-computed`; the suite uses it only for reports whose exit or classification it judges (option
handling, nested output, the shebang refusal, the default inventory, and the challenges that are not judged by the
graph), while the oracle's report and the gate's shipped-binary runs always compute the graph.

The declaration families are accounted by routes rather than left as open rows. Every derived instance, standalone
deriving declaration, and class instance is accounted against the provider of its class — declared locally, in a
source module, in an interface-checked external module, or in the Prelude interface — and every derivation to the
body it routes to: stock-generated; delegated to the representation type's instance (newtype or via) at a source
instance, at an external one (an `external-instance` row records that the instance is presumed to come from the
class's external provider, not that it was found), or through the context when the delegate is a type variable
(`context-instance`); or the default methods of a source or external class (anyclass). The strategy written by
no clause follows GHC's rules for the extensions the scanner reads. A class with no provider, or a delegate of an
own class with no source instance, is a named open row (`DerivedClassUnresolved`,
`StandaloneDerivingClassUnresolved`, `InstanceClassUnresolved`, `DerivedDelegateUnresolved`) that keeps the stage
`partial-calls`. The independent oracle recounts the derived-clause, standalone-deriving, and instance-declaration
counts of every file from raw source text through its own scanner, reads the wrapped type of every newtype
derivation from the newtype's own text, and requires both to equal the routed rows; it judges a planted route
fixture (stock, newtype-inferred, list, tuple, type-variable, via, anyclass, and standalone forms) and an
unresolved fixture by exact expected rows.

The graph also carries sinks and consumers. A sink is a use of a catalogued external effect primitive — process
execution, file read, write, open or query, environment, network, dynamic load, or unsafe effect — resolved
through the module's imports; a use that resolves through several modules exporting one entity (for example
`Prelude.readFile` and `System.IO.readFile`) is one sink, and a nested application is reported once. The catalogue
names, for each primitive, the argument positions that carry a path, an executable, or a command line. A consumer
is a literal fragment at one of those positions, read through path-preserving forms only (string literals,
parentheses, `</>`, `<.>`, `<>`, and `++` chains, and a few string conversions, including after a dollar or with an
infix function name), with a content role from its final component and a provenance origin (tracked, generated,
state, external, or unclassified) from its leading component, or `dynamic-root` when it follows a non-literal
operand; a position with no representable literal is a dynamic consumer, and a primitive that takes no path is a
sink with no consumer. The oracle holds its own catalogue with the same positions, recomputes the sink set of every
file from source text, recomputes every use's consumer rows from the raw text of the use's own span through its
own tokenizer, and judges a planted sink fixture (a shadowed name that must produce no sink, a variable path with
a content literal, nested process configuration, dollar and infix forms, a dynamic middle component, and control
characters in a literal) by exact expected rows. Template-Haskell splices and the one foreign import remain
dynamic-load and foreign-sink rows.

The graph is a potential-route model. Calls, class dispatch, derived-instance delegation, and effects are
candidate routes over the resolved imports and compiler interfaces. They are not runtime dispatch or higher-order
flow, they do not describe the internals of external packages, derived-instance delegation is not folded into
potential-effect reachability, and the value of a non-literal path expression is not recovered. Those limits stay
`UNVERIFIED` residue.

Before running this gate, check native GHCup/GHC versions and restore the dependency inputs, including one registered unit each of `logging-3.0.6`, `managed-1.0.11`, and `unagi-chan-0.4.1.4` in the
user-level store (for example `cabal install --lib` from Hackage). No toolchain byte pin, signature, fixed OS/CPU architecture, or physical substrate is required under DL-0025. The predecessor must have a current complete Phase-1 pass and an
exact-readable accepted bundle. The completed replay and subsequent refused preview are recorded under
Gate integrity above. The [receipt-bearing Phase-0 reset](#gate-integrity) and focused custody components
are recorded there under [DL-0039's recursive custody repair](../documents/decision_log.md#dl-0039--recursive-custody-preserves-accepted-completed-prefixes).
The distinct new Phase-0 owning acceptance is recorded above. The separate qualified retirement under
[DL-0040](../documents/decision_log.md#dl-0040--qualified-recursive-custody-retires-its-reopened-binding) requires complete numerical Phase-0 replay, followed by a fresh complete Phase-1 preview and separate
acceptance before another complete Phase-2 preview. A diagnostic build, eligibility projection or digest alone cannot replace these ordered gates. Under
[DL-0046](../documents/decision_log.md#dl-0046--failure-driven-iteration-precedes-one-full-cold-gate), `preview` is no
longer a required step and one complete `accept` remains required; only `accept` changes Phase-2
and sprint statuses ([DL-0018](../documents/decision_log.md#dl-0018--plan-claims-follow-the-keyless-gates-observed-scope)).

## Documentation Requirements

**Engineering docs to update (after the complete gate passes, never before):**

- `documents/engineering/repository_layout_doctrine.md` — only if the classification rule, the admitted set, or the ignore contract changes.
- `documents/engineering/substrate_doctrine.md` — only if the bounded bootstrap's admitted grammar changes.

**Cross-references to add:**

- Phase 1 predecessor gate pass and Phase 3 consumer links.

## Related Documents

- [Development-plan tracker](README.md)
- [Phase 1 toolchain spike](phase_01_toolchain_spike.md) — the predecessor
- [Phase 3](phase_03_typed_spine.md) — the owner of the Dhall and Proto declarations this phase reports as owed
- [Phase 10 bounded handoff](phase_10_host_assert_cli.md) — the runtime claim over the bootstrap this phase admits statically
- [Reader-facing legacy register](legacy_tracking_for_deletion.md)
- [Repository layout doctrine](../documents/engineering/repository_layout_doctrine.md)
- [Generated artifacts doctrine](../documents/engineering/generated_artifacts_doctrine.md)
- [JIT artifact doctrine](../documents/engineering/jit_artifact_doctrine.md)
- [Gate-runner doctrine](../documents/engineering/gate_runner_doctrine.md)
