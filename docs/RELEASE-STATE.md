# Release state

This file is the durable human-readable release-state authority for the repository.

## Current GitHub authority — v3.1.0 PUBLISHED

| Fact | State |
|---|---|
| Latest GitHub release | [`v3.1.0`](https://github.com/tiagosombrra/abntexto-ufc/releases/tag/v3.1.0) |
| Publication state | `PUBLISHED` |
| Source SHA | `6ce8000ffcd0c1821fcf71d34fd88dd8d673e666` |
| Source tree | `85b1ad4c048f0499601323bd365a6ffe0bb14296` |
| Annotated tag | `v3.1.0`, object `12c55c55d9a19097aea22233dd787c96825c11cf` |
| GitHub Release ID | `507655586` |
| Published at | `2027-01-02T13:38:24Z` |
| CTAN | v3.0.5 last confirmed; v3.1.0 NOT_SUBMITTED, no authorization |
| Active development line | None selected |

The exact tag resolves to the certified source, not a later control commit. UFC-15 control #635 merged at `a626517056db81d83eef575b96055e23bfd80178`; all five [post-merge workflows](https://github.com/tiagosombrra/abntexto-ufc/actions) passed (integration 42/42, release 38/38). The four assets uploaded as a draft matched the frozen original bytes on independent download; server SHA256, IDs and sizes were rechecked after publication.

| Asset | ID | Bytes | SHA256 |
|---|---:|---:|---|
| `abntexto-ufc-3.1.0.zip` | 989872292 | 261647 | `5a2e08755a8a9e55989205f8cb685c8e7f1262701c12269283115731597eaa97` |
| `abntexto-ufc-overleaf-3.1.0.zip` | 989872288 | 706316 | `1d33a14695d1a73eca9e57da9d10bb270f8b5d0e18ce6ec513ca9633ab837174` |
| `abntexto-ufc-template-3.1.0.zip` | 989872284 | 679446 | `d74d95e0cf1e4f377b51cddbd966ccf167da7431deadc4de46b6a423838773fb` |
| `SHA256SUMS` | 989872281 | 285 | `bb4025369f72178e2dee04aa38486957eacb0d87920b00168265791236811b72` |

The 28 PDF/A-2b files, 972 pages and 72 bounded API proofs do not establish institutional endorsement. The maintainer accepted the R07 PDF set and reported opinions approved, but originals are not archived. The prior machine receipt is byte-preserved under `release/history/v3/v3.0.5-release-candidate.json`. All dated sections below are historical, not current state.

## Prior v3.0.5 receipt — historical GitHub authority

| Fact | State |
|---|---|
| Latest GitHub release | `v3.0.5` |
| Publication state | `PUBLISHED` |
| Published source SHA | `30ff9b7bc777db28584fce7e96930e748ee1a661` |
| Annotated tag | `v3.0.5` |
| Annotated tag object SHA | `a3648d5b1ff572f502bb25ef11dc534df7a664d4` |
| GitHub Release ID | `410584912` |
| Published at | `2026-10-12T12:42:11Z` |
| Maintainer visual acceptance | `ACCEPT` — 2026-10-10, seven-profile artifact `11670542808` |
| Four GitHub assets | Uploaded, server SHA256 and sizes verified; immutable |
| CTAN v3.0.5 | `PUBLISHED/ACCEPTED` — installed on CTAN main server 2026-10-13 and official catalogue lists 3.0.5, evidence issue #484 comment `6149595933` |
| Last confirmed CTAN release | `v3.0.5`, accepted/published 2026-10-13, issue #484; v3.0.4 remains the previous published release (#356) |
| Active development line | `v3.1.0` — FROZEN; selected under issue #489, without transferring v3.0.5 release acceptance |

The annotated Git tag resolves to exactly the certified release-source commit `30ff9b7bc777db28584fce7e96930e748ee1a661` (tree `4b2a64e5c318ef761d84364877000086d51f1664`), **not** to any later `main` control or documentation commit. Published v3.0.4 source, tag, assets and CTAN archive remain unchanged.

### Immutable v3.0.5 GitHub asset receipt

| Name | GitHub asset ID | Size (bytes) | SHA256 |
|---|---:|---:|---|
| `abntexto-ufc-3.0.5.zip` | `633747960` | 247575 | `b57e2f4f17d5a707e93a30f5fe701f0f14606fc39c01d6f09b6e8a3781e652e8` |
| `abntexto-ufc-template-3.0.5.zip` | `633747953` | 628536 | `a6433d7e698a8e89a39761a7ea5951b267cce2169844827410fdc958da39196a` |
| `abntexto-ufc-overleaf-3.0.5.zip` | `633747961` | 655462 | `082255fddec80f6e6aeee17f6781d579d3c488c8571a456018aa3524eade7e3d` |
| `SHA256SUMS` | `633747954` | 285 | `6fcb6ce5c8c56cee4c08c5f719280bf36e8422d81950c052db63b4f142e9df95` |

Retained original distribution artifact `11670527758`; archive ZIP SHA256 `ed4eb70d1b06e09c38e70b35d505e552c90f72c9d3cc982874b79f0f2020df1c`. All four asset digests above match their original independent certification. GitHub URL: https://github.com/tiagosombrra/abntexto-ufc/releases/tag/v3.0.5.

## Historical v3.1.0 development and freeze

### UFC-15 GitHub publication authorization (2027-01-02)

The maintainer explicitly authorized GitHub publication on 2027-01-02, including the protected authorization-control PR, full pre/postmerge CI, annotated tag and upload of the exact four original certified assets. UFC-14 PR #634 merged at `59167527aeddbb8d5831c097ef109ef8ea12b6d6`; [Static](https://github.com/tiagosombrra/abntexto-ufc/actions/runs/53289542068), [integration](https://github.com/tiagosombrra/abntexto-ufc/actions/runs/53289542088), [release](https://github.com/tiagosombrra/abntexto-ufc/actions/runs/53289542057), [R5](https://github.com/tiagosombrra/abntexto-ufc/actions/runs/53289542053), [runtime](https://github.com/tiagosombrra/abntexto-ufc/actions/runs/53289542047) all passed. The independently audited 25 archives establish control certification; they are not replacement release assets.

The nested marker now records authorization, **not actual publication**. The four immutable original assets from artifact 18431258884 and source `6ce8000ffcd0c1821fcf71d34fd88dd8d673e666` remain the only permitted GitHub publication bytes/target. Create no tag or release until this authorization control passes protected merge and postmerge checks. Verify annotated tag target, draft asset identities, server digests, sizes and final publication. Keep v3.0.5 history intact. CTAN v3.1.0 remains not submitted and unauthorized; reconcile published-state metadata and public website after verified publication.

### Historical v3.1.0 candidate freeze (2027-01-02)

The maintainer authorized the UFC-14 freeze-control transition, not publication. Exact protected-merge source `6ce8000ffcd0c1821fcf71d34fd88dd8d673e666` (tree `85b1ad4c048f0499601323bd365a6ffe0bb14296`) passed all 16 main push workflows. [Linux integration](https://github.com/tiagosombrra/abntexto-ufc/actions/runs/53211508423) complete 42 PASS; [release](https://github.com/tiagosombrra/abntexto-ufc/actions/runs/53211508415) complete 38 PASS; zero failures/skips, pkgcheck 4.1.3. 28 PDF/A-2b outputs, 972 pages and 72 API proofs verified. The maintainer accepted the R07 visual set on 2027-01-01; the 28 TeX sources, 972 decoded page streams and MediaBoxes match the final candidate (not a new raster comparison). Opinions were reported approved by the maintainer; originals have not been archived, so no official UFC endorsement is claimed.

The exact four assets from distribution artifact 18431258884 are identified by SHA256 and size in the nested freeze receipt. Any later authorized tag must point to the source above, not the control commit. Preserve the original certified bytes; CI generated after freezing is control validation, not a substitute distribution. The control PR requires review, merge and postmerge CI; GitHub and CTAN publication remain separately unauthorized.

### Historical release prerequisite — institutional PDF convergence (2026-11-26)

The maintainer selected [issue #629](https://github.com/tiagosombrra/abntexto-ufc/issues/629) and [UFC-CONFORMANCE-PLAN.md](UFC-CONFORMANCE-PLAN.md) as the priority before the v3.1.0 editorial closeout. Required: three source-bound Word/LaTeX PDF pairs with corresponding content; actual maintained template content updated; ten ABNT standards and institutional guidance reconciled; material differences corrected or explicitly adjudicated; seven-profile/four-language regression; institutional review and explicit final-source maintainer decision. The Word corpus and previous CI receipts are not a release acceptance. The currently published v3.0.5 remains immutable. The machine marker is unchanged, with next_development_candidate UNRELEASED, publication_authorized=false and maintainer_visual_acceptance=false. No tag, release or CTAN submission is authorized. All dated earlier checkpoints below are bounded evidence, not superseding this gate.

The maintainer selected v3.1.0 as the next backward-compatible minor development line (issues #489 and #488). The root release marker retains the complete published v3.0.5 tag/source/asset/CTAN receipts and records separate `next_development_candidate` fields: `UNRELEASED`, `publication_authorized=false`, and `maintainer_visual_acceptance=false`. Current class/Makefile/preview CTAN source identify 3.1.0; `CITATION.cff` still identifies the **latest published** 3.0.5.

First scoped source correction #487 restores word boundaries in default metadata created under `\\ExplSyntaxOn`, and validates PDF output for the new candidate. Draft documentation says `development preview`, never implying CTAN submission/approval. No historical published artifact may be rebuilt or retargeted.

### P0.10 current-document reconciliation — #600–#602 POSTMERGE_CERTIFIED (2026-11-16 verification)

The following protected-squash **documentation/evidence maintenance deliveries** each passed fresh checks on their own exact merged `main` SHA, without changing the published v3.0.5 source, machine release marker, runtime class, tags or release assets:

- [PR #600](https://github.com/tiagosombrra/abntexto-ufc/pull/600): `main=425b0bdf1667f47031193afe58e2876dc6de5723`; [Static #43715774815](https://github.com/tiagosombrra/abntexto-ufc/actions/runs/43715774815) PASS, [Linux Integration #43715774816](https://github.com/tiagosombrra/abntexto-ufc/actions/runs/43715774816) 42/42, [Linux Release #43715774796](https://github.com/tiagosombrra/abntexto-ufc/actions/runs/43715774796) 38/38 + pkgcheck 4.1.3. Reconciled the #592/#594 R8.1 review record and restored immutable old Git proof ancestry without relaxing blob checks.
- [PR #601](https://github.com/tiagosombrra/abntexto-ufc/pull/601): `main=ef40f57cde99abc9996a0714298b5aab91e28ce0`; [Static #43745741969](https://github.com/tiagosombrra/abntexto-ufc/actions/runs/43745741969) PASS, [Linux Integration #43745741984](https://github.com/tiagosombrra/abntexto-ufc/actions/runs/43745741984) 42/42, [Linux Release #43745742006](https://github.com/tiagosombrra/abntexto-ufc/actions/runs/43745742006) 38/38 + pkgcheck, [four real-language quickstarts #43745742025](https://github.com/tiagosombrra/abntexto-ufc/actions/runs/43745742025) PASS. Aligned UFC optional visual catalog card and PDF/A deposit language with official SiBi guidance.
- [PR #602](https://github.com/tiagosombrra/abntexto-ufc/pull/602): `main=44909f992351419c8ac600ae98ce26254cf3ede0`; [Static #43753674648](https://github.com/tiagosombrra/abntexto-ufc/actions/runs/43753674648) PASS, [Linux Integration #43753674630](https://github.com/tiagosombrra/abntexto-ufc/actions/runs/43753674630) 42/42, [Linux Release #43753674631](https://github.com/tiagosombrra/abntexto-ufc/actions/runs/43753674631) 38/38 + pkgcheck 4.1.3, canonical PDF reproducibility PASS. Corrected historical/current confusion about closed #501/#502 and bounded the original 34-point librarian contract.

At the `44909f9...` checkpoint, the [56 active-Markdown file and 166 external-link-occurrence inventory](https://github.com/tiagosombrra/abntexto-ufc/issues/489#issuecomment-6913331234) reconciled the **38 links added** since #599: **24 GitHub link occurrences** (19 distinct targets) individually resolvable, and **14 UFC link occurrences** (4 distinct official pages) directly accessible and consistent with the stated catalog-card/PDF/A scope. External link existence is **not** independent normative certification, and link retention/availability can change. The ten ABNT technical standards' per-item publisher/corrigenda verification and final source-bound human/institutional review remain outstanding under #488/#507. **P0.10 remains IN PROGRESS**, P0.11/P0.12 pending; v3.1.0 remains `UNRELEASED`, with `next_development_candidate.publication_authorized=false`. No v3.1.0 tag, GitHub Release or CTAN upload is authorized.

### P0.10 status-reconciliation follow-up — PR #599 POSTMERGE_CERTIFIED 2026-11-15

[PR #599](https://github.com/tiagosombrra/abntexto-ufc/pull/599) was protected-squash merged into exact `main=5bdca831ee6a491ae5edf9f849413bf1279d7209` after reviewed head `33631ef4516c4a3b962f275d87b95c22621be50d`. That **new main SHA** passed [Static Contract #43703012684](https://github.com/tiagosombrra/abntexto-ufc/actions/runs/43703012684) (`STATIC-GATE-EVIDENCE status=PASS`, `DOCS-LINK-EVIDENCE status=PASS files=56 relative=104 fragments=1 external_unchecked=128 negative_cases=3`); [Linux Integration #43703012683](https://github.com/tiagosombrra/abntexto-ufc/actions/runs/43703012683) (`SCOPE=complete PASS=42 FAIL=0 SKIP=0`); and [Linux Release Check #43703012705](https://github.com/tiagosombrra/abntexto-ufc/actions/runs/43703012705) (`SCOPE=complete PASS=38 FAIL=0 SKIP=0`, CTAN pkgcheck 4.1.3 PASS, reproducibility and canonical reference PDF SHA-256 `23c08646726930b67ee3dd724d455d6641b79e809f09f6790172f8b1cdbc7bc4` PASS). [Exact-main receipt](https://github.com/tiagosombrra/abntexto-ufc/issues/489#issuecomment-6893871692).

External-link audit of those **128 Markdown occurrences**: **99 self-repository GitHub** (62 distinct targets), **2 upstream GitHub**, **27 non-GitHub** (18 distinct targets). No verified nonexistent destination in the inventoried targets; three existing historical GitHub Actions runs ended in FAILURE and remain identified as such, not silently promoted to PASS. The 128 count is occurrences, not distinct or all independently content-certified URLs. [Self-hosted evidence audit](https://github.com/tiagosombrra/abntexto-ufc/issues/489#issuecomment-6893063626) and [non-GitHub reachability audit](https://github.com/tiagosombrra/abntexto-ufc/issues/489#issuecomment-6892890206) preserve evidence and access restrictions. Issue #489 was reopened after an accidental closing-keyword sequence in #599's description was corrected; **P0.10 is still IN PROGRESS**.

The [PR #592 bounded R5 maintainer global editorial/visual acceptance](https://github.com/tiagosombrra/abntexto-ufc/pull/592#issuecomment-6868188102) applies only to the original **28 R5 PDFs** (972 total pages, exact source and hashes); it is **not** evidence of 972 individual page decisions, formal UFC/ABNT/linguistic review or v3.1.0 release approval. The historical R8.1 and R4 corpora require their own source-bound evidence. P0.11/P0.12 remain PENDING; v3.0.5 published source/assets remain immutable; v3.1.0 stays `UNRELEASED` with `next_development_candidate.publication_authorized=false`, and no tag, GitHub Release or CTAN upload is authorized.

### P0.10 documentation and CI contracts — partial delivery POSTMERGE_CERTIFIED 2026-11-14

[PR #597](https://github.com/tiagosombrra/abntexto-ufc/pull/597) was protected-squash merged into exact `main=3f29425852e2fd100331c592a6ff4f72017bb89f` (approved PR HEAD `2d97b7dc75a0cc2b90feedda8527ab7240616f48`). The same **post-merge main SHA** passed [Static Contract #43621568042](https://github.com/tiagosombrra/abntexto-ufc/actions/runs/43621568042), including `DOCS-LINK-EVIDENCE status=PASS files=56 relative=104 fragments=1 negative_cases=3 external_unchecked=123`; [Linux Integration #43621568077](https://github.com/tiagosombrra/abntexto-ufc/actions/runs/43621568077) (`SCOPE=complete PASS=42 FAIL=0 SKIP=0`, Web/Lite and homepage browser E2E PASS); and [Linux Release Check #43621568038](https://github.com/tiagosombrra/abntexto-ufc/actions/runs/43621568038) (`SCOPE=complete PASS=38 FAIL=0 SKIP=0`, CTAN pkgcheck 4.1.3 PASS, canonical reference and seven release-review pair provenance PASS). [Exact-main receipt](https://github.com/tiagosombrra/abntexto-ufc/issues/489#issuecomment-6887277314).

**Only the merged partial P0.10 documentation/CI slice is post-merge certified.** The new local Markdown link check does not verify 123 external URL occurrences; external link auditing, documentation semantics, institutional/normative/security consistency, and human acceptance remain separate obligations. The PR's alternative technical review explicitly identifies the executor-agent reviewer and the absence of an independent Codex result; it does not claim a completed Codex review. P0.10 remains **IN PROGRESS**; P0.11 and P0.12 remain **PENDING**. Generated v3.1.0 bundles are validation artifacts, **not** publication approval: v3.0.5 is the last published release; v3.1.0 stays `UNRELEASED` with `publication_authorized=false`, no tag/GitHub Release/CTAN upload.

### P0.9 documentation and four-language quickstarts — POSTMERGE_CERTIFIED 2026-11-14

[PR #596](https://github.com/tiagosombrra/abntexto-ufc/pull/596) was protected-squash merged to exact `main=dc605fd3646bd848902b97eb5a607ea959aaa08b`, following same-SHA source review and all premerge gates. The final `main` successfully passed [Static Contract #43597223682](https://github.com/tiagosombrra/abntexto-ufc/actions/runs/43597223682), [Linux Integration #43597223719](https://github.com/tiagosombrra/abntexto-ufc/actions/runs/43597223719) (`SCOPE=complete PASS=42 FAIL=0 SKIP=0`, real Web/Lite/browser E2E), [Linux Release Check #43597223664](https://github.com/tiagosombrra/abntexto-ufc/actions/runs/43597223664) (`SCOPE=complete PASS=38 FAIL=0 SKIP=0`, CTAN pkgcheck 4.1.3 PASS), and [four PT/EN/ES/FR quickstart PDFs #43597223691](https://github.com/tiagosombrra/abntexto-ufc/actions/runs/43597223691) (four real TeX Live 2026 jobs, PDF language, text and SHA receipts). See [the exact audit in PR #596](https://github.com/tiagosombrra/abntexto-ufc/pull/596#issuecomment-6878109711).

**P0.9 development technical closure = PASS.** The documentation guide, release boundary and four basic examples are certified as development artifacts, **not** as a formally approved UFC/ABNT submission, exhaustive PDF/UA or linguistic review. The `v3.1.0` line remains `UNRELEASED` with `publication_authorized=false`; v3.0.5 remains the last published GitHub and CTAN release. The phase P0.10 documentation audit is active, while P0.11 and P0.12 remain pending.

### P0.8 development integration and verification — 2026-11-14

The protected development merges [PR #592](https://github.com/tiagosombrra/abntexto-ufc/pull/592) (runtime and editorial R8.1 corpus correction) and [PR #595](https://github.com/tiagosombrra/abntexto-ufc/pull/595) (workflow-only recovery of frozen proof history after squash) are **MERGED**. The last audited `main` is `e4f8bf766d6213d4b390f84e4940dbfb74ad73b8`. The runtime Git blob `299293e273dcefb80256eed2e17d2557db6aae52` and original R5 generator blobs did not change during #595.

Four post-merge workflows on **that exact SHA** passed: [Static Contract #43539771114](https://github.com/tiagosombrra/abntexto-ufc/actions/runs/43539771114), [Linux Integration #43539771133](https://github.com/tiagosombrra/abntexto-ufc/actions/runs/43539771133) (`SCOPE=complete PASS=42 FAIL=0 SKIP=0`, Web/Lite/browser E2E PASS), [Linux Release Check #43539771199](https://github.com/tiagosombrra/abntexto-ufc/actions/runs/43539771199) (`SCOPE=complete PASS=38 FAIL=0 SKIP=0`, pkgcheck 4.1.3 PASS), and [integrated manuscripts #43539771126](https://github.com/tiagosombrra/abntexto-ufc/actions/runs/43539771126) (four locales + 32+32 auxiliary PDFs, 72 source-bound bounded functional identifier receipts, 10 original ZIPs/310 PDFs/4,952 SHA256 references). The R4 32-PDF corpus [#43538728177](https://github.com/tiagosombrra/abntexto-ufc/actions/runs/43538728177) passed on the preceding `main=e0c2dcc...`; the #595 CI-only merge left the R4 class and producer Git blobs identical, but did not rerun R4 on the final SHA.

The R5 development corpus [#43532245052](https://github.com/tiagosombrra/abntexto-ufc/actions/runs/43532245052) contains **28 PDFs/972 physical pages with 28/28 independently PDF/A-2b compliant** at the accepted #592 source SHA. The maintainer explicitly accepted **the presented set of 28 documents globally**, recorded in [#592 comment 6868188102](https://github.com/tiagosombrra/abntexto-ufc/pull/592#issuecomment-6868188102), not 972 individually logged page decisions, normative UFC/ABNT approval, or formal review of the four translations.

**P0.8 development technical closure = PASS**; global institutional/normative/linguistic review and the P0.10–P0.12 documentation/site/final acceptance stages remain **PENDING**; the later P0.9 source-bound certification is recorded above. Version `v3.1.0` stays `UNRELEASED` and `publication_authorized=false`; `v3.0.5` remains the last published release. The following 2026-11-13 R8.1 notes describe the **historical intermediate draft state**, not the current merge state.

### R8.1 v3.1.0 — technical PDF correction and original-byte evidence (2026-11-13)

Draft [PR #592](https://github.com/tiagosombrra/abntexto-ufc/pull/592) retains `abntexto-ufc.cls` Git blob `299293e273dcefb80256eed2e17d2557db6aae52` and a separate **72/72 source-bound, bounded functional API evidence register**; its original class `58 PASS / 14 PENDING` history stays unmodified. The new-class approval remains limited to the tested positive and negative PDF scenarios.

The preliminary editorial R8.1 review detected a reproducible [12-document orphan native-longtable row defect (#593)](https://github.com/tiagosombrra/abntexto-ufc/issues/593) in EN/ES. The editorial generator was corrected without changing the class or the R4 85-row stress corpus. The **28 original corrected PDFs** were produced at source `de99db499cbc5bb78097f415fb91e3bb3ca3128a`, GitHub [run #43467471975](https://github.com/tiagosombrra/abntexto-ufc/actions/runs/43467471975): **972 physical pages**, 12 orphan table continuation pages before / 0 after; PT 246, EN 240, ES 240, FR 246. Their actual original ZIP and document SHA256 receipts are linked by the [R8.1 reviewer packet #43469253970](https://github.com/tiagosombrra/abntexto-ufc/actions/runs/43469253970), containing 972 **PENDING** individual page decisions.

An independent [official veraPDF-2b original-byte audit #43470720979](https://github.com/tiagosombrra/abntexto-ufc/actions/runs/43470720979) confirms **28/28 conformant and 0 nonconformant** on those **exact same PDF SHA256 bytes** from reviewer packet, original report artifact `14060196996`. A subsequent 28-PDF development run on a different Git commit is distinct, even when visually equivalent. No human or institutional acceptance is inferred.

**Outstanding release gates:** R8.1 human visual/normative/linguistic inspection of 28 documents and all 972 pages, explicit responsible-maintainer acceptance tied to source/PDF SHA256, final-head green Static/Integration/Release and postmerge verification. Historic v3.0.5 assets remain immutable; v3.1.0 `UNRELEASED`, `publication_authorized=false`. No protected merge, tag, Release or CTAN submission has been authorized.

## Certified v3.0.4 publication evidence

The published source `7e176fd5472925b519d469a9a756330f4851f0b3` passed:

- Static Contract #675;
- Linux Integration #582;
- Linux Release Check #233 / run `35510145977`;
- complete regression `SCOPE=complete PASS=38 FAIL=0 SKIP=0`;
- CTAN `pkgcheck 4.1.0`;
- canonical-reference reproducibility;
- PDF/A-2b, embedded-font, Unicode and repository-PDF validation;
- seven supported-profile review preflights;
- explicit maintainer visual acceptance.

The annotated tag `v3.0.4` resolves exactly to that source SHA. GitHub Release ID `392476983` was published at `2026-09-20T15:29:02Z`.

Published release assets are immutable project evidence and must not be rebuilt or replaced:

- `abntexto-ufc-3.0.4.zip` — `137ba95ff0d8dab5fe8af6eab05d22b3cb9fd453d16d84b6beb26d090dc48cec`;
- `abntexto-ufc-template-3.0.4.zip` — `3412c0c63a85d340ec7789da509e1f6a2994efa1974207f3d79ac402a3aa159c`;
- `abntexto-ufc-overleaf-3.0.4.zip` — `4967ce1407e8b42b0a77ab688edbe9e759a64827e566f52d7864cb1f6118cf92`;
- `SHA256SUMS` — `a1aeb3f0c75449811677aaa6b11ee954cef3a253bd492433f066ba3ffea4f4d3`.

GitHub-reported asset digests were independently verified against those frozen values and matched exactly.

## Current repository lifecycle

GitHub v3.0.5 publication and all control-plane gates are complete and externally verified. Release issue #353 is completed and closed (historical v3.0.4). Release-control issue #475 is complete after PR #483, with independent CTAN 3.0.5 submission now tracked by issue #484. The candidate remains `FROZEN` as a historical publication source; current machine release marker is `PUBLISHED`, latest GitHub release v3.0.5, independent v3.1.0 development line under issue #489. `CITATION.cff` records the latest published `3.0.5` and actual publication date `2026-10-12`.

### Validation and historic continuity

- Certified exact source: Static `38052629167`, full Linux Integration `38052629234`, Linux Release `38052629238` (38/38, CTAN pkgcheck 4.1.2), Windows `38055168762`, macOS `38055168813` all PASS.
- Fresh corrected-source seven-profile maintainer ACCEPT on 2026-10-10; artifact `11670542808`. Older #474 ACCEPT of other source `407f279...` remains historical only.
- Freeze-control PR #481 merged `9e0de03d805798650bb6972f282741ff9164b301`; postmerge Static `38065763832`, full Integration `38065763807`, Linux Release `38065763818` all PASS.
- Operator-handoff documentation PR #482 merged `1e4da7b9411f11da1239ec300a8ec9105186a290`, postmerge Static `38238806274` PASS.
- Historical 3.0.4 release is retained under `release/history/v3/v3.0.4-release-candidate.json` and as `previous_published_release`; historical 3.0.3 remains separately preserved. The previous CTAN 3.0.4 submission was accepted/published 2026-09-22 under issue #356.
- Operator kit v2 initially failed PowerShell strict-mode empty list; v3 earlier failed Git refspec interpolation; both findings documented on #475. The subsequent authenticated process successfully created exact annotated tag/draft, uploaded 4 unmodified certified files, then maintainer published the existing draft. No tags or assets were rewritten.

### CTAN v3.0.5 — independently confirmed external acceptance (2026-10-13)

**CTAN 3.0.5 was SUBMITTED and then officially ACCEPTED/PUBLISHED on 2026-10-13.** The recognized maintainer provided the actual CTAN post-upload confirmation page headed **"Your contribution abntexto-ufc has been uploaded"**, timestamp **2026-10-13 11:14 CEST** (**2026-10-13 09:14 UTC**), file `abntexto-ufc-3.0.5.zip`, version `3.0.5`, destination `/macros/latex/contrib/abntexto-ufc`, license `lppl1.3c`, sender Tiago Guimarães Sombra at his recognized maintainer email. Its response states: **"Your submission will be processed soon. In case of questions we will come back to you via email."** Exact source of proof is the maintainer-provided CTAN confirmation page, recorded in GitHub issue #484 comment `6142389236`.

The previously published canonical GitHub asset ID `633747960` has SHA256 `b57e2f4f17d5a707e93a30f5fe701f0f14606fc39c01d6f09b6e8a3781e652e8`; the maintainer had independently confirmed the downloaded upload ZIP's checksum before submission. The **CTAN receipt establishes the upload, not the contents' server-side digest**. Never rebuild or replace this ZIP. **Both independent CTAN proofs have now arrived:** the CTAN team confirmed the update had been installed on its main server (email to recognized maintainer, 2026-10-13 14:30 CEST) and the public catalogue displays Version 3.0.5 (2026-10-13 17:47 CEST). Evidence: issue #484 comment `6149595933`. Therefore marker state is now `PUBLISHED/ACCEPTED`. CTAN stated that mirror propagation could take up to 24 hours and the announcement would follow; these latter events have not been independently verified. Issue #484 is closed only after this state PR and exact-main gates are completed. Release-state PR #483 is now merged and its exact-main postmerge gates are green: Static `38260799693` PASS, complete Linux Integration `38260799760` PASS (`SCOPE=complete PASS=42 FAIL=0 SKIP=0`, including Web/Lite E2E), Linux Release `38260799764` PASS (`SCOPE=complete PASS=38 FAIL=0 SKIP=0`, CTAN pkgcheck 4.1.2). The CTAN technical submission prerequisite is SATISFIED and the actual CTAN upload confirmation has been received; the formal CTAN installation confirmation and Version 3.0.5 catalogue listing are now independently verified (issue #484 comment `6149595933`). Follow issue #484 and the current `docs/RELEASE-PUBLICATION-OPERATOR.md` for the external receipt and review status.

## Authority order

When facts disagree, use this order:

1. current Git facts and GitHub release/tag state;
2. `release/v3-release-candidate.json` machine receipt;
3. this file;
4. current durable technical documentation;
5. controlled historical evidence under `docs/history/v3/` and `release/history/v3/`.

Closed Issues and historical release documents are audit evidence, not active authority.

## Historical v3.0.5 prepublication decisions — nonoperative today

The following dated Phase 10D excerpts were recorded *before* the v3.0.5 GitHub/CTAN publication. Old statements about a future tag, `UNPUBLISHED` candidate, missing approval or pending operator steps must not be interpreted as current instructions. The authoritative published-release table at the top of this file and `release/v3-release-candidate.json` take precedence. The original evidence text is preserved below without retroactive edits.

## Explicit v3.0.5 maintainer ACCEPT — 2026-10-09

The maintainer explicitly approved exact certified candidate source `407f279a78df3824b27585d0e86d688c19cd90ee` and seven-profile review artifact ID `11415094731` (digest `sha256:23193aaaacdb2af7b465e4ddae17428344d1ac1d65d5dcc1b7089cf7bb342fa4`) through issue #474. The review artifact was produced by Linux Release Check #306 / run `37467235323`, with full Static #945, Linux Integration #798, Windows #20 and macOS #12 certification.

**Human acceptance is complete; freeze and publication are not.** Issue #475 owns the next step. The current `release/v3-release-candidate.json` remains `NOT_FROZEN`, `candidate_sha=null`, `publication_authorized=false` and `UNPUBLISHED` until a separate freeze-control PR and its required gates pass. The future annotated `v3.0.5` tag must peel to the accepted source SHA, not to a subsequent documentation/control commit. The retained distribution set is artifact `11416117138`; it must be verified and reused byte-for-byte without rebuilding. The published v3.0.4 tag/assets remain immutable and CTAN v3.0.5 is a separate future operation.


## Phase 10D freeze preflight — 2026-10-10

A fresh remote reconciliation at `main=47f101129316a72815c5e2f0bb1f9223dba5a3eb` confirmed #474 ACCEPT for exact source `407f279a78df3824b27585d0e86d688c19cd90ee`, but identified a publication-metadata blocker before #475 freeze. The accepted source's `release/ctan/README.md` still declares `Release status: Unreleased` and describes 3.0.5 as an unreleased development line. `tools/build-distribution-bundles.py` copies this file verbatim into the CTAN archive. Issue #369 explicitly forbids this status in a frozen/publication-authorized candidate.

**Decision: BLOCKED, fail closed.** No control-plane-only freeze may silently certify these inconsistent publication-source bytes. Editing that README changes the previously accepted source and therefore requires selecting an updated exact source SHA, rerunning complete Static/Linux Integration/Linux Release (including CTAN, reproducibility and distribution) plus Windows/macOS portability certification, regenerating/reviewing the seven profile pairs and obtaining explicit renewed maintainer ACCEPT for the updated source/artifact pair. Existing 10B/10C receipts remain valid historical evidence for the original SHA but are not transferable to changed bytes. No tag/Release/CTAN submission is authorized. The v3.0.4 publication is untouched.

The repository metadata-consistency contract now fails closed if a frozen or publication-authorized 3.0.5 marker retains either stale CTAN README declaration; unfrozen development continues to be explicitly labelled Unreleased. The freeze-control transition and downstream #475 publication work remain pending, and the separate authenticated annotated-tag/Release-asset capability remains a later dependency. Track #475 and #369; do not bypass this by weakening tests or publishing the accepted archive with stale metadata.


## Phase 10D source-metadata correction — 2026-10-10

Current owner: issue #475 (release control) and issue #369 (CTAN metadata); PR #478 implements this bounded correction.

PR #477 was merged as `57b433bb2525e9776a5e86c7b26b8412b33268eb`. All mandatory exact-merge-SHA post-merge gates passed: Static run `38048287023`, complete Linux Integration `38048286958`, Linux Release `38048287005`. This is a certified prerequisite, not a freeze. At entry, no PR was open.

Issue #369 requires correction of the verbatim CTAN `release/ctan/README.md`. Its version metadata now reads **Prepared for publication**: the source is staged for distribution without falsely claiming GitHub Release or CTAN publication. The earlier 'unreleased maintenance development line' assertion is removed. Metadata and governance tests bind that corrected status to the explicit source-correction stage, preserving a fail-closed release control and immutable v3.0.4 receipt.

**This change creates a new source, not an approved publication candidate.** Historic #474 ACCEPT binds only exact source `407f279a78df3824b27585d0e86d688c19cd90ee` and review artifact `11415094731`; the acceptance cannot carry over to changed package bytes. The release marker stays `NOT_FROZEN`, `candidate_sha=null`, `UNPUBLISHED`, `publication_authorized=false`.

Next gate: Static, complete Linux Integration and Linux Release of the source-correction PR; only after all PASS, merge and recertify the exact new `main` SHA, plus fresh Windows/macOS portability and seven-profile review. Require renewed explicit maintainer ACCEPT on the **new** source and artifacts before a separately certified freeze-control transition. Annotated tag, GitHub Release and CTAN submission remain forbidden until their independent gates and publication capabilities exist. Published v3.0.4 tags and bytes remain immutable.


## Phase 10D corrected-source certification complete; new visual ACCEPT pending — 2026-10-10

**Source identity (binding):** corrected v3.0.5 publication-source SHA `30ff9b7bc777db28584fce7e96930e748ee1a661`, Git tree `4b2a64e5c318ef761d84364877000086d51f1664`; PR **#478** merged into `main` after head `4d1a2d8e7817ae2377bef42cc7b74a5d0bb7cd4d` passed Static `38050245712`, complete Linux Integration `38050245726` and Linux Release `38050245720`. A previously failed Static run `38050098273` required literal issue #475 traceability in release-state documentation, corrected by commit `3848be3634d768ec92feeb5aeb158315e6cb807a` without weakening tests. This remains visible in CI.

**Certified exact source:** post-merge `main` Static `38052629167` PASS, complete Linux Integration `38052629234` PASS, Linux Release `38052629238` PASS, `SCOPE=complete PASS=38 FAIL=0 SKIP=0`, CTAN pkgcheck **4.1.2 PASS**. Seven-profile review pairs: artifact `11670542808`, GitHub/downloaded ZIP SHA256 `8aaff1d8b317034470470d4acd10af20518e1ac791b3d7e8b7ba5231817f1886`; status `READY_FOR_MAINTAINER_REVIEW` / `PENDING`. Independently downloaded the ZIP, verified archive integrity and **all 14 .tex/.pdf hashes** against both its `SHA256SUMS` and `manifest.json` (seven profiles).

**Portable exact source:** PR **#479** was a disposable **DO-NOT-MERGE** harness, head `f317764917f3a82e591913692844925cfcc66ea2`, explicitly pinning build/certification checkouts to source SHA `30ff9b7bc777db28584fce7e96930e748ee1a661` with Git HEAD assertions and source-bound evidence. Windows run `38055168762`: native build and Linux PDF certification both PASS, four strict Arial/Times PDFs, Unicode extraction, font embedding, PDF/A-2b PASS; Windows evidence artifact `11670004777`, SHA256 `ac5236cb819d2a2bed3b05da7f86ce5331148e1d8492d76816b6a5bb2d6f3a30`. macOS ARM64 run `38055168813`: native pdfLaTeX/LuaLaTeX template build and Linux PDF certification both PASS, embedded fonts and PDF/A-2b PASS; macOS evidence artifact `11670744828`, SHA256 `8500a8c2dd094ac0edef60beeb1bc91c656c9cb2069999ff29f9e451d09e2d22`. Harness Static `38055168782` PASS; nonpublication Linux Integration `38055168840` was still running at receipt creation, which is not a substitute for the green complete source Linux Integration `38052629234`. PR #479 was **closed unmerged** after the platform certifications; harness commit is NEVER a publication source. The temporary validation-only branch may require external cleanup because the GitHub connector cannot delete refs.

**Independently verified distribution:** artifact `11670527758`, GitHub/downloaded ZIP SHA256 `ed4eb70d1b06e09c38e70b35d505e552c90f72c9d3cc982874b79f0f2020df1c`. All three contained v3.0.5 ZIPs verify against retained `SHA256SUMS` and pass ZIP integrity. Canonical class SHA256 across CTAN/Template/Overleaf is identically `e9dba9b3e8ab7b973e3d3788c0308082dd5267de63dae8f36c3bb1ae4aac0f27`. CTAN ZIP README explicitly says `Release status: Prepared for publication` and contains no `Unreleased` token. Inner canonical asset SHA256: CTAN `b57e2f4f17d5a707e93a30f5fe701f0f14606fc39c01d6f09b6e8a3781e652e8`; Template `a6433d7e698a8e89a39761a7ea5951b267cce2169844827410fdc958da39196a`; Overleaf `082255fddec80f6e6aeee17f6781d579d3c488c8571a456018aa3524eade7e3d`.

**State/gate:** The earlier explicit ACCEPT in issue #474 binds **only** SHA `407f279a78df3824b27585d0e86d688c19cd90ee` / historical artifact `11415094731` and does NOT transfer to the corrected source. For the seven newly certified v3.0.5 PDFs, an **explicit fresh maintainer visual ACCEPT** of exactly source `30ff9b7bc777db28584fce7e96930e748ee1a661` and artifact `11670542808` is still required. Thus the machine marker must stay `NOT_FROZEN`, `candidate_sha=null`, `UNPUBLISHED`, `publication_authorized=false`; the last published release is immutable v3.0.4. These docs are a subsequent control-plane receipt, **not** a new release source and not a request to transfer acceptance to their merge SHA.

**Next exact step:** Present the seven PDFs for human review and obtain the new unambiguous maintainer ACCEPT, or correct visual defects through a new isolated release-source PR and rerun all exact-SHA certifications. Only after human ACCEPT may a separate freeze-control PR reconcile marker/governance, pass its full gates, then use an authorized authenticated mechanism for annotated `v3.0.5` tag targeting **exactly the accepted source**, verify retained distribution bytes/digests, publish GitHub Release and separately follow up on CTAN. No tag, release upload, CTAN submission or retroactive change to v3.0.4 has occurred.


## Phase 10D — explicit corrected-source ACCEPT and controlled freeze (2026-10-10)

The maintainer has now explicitly **ACCEPTED** the seven reviewed PDFs by responding "Pode seguir, aceitos" on 2026-10-10. Issue #475 records the new and only applicable publication-source identity: exact certified commit `30ff9b7bc777db28584fce7e96930e748ee1a661` (tree `4b2a64e5c318ef761d84364877000086d51f1664`), seven-profile review artifact `11670542808` (sha256 `8aaff1d8b317034470470d4acd10af20518e1ac791b3d7e8b7ba5231817f1886`), retained distribution artifact `11670527758` (sha256 `ed4eb70d1b06e09c38e70b35d505e552c90f72c9d3cc982874b79f0f2020df1c`). The previous #474 ACCEPT binds a **different source** and is preserved as historical evidence, not reused.

Source was certified on exact SHA by Static `38052629167`, complete Linux Integration `38052629234`, Linux Release `38052629238` (38/38 and CTAN pkgcheck 4.1.2 PASS), native Windows `38055168762` and macOS ARM64 `38055168813`. All retained distribution inner ZIP checksums and seven PDF/.tex pairs were verified. The published v3.0.4 receipt is immutable.

**This PR changes only control plane:** `release/v3-release-candidate.json`, the two strict governance/metadata tests, AGENTS, RELEASE-STATE and REPOSITORY-MAINTENANCE. Candidate `FROZEN` / `candidate_sha=30ff9b7bc777db28584fce7e96930e748ee1a661` / `publication_authorized=true` / `publication_state=UNPUBLISHED`. It neither modifies publication source nor creates v3.0.5 GitHub Release/tag/CTAN entry. All Static, **complete** Linux Integration and Linux Release gates must be green on freeze-control head; verify base/head and certify post-merge main. The control-plane SHA must **never** be substituted for `30ff9b7bc777db28584fce7e96930e748ee1a661`.

**Next gate after fully green freeze:** tag `v3.0.5` as an annotated Git tag peeled **exactly** to `30ff9b7bc777db28584fce7e96930e748ee1a661` using an authenticated authorized mechanism, verify original certified assets vs recorded hashes, publish GitHub Release with only those bytes, verify server receipts, synchronize release state, then create separate CTAN follow-up. Connected GitHub connector lacks tag and Release asset mutations; do not attempt lightweight tags, substitute binaries, unverified publication or silent bypass. If those capabilities remain unavailable, stop publication and record the external CLI instructions and limitation in issue #475.


## 2026-10-12 — Phase 10D freeze-control certification complete; publication handoff

Fresh remote `main=9e0de03d805798650bb6972f282741ff9164b301`, tree `313ff9026d84b20dafe9b80e94dd3a91173f09f3`, no open PRs at reconciliation. PR #481 was squash-merged from `f7c5d70d4cc3be486d854a73ee5b5814de13bb34` after **Static `38057215827` PASS**, **complete Linux Integration `38057215816` PASS**, **Linux Release `38057215859` PASS**. The exact control-plane merge SHA then passed **Static `38065763832` PASS**, **complete Linux Integration `38065763807` PASS**, **Linux Release `38065763818` PASS**. Source `30ff9b7bc777db28584fce7e96930e748ee1a661` remains the *only* frozen/ACCEPTED publication source; newer control and documentation commits are **never** the tag target.

The root marker truthfully records `FROZEN`, exact source SHA, `publication_authorized=true`, **`publication_state=UNPUBLISHED`**. Fresh GitHub tag/release reconciliation found no `v3.0.5`; last published remains immutable `v3.0.4`. Original distribution artifact `11670527758` (run `38052629238`), outer SHA256 `ed4eb70d1b06e09c38e70b35d505e552c90f72c9d3cc982874b79f0f2020df1c`, reverified, with inner CTAN `b57e2f4f17d5a707e93a30f5fe701f0f14606fc39c01d6f09b6e8a3781e652e8`, Template `a6433d7e698a8e89a39761a7ea5951b267cce2169844827410fdc958da39196a`, Overleaf `082255fddec80f6e6aeee17f6781d579d3c488c8571a456018aa3524eade7e3d` and `SHA256SUMS` `6fcb6ce5c8c56cee4c08c5f719280bf36e8422d81950c052db63b4f142e9df95`.

**Remaining blocker:** connected GitHub tools do not create annotated tag objects or GitHub Releases/upload assets; this environment lacks authenticated GitHub CLI. Publication cannot be performed here. The reproducible operator handoff is now `docs/RELEASE-PUBLICATION-OPERATOR.md`. Only publish the retained archive bytes by authenticated local `git` / `gh`; create annotated `v3.0.5` tag peeling to source SHA, upload via draft Release, compare GitHub server SHA256 on all four assets, then publish draft and retain Release ID and timestamp. On successful remote publication, update marker/docs in a **separate** audited PR with all gates, then follow up with CTAN; never prematurely mark v3.0.5 `PUBLISHED`.
