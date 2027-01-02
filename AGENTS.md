# AGENTS.md — Repository Bootstrap and Control Rules

This repository uses fail-closed state reconciliation. Current Git facts and current machine-readable state are authoritative; historical documents and prior conversation context are not.

## Mandatory session bootstrap

Before changing code, tests, standards, workflows, documentation, release metadata or publication state:

1. resolve the actual branch, HEAD and `origin/main` dynamically;
2. read `docs/RELEASE-STATE.md` and `release/v3-release-candidate.json`;
3. inspect current GitHub tags/releases only when publication facts are relevant;
4. consult `docs/history/v3/` and `release/history/v3/` only for historical evidence;
5. never treat a closed Issue or historical release document as current authority.

Priority on disagreement: **current Git/GitHub facts > machine release receipt > `docs/RELEASE-STATE.md` > current technical policy > controlled historical evidence > prior chat or memory**.

## Current repository state

| Fact | Current state |
|---|---|
| Published release | `v3.0.5` — 2026-10-12T12:42:11Z |
| Published v3.0.5 source | `30ff9b7bc777db28584fce7e96930e748ee1a661` — annotated tag object `a3648d5b1ff572f502bb25ef11dc534df7a664d4` |
| GitHub Release ID | `410584912` |
| Canonical branch | `main`; resolve SHA dynamically |
| Repository lifecycle | GitHub v3.0.5 `PUBLISHED` and fully certified on main `70398eb3a462e137433e217f0864da7d96ac4b44`; CTAN v3.0.5 `PUBLISHED/ACCEPTED` on the main CTAN server, 2026-10-13, verified by maintainer email and official catalogue, tracked in issue #484 |
| Active development line | `v3.1.0` — selected under issue #489, `FROZEN`; GitHub publication authorized, pending control CI; CTAN not authorized |
| Completed GitHub release-control | issue #475 / PR #483; metadata correction issue #369 completed; source issue #471 / PR #472 historical |
| Completed v3.0.4 release issue | issue #353 |
| CTAN follow-up | issue #484 — v3.0.5 `PUBLISHED/ACCEPTED` (official CTAN team installation confirmation dated 2026-10-13 and catalogue listing Version 3.0.5; mirror propagation and announcement not independently confirmed), exact canonical GitHub asset ID `633747960` SHA256 `b57e2f4f17d5a707e93a30f5fe701f0f14606fc39c01d6f09b6e8a3781e652e8`; issue #356 is completed historical v3.0.4 |
| Repository maintenance roadmap | issue #359 — active; current map in `docs/REPOSITORY-MAINTENANCE.md` |
| Selected next development line | v3.1.0 FROZEN (#489), v3.0.5 GitHub/CTAN receipts immutable, no inherited release approval |
| Workflow lifecycle | Static Contract, Linux Integration, Linux Release Check and Pages are permanent distinct workflows |
| Branch hygiene | `main` plus only active short-lived PR branches; merged heads auto-delete |

Publication-state PR #483 was squash merged as `70398eb3a462e137433e217f0864da7d96ac4b44` (tree `54e221ec34a61c9c5b7b691b9e41b19f634a55a9`). Its exact merged commit passed Static `38260799693`, **full** Linux Integration `38260799760` (`SCOPE=complete PASS=42 FAIL=0 SKIP=0`, including Web/Lite E2E), Linux Release Check `38260799764` (`SCOPE=complete PASS=38 FAIL=0 SKIP=0`, CTAN pkgcheck 4.1.2). These are mandatory release-closeout receipts, not a CTAN submission confirmation. CTAN `v3.0.5` was submitted through the recognized-maintainer CTAN upload form at 2026-10-13 11:14 CEST (issue #484 comment `6142389236`). It is now **PUBLISHED/ACCEPTED**: Petra Rübe-Pugliese of the CTAN team confirmed installation on the main server in her 2026-10-13 14:30 CEST email, and the official public package page displays Version 3.0.5 (issue #484 comment `6149595933`). CTAN indicated up to 24 hours for mirror propagation and a later announcement; neither is claimed verified yet. Historical GitHub tag/assets and accepted source remain immutable.

Published version tags/releases and their assets must never be rewritten, retargeted or rebuilt. The independent v3.1.0 branch identifies unreleased code in Makefile/class/CTAN draft source while CITATION.cff correctly stays at latest published v3.0.5. Do not inherit human acceptance from older sources. Any future runtime/public-API change belongs to a newly selected unreleased development line.

The current technical checkpoint, maintainer decisions and remaining exact-source/documentary gates are recorded in the linked UFC plan. R07 passed all 22 PR workflows; a green PR is not publication, and institutional endorsement requires its own evidence. Preserve the frozen source and original assets. The maintainer authorized GitHub publication on 2027-01-02; actual publication requires exact protected control-plane certification. CTAN remains separately unauthorized.

## Active and historical authority

### UFC convergence (#629) — current checkpoint 2027-01-01

The maintainer requires the final rendered PDF to converge with the three official UFC Word models and the ten listed ABNT standards before release. Follow [the UFC convergence plan](docs/UFC-CONFORMANCE-PLAN.md) and [issue #629](https://github.com/tiagosombrra/abntexto-ufc/issues/629) before continuing release preparation. The earlier tutorial-content contract below is a historical/current baseline to be explicitly reconciled in UFC-02: changing the **actual maintained template content**, not only test fixtures, is mandatory. Preserve an exact-content private comparison corpus (original text, metadata, images, tables, references and other applicable elements); publish full institutional material only with permission. Never commit licensed standards, proprietary fonts, original third-party Word/PDF binaries or generated PDFs. Do not silently weaken the 15–35-page tutorial gate or public API: review and change the contract together with the actual content and distribution tests where necessary. Preserve existing scoped proofs; no historical approval or green CI implies UFC acceptance. Begin with Portuguese three-model equivalence, then seven profiles/four languages and final exact-source review. v3.1.0 is FROZEN and GitHub publication is explicitly authorized pending protected control certification. CTAN is separately unauthorized. Do not merge concurrent branches or substitute newly built release bytes.

Current authority consists of:

- `docs/RELEASE-STATE.md`;
- `release/v3-release-candidate.json`;
- current durable technical documentation;
- current GitHub tag/release state when publication facts are being verified.

Historical v3 engineering evidence belongs under `docs/history/v3/`. Historical machine state belongs under `release/history/v3/`. Historical receipts may preserve obsolete paths, issue numbers, phase names and release states as evidence, but they do not override current facts.

## Progress documentation discipline

A material advance changes runtime, evidence, repository lifecycle, validation state, repository taxonomy or release readiness. Every material advance must leave an exact commit/PR receipt, executed checks with classification, and unresolved findings carried forward explicitly.

Repository-wide maintenance is currently mapped by `docs/REPOSITORY-MAINTENANCE.md` and issue #359. Update that map when a phase begins, completes, is superseded or discovers a material dependency. Do not advance to a structural move merely because the previous implementation commit exists; reconcile the durable map and current `main` first.

Failed checks remain part of the audit trail after successful reruns. Do not rewrite history to make a sequence appear uniformly green.

## Canonical TCC/reference rules

The canonical undergraduate artifact is rooted at `template/main.tex` and is a compact TCC tutorial, not the exhaustive API/normative manual. Its five sequential chapter files are:

`1-introduction.tex`, `2-theoretical-background.tex`, `3-methodology.tex`, `4-results.tex`, and `5-conclusion.tex`.

Responsibilities remain separated:

- `template/` teaches by realistic use;
- `docs/USER-GUIDE.md` explains workflow and normative/institutional context;
- `docs/COMMAND-REFERENCE.md` documents the public configuration/command/environment surface;
- `standards/` owns machine normative traceability;
- `tests/` owns exhaustive regression and edge-case coverage.

The canonical tutorial PDF is budgeted at 15–35 pages by integration gates. Do not re-expand it merely to carry maintainer documentation or test coverage.

## Distribution contract

The distribution contract is surface-specific and fail-closed:

- **CTAN:** no UFC coat-of-arms asset, no proprietary Microsoft font files, minimal example uses `coat-of-arms=false`;
- **Template:** include exactly `assets/institutional/ufc-coat-of-arms.png`, preserve canonical `coat-of-arms=true`, and embed a reference PDF generated from that exact source;
- **Overleaf:** include the same institutional PNG, preserve canonical `coat-of-arms=true`, include the pinned `abntexto.cls`, and embed the same reference PDF;
- no distribution surface may contain proprietary Microsoft font files.

Use the existing `tools/build-public-bundles.py` / `tools/build-distribution-bundles.py` pipeline until a separately reviewed runtime/package architecture change explicitly replaces it.

Distribution regression must extract Template and Overleaf, rebuild their exact source deterministically, and compare the rebuilt PDF with the embedded `abntexto-ufc-reference.pdf`. The CTAN archive remains the intentionally sanitized surface.

## Release-state policy

There is exactly one root machine receipt path: `release/v3-release-candidate.json`.

The current GitHub release is **published v3.0.5**, distinct from the source-authoritative freeze-control and documentation commits:

- `lifecycle = published-release-marker`, `schema_version = 29`;
- `release_line = 3.0.5`, `candidate_state = FROZEN`, `candidate_sha = 30ff9b7bc777db28584fce7e96930e748ee1a661`;
- `publication_authorized = true`, `publication_state = PUBLISHED`, `active_development_line = null`;
- GitHub Release ID `410584912`, published `2026-10-12T12:42:11Z`, `draft=false`;
- annotated tag `v3.0.5`, Git object `a3648d5b1ff572f502bb25ef11dc534df7a664d4`, peeled commit `30ff9b7bc777db28584fce7e96930e748ee1a661`;
- exact seven-profile review `11670542808` approved 2026-10-10; certified distribution artifact `11670527758`;
- all four immutable GitHub assets server-side SHA256 verified (see `docs/RELEASE-STATE.md`);
- GitHub publication COMPLETE. CTAN v3.0.5 `NOT_SUBMITTED`, previous confirmed CTAN v3.0.4 still published/accepted under issue #356;
- issue #475 owns release-control closeout; #369 handles CTAN metadata requirements; no next development line selected.

Do not rewrite either published v3.0.4 or v3.0.5 assets/tags. The `main` publication-state control commit is **not** the `v3.0.5` source SHA.

The embedded published-release receipt for v3.0.4 remains immutable and continues to bind source `7e176fd5472925b519d469a9a756330f4851f0b3`, Static #675, Linux #582, Linux Release run `35510145977`, CTAN `pkgcheck 4.1.0`, explicit maintainer visual acceptance, annotated tag identity and published asset digests.

Historically, Phase 10B finalized the release source; subsequent exact-source validation, human ACCEPT, freeze PR #481 and published GitHub Release #410584912 completed those dependencies.

Completed release machine receipts belong under `release/history/v3/`; completed publication narrative belongs under `docs/history/v3/release/`. The exact published CTAN archive for v3.0.4 was submitted on 2026-09-20 under issue #356; the official CTAN-ann update confirmed v3.0.4 publication on 2026-09-22. The submitted bytes remain immutable and must not be rebuilt or replaced.

Changing the root marker is a deliberate release-control event and forces complete validation. Historical machine state under `release/history/v3/` must never trigger candidate semantics.

## Release invariant

A release candidate must bind technical certification, generated artifacts, maintainer visual acceptance, tag and publication bytes to one immutable source SHA:

```text
certified source SHA == visually approved source SHA == tagged source SHA == source SHA of published release bytes
```

A subsequent control or documentation commit does not become the publication source unless it independently undergoes the full release process.

GitHub publication and CTAN submission are separate operations. A delayed CTAN submission must use the already-certified canonical archive from the corresponding published release and must not justify rebuilding release bytes.

## Repository hygiene rule

Active paths must describe current supported state. Closed phase/version control documents must either:

- move into controlled `docs/history/v3/` or `release/history/v3/` namespaces with explicit historical classification; or
- be removed from the active tree while remaining recoverable through Git history.

Generated PDFs/ZIPs, build products, editor state, CI downloads, publication kits and temporary assets must never be tracked. Local release/audit material belongs under ignored `.release/`.

Short-lived PR branches must disappear after merge. TODO/FIXME markers and stale active-path references are blockers unless explicitly documented as intentional test fixtures.

Structural taxonomy changes must preserve semantic identity independently of directory depth. Movable static/integration entrypoints use `tests/path_resolver.py`; machine normative authorities use `tools/repository_paths.py`. Do not create duplicate compatibility copies merely to preserve an old path: ambiguity must fail closed and callers must be migrated to the canonical resolver or updated atomically with the owning move.

## Runtime-source architecture changes

The current project-owned runtime is one canonical `abntexto-ufc.cls`. Runtime-source changes must:

1. remain inside the active unreleased development line;
2. preserve the public API and rendered behavior unless a reviewed versioned change explicitly says otherwise;
3. prove source/package equivalence through the required Static, Linux Integration and Linux Release checks;
4. keep one project runtime source of truth;
5. never modify already-published tags or release assets.

## Fail-closed rule

If a required fact cannot be established from current Git state, active machine state, current evidence or reviewed source material, record the ambiguity and stop that advancement. Automated success never substitutes for explicit maintainer visual approval when a release gate requires it.

## Historical v3.0.5 prepublication decisions — nonoperative today

The following dated Phase 10D entries reproduce original decision and CI evidence *before* v3.0.5 publication. They intentionally contain once-true phrases such as `UNPUBLISHED`, `NOT_FROZEN`, or “next gate”; **none overrides** the current `PUBLISHED/ACCEPTED` v3.0.5 table above, the live machine marker, or the independent v3.1.0 publication prohibition. Do not execute historical tag/upload instructions a second time.

## v3.0.5 explicit maintainer ACCEPT receipt

The maintainer explicitly recorded `ACCEPT` on 2026-10-09 for certified source `407f279a78df3824b27585d0e86d688c19cd90ee` and retained seven-profile review-pair artifact `11415094731` (digest `sha256:23193aaaacdb2af7b465e4ddae17428344d1ac1d65d5dcc1b7089cf7bb342fa4`). Issue #474 is closed; #475 owns freeze/tag/publication.

This receipt does **not** modify the current machine marker: the candidate remains `NOT_FROZEN`, `candidate_sha=null`, `UNPUBLISHED` and publication unauthorized until an independent freeze-control PR passes the full required gates. The approved publication source remains the exact earlier SHA even after future documentation/control commits. No v3.0.5 tag or GitHub Release exists yet.


## Phase 10D freeze preflight — 2026-10-10

A fresh remote reconciliation at `main=47f101129316a72815c5e2f0bb1f9223dba5a3eb` confirmed #474 ACCEPT for exact source `407f279a78df3824b27585d0e86d688c19cd90ee`, but identified a publication-metadata blocker before #475 freeze. The accepted source's `release/ctan/README.md` still declares `Release status: Unreleased` and describes 3.0.5 as an unreleased development line. `tools/build-distribution-bundles.py` copies this file verbatim into the CTAN archive. Issue #369 explicitly forbids this status in a frozen/publication-authorized candidate.

**Decision: BLOCKED, fail closed.** No control-plane-only freeze may silently certify these inconsistent publication-source bytes. Editing that README changes the previously accepted source and therefore requires selecting an updated exact source SHA, rerunning complete Static/Linux Integration/Linux Release (including CTAN, reproducibility and distribution) plus Windows/macOS portability certification, regenerating/reviewing the seven profile pairs and obtaining explicit renewed maintainer ACCEPT for the updated source/artifact pair. Existing 10B/10C receipts remain valid historical evidence for the original SHA but are not transferable to changed bytes. No tag/Release/CTAN submission is authorized. The v3.0.4 publication is untouched.

The repository metadata-consistency contract now fails closed if a frozen or publication-authorized 3.0.5 marker retains either stale CTAN README declaration; unfrozen development continues to be explicitly labelled Unreleased. The freeze-control transition and downstream #475 publication work remain pending, and the separate authenticated annotated-tag/Release-asset capability remains a later dependency. Track #475 and #369; do not bypass this by weakening tests or publishing the accepted archive with stale metadata.


## Phase 10D source-metadata correction — 2026-10-10

PR #477 was merged as `57b433bb2525e9776a5e86c7b26b8412b33268eb`. All mandatory exact-merge-SHA post-merge gates passed: Static run `38048287023`, complete Linux Integration `38048286958`, Linux Release `38048287005`. This is a certified prerequisite, not a freeze. At entry, no PR was open.

Issue #369 requires correction of the verbatim CTAN `release/ctan/README.md`. Its version metadata now reads **Prepared for publication**: the source is staged for distribution without falsely claiming GitHub Release or CTAN publication. The earlier 'unreleased maintenance development line' assertion is removed. Metadata and governance tests bind that corrected status to the explicit source-correction stage, preserving a fail-closed release control and immutable v3.0.4 receipt.

**This change creates a new source, not an approved publication candidate.** Historic #474 ACCEPT binds only exact source `407f279a78df3824b27585d0e86d688c19cd90ee` and review artifact `11415094731`; the acceptance cannot carry over to changed package bytes. The release marker stays `NOT_FROZEN`, `candidate_sha=null`, `UNPUBLISHED`, `publication_authorized=false`.

Next gate: Static, complete Linux Integration and Linux Release of the source-correction PR; only after all PASS, merge and recertify the exact new `main` SHA, plus fresh Windows/macOS portability and seven-profile review. Require renewed explicit maintainer ACCEPT on the **new** source and artifacts before a separately certified freeze-control transition. Annotated tag, GitHub Release and CTAN submission remain forbidden until their independent gates and publication capabilities exist. Published v3.0.4 tags and bytes remain immutable.


### Phase 10D source PR #478 — validation iteration

PR #478 head initially `17d13433f450b120016c397897eafbd30a0238b1` failed Static Contract run `38050098273` because `docs/RELEASE-STATE.md` lacked the explicit token `issue #475` required by `phase_governance.py`. The error is retained, not bypassed. Commit `3848be3634d768ec92feeb5aeb158315e6cb807a` repaired the active ownership wording. This follow-up binds the now-assigned PR #478 into machine release metadata and the regression contract, so future CI runs use one consolidated corrected PR head. The required gates are **not yet certified** and this PR must not merge until current head Static, complete Linux Integration and Linux Release are all PASS.

No version tag, GitHub release, CTAN update, runtime/API/template change or acceptance transfer is authorized.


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
