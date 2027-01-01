# Web/Lite validator

The tracked `validator/` directory is the static Web/Lite application source. It processes selected PDF bytes in the browser; the application does not upload the PDF to a project server.

## Local/static use

Serve this directory over HTTP, for example:

```bash
python3 -m http.server 8000 --directory validator
```

Then open `http://localhost:8000/`. The application loads the pinned PDF.js 6.2.108 browser modules from the tracked `validator/vendor/pdfjs/` tree. The validator runtime does not require a CDN; PDF analysis remains local in the browser.

`validator/index.html` enforces a bounded Content Security Policy: scripts, workers and connections are same-origin only; objects, frames, base-URL changes and form submissions are denied. The only `unsafe-inline` allowance is for the single tracked CSS block; Static rejects additional style attributes, inline scripts and inline event handlers.

## Vendored PDF.js

The browser runtime pins **PDF.js / pdfjs-dist 6.2.108** under [`vendor/pdfjs/`](vendor/pdfjs/).

- `pdf.mjs` and `pdf.worker.mjs` are imported byte-for-byte from the official Mozilla PDF.js `v6.2.108` generic distribution;
- `PROVENANCE.json` records the upstream tag commit, GitHub release/asset identifiers, release-asset SHA-256 and the exact hashes/sizes of the tracked runtime files;
- `LICENSE` is the upstream Apache License 2.0 text;
- vendored runtime files are generated upstream and must not be edited manually.

The main module and worker are kept at the same pinned version. Dependency updates must import a verified official release and update the fail-closed source contract together; there is no CDN fallback.

## Normative catalog

`validator/normative-catalog.js` is generated from the authoritative `standards/catalog/catalog.json` plus `standards/catalog/precedence.json`:

```bash
python3 tools/normative_catalog.py --emit-web validator/normative-catalog.js
```

Do not edit the generated module manually. `tests/checks/validator/validator_source.py` regenerates it independently and requires byte-for-byte identity, validates JavaScript syntax and fails if any relative browser import is missing.

## Idioma da interface (pt-BR) — v3.1.0 em desenvolvimento

O site principal e o Web/Lite usam **português brasileiro** por padrão (`<html lang="pt-BR">`). Títulos, identificação dos sete perfis, três modos de validação, ações, filtros, contadores, resultado visual e legendas de situação aparecem em português. Os rótulos visuais são `Aprovado`, `Falha`, `Aviso`, `Revisão manual` e `Não aplicável`; o resultado geral diferencia aprovação com ressalvas de uma certificação normativa integral.

**Somente apresentação:** os valores dos sete tipos de documentos, dos três modos de validação, dos quatro filtros e os estados de máquina (`PASS`, `FAIL`, `WARNING`, `MANUAL REVIEW`, `NOT APPLICABLE`) **não mudaram**. O relatório JavaScript e os arquivos JSON/CSV exportados continuam contendo todos os resultados e o esquema original; os textos explicativos originados das verificações técnicas e os títulos de fontes podem permanecer no idioma de origem para garantir rastreabilidade. A interface não traduz automaticamente o idioma do PDF, as cláusulas ABNT/UFC nem a API de `labels-language` do LaTeX.

O aviso de privacidade continua explícito: o PDF é analisado **localmente e não é enviado a um servidor**. A regra do Pages builder e os testes estáticos verificam a divulgação em português, os imports locais de PDF.js e a CSP intacta. O E2E produtivo em Chromium verifica `html.lang=pt-BR`, textos e rótulos acessíveis dos controles, enumerações de valores estáveis, mapeamento visual dos estados, contagem de filtros, relatórios completos e resultado negativo para PDF fora de A4. Ele também exige zero HTTP externo e nenhuma violação da CSP.

O Web/Lite é uma avaliação automatizada parcial, **não uma homologação oficial da UFC**. PDF/A profunda, incorporação de fontes e conclusões que exigem julgamento humano permanecem sinalizadas para revisão manual.

## Result review and filters (v3.1.0 development)

After running Web/Lite on a PDF, use **Show checks** to review either the full result, **Requires attention** (FAIL, WARNING, MANUAL REVIEW), **Failures only**, or **Manual review only**. The accessible counter shows the visible subset and total. Running a new PDF analysis automatically restores **All checks**, so a prior selection cannot conceal failures in the next report.

Filters **only hide or reveal rows in the browser table**. They do not change the checks array, verdict, mandatory/optional distinction, normative sources or `normative_rule` provenance, source `proof_state`, or data downloaded through **Export JSON** / **Export CSV**. Exports still contain **all** checks even when a filtered view is selected. In particular, Deep-only PDF/A and font embedding evaluations remain MANUAL REVIEW, not PASS.

The productive browser E2E exercises each filter against both an actual valid class PDF and the controlled invalid non-A4 PDF, checks visible row statuses and counter against the canonical report, verifies report completeness and the new-analysis reset. This is an interface/accessibility enhancement, **not** a stronger ABNT/UFC/IBGE compliance claim or a change to PDF/UA support.

## Spreadsheet-safe CSV export (v3.1.0 development)

A PDF may contain adversarial metadata or text that begins with spreadsheet formula operators. Quoting a CSV field (RFC-style double quotes) does **not** by itself prevent spreadsheet software from interpreting that field as a formula. The Web/Lite `Export CSV` action now uses the local `csv-export.js` encoder to prefix an apostrophe to values whose first non-whitespace/control character is `=`, `+`, `-`, or `@`. It still doubles embedded quotes, retains UTF-8 BOM and includes **all canonical checks**, regardless of the selected report filter or interface language. This is a defensive spreadsheet-import mitigation, not a guarantee about every spreadsheet product, its import settings, or active-content execution policy.

The JSON export and the in-memory canonical report preserve the original evidence string **byte-for-byte**; only the CSV representation may add the leading apostrophe. The productive Chromium test opens a real negative-control PDF with `/Title (=1+2)` metadata, exercises the actual CSV download button, parses every exported row back to fields, and checks that the formula is neutralized in CSV but remains unchanged in the canonical report. Additional hostile input cases cover leading controls/whitespace, operator variants, embedded quotes and commas. This test also runs behind the existing network-deny proxy and CSP controls.

## Interface locale selector (v3.1.0 development, #515)

Web/Lite defaults to Brazilian Portuguese, with a keyboard-accessible selector for `pt-BR`, `en`, `es`, and `fr`. The self-contained `ui-locales.js` dictionary is used exclusively for user-facing browser copy, including labels, modes, document display names, result filters, counts, status/verdict presentation and privacy limitations. Unsupported runtime locale values and missing dictionary entries raise explicit errors.

**Cross-page language continuity (development v3.1.0):** The homepage and validator share the same narrowly scoped browser preference key, `abntexto-ufc.ui-locale`, which stores **only** one of the four display-language codes on the same origin. A valid `?lang=pt-BR|en|es|fr` URL takes precedence over that preference, then the stored preference, then PT-BR. An invalid **explicit** URL parameter safely renders PT-BR without overwriting the stored preference. Language selector changes update the current-page URL (same-origin History API) and two homepage links to the validator, so reloads, copied links and new tabs retain the selection. When localStorage or History is unavailable, language changes and URL-based navigation continue without a network service; with neither persistence channel available, PT-BR remains the safe default. The standalone `validator/` HTTP setup still works without the homepage.

No PDF bytes, personal information, validation results, normative evidence or report fields are stored by the language-preference logic. Machine-facing check IDs, status/verdict tokens, document profiles, normative catalog source descriptions and JSON/CSV report fields are unchanged. Technical check evidence intentionally stays in its original language. Browser locale selection does not change PDF language, LaTeX `labels-language`, institutional legal conditions, or PDF/UA claims.

The productive Chromium E2E exercises all four locales over the *same* real positive and non-A4 negative PDFs, comparing canonical checks and verdicts with the Portuguese baseline (apart from generation timestamps), checking localized labels and counters and rejecting invalid locale choices. A separate homepage browser test verifies **homepage → validator → homepage** transitions, reloads, invalid URL/storage values, storage-denied behavior, preserved canonical download links, and zero external HTTP/CSP violations. Only a non-draft PR triggers the full scoped Linux Integration; a green draft-only skip is **not** certification. The full `main` push still requires 42/42 complete checks.

## Responsive layout and keyboard report navigation (v3.1.0 development)

The productive Web/Lite result table is a **named, keyboard-focusable scroll region** (`role="region"`, `tabindex="0"`), because its six-column technical report can exceed a narrow mobile viewport. The accessible region name follows the active PT-BR/EN/ES/FR interface language, without translating normative source evidence or canonical JSON/CSV exports. Keyboard focus gets an explicit high-contrast outline on form controls, buttons, disclosure summaries and the scroll region. The form and result summary use minimum-zero responsive grid tracks, allow long filenames to wrap and prevent horizontal document overflow; the report itself remains horizontally scrollable.

The productive Chromium checks on the assembled Pages package cover CSS viewport widths **320, 375, 768 and 1440 pixels**, visible controls and document overflow, actual WebDriver `Tab` focus progression, explicit focus indication, the named report region and arrow-key horizontal scrolling. The validator E2E still runs with real positive/negative PDFs, all four interface dictionaries and the deny-network/CSP monitors; the homepage smoke separately checks the same viewport matrix and CTA keyboard focus. These are **bounded browser regressions**, not a complete WCAG 2.2 contrast/reflow audit, assistive-technology certification, institutional approval or PDF/UA proof.

## Recoverable validation and accessible error states (v3.1.0 development)

The Web/Lite interface provides a localized **live status** (`role="status"`) and an **inline error message** (`role="alert"`) for all four interface languages. Missing-file and unreadable/invalid-PDF errors do not open browser-modal alerts. Parser exception messages are retained only in the local browser console; they are **not** copied into the page, exported, persisted or submitted to a server.

Changing the PDF or any validation setting invalidates the prior report immediately, hides its summary/table, disables JSON/CSV/print exports and resets the filter. Starting another analysis also clears prior results. An incompatible `external-cover-first` + `single-sided` combination receives specific **four-language setting guidance** before parsing; a one-page real PDF used with external-cover accounting receives a separate actionable two-page requirement. Other unknown parser errors remain generic, with no raw technical details displayed. If a PDF cannot be parsed, its error is announced accessibly; the old report remains unavailable. Selecting a valid PDF again restores the report and its exports after a successful analysis. A monotonic analysis generation prevents an asynchronous result for an obsolete file or setting from replacing a newer user choice. Switching interface language translates the current status/error without changing canonical check IDs, verdicts or export schema.

The real packed-Pages Chromium E2E covers a successful PDF followed by changed settings, no selected file (PT/EN/ES/FR), incompatible cover/printing options, a real one-page cover-accounting negative, a deliberately unreadable PDF and recovery with the same source-bound real positive PDF. It asserts **zero stale exports**, no modal alerts or raw parser text, correct live/alert roles and unchanged recovered canonical machine results. This bounded recovery test does not certify arbitrary corrupt-PDF security, exhaustive parser fuzzing, official normative compliance or human accessibility acceptance.


## Rendered contrast smoke (v3.1.0 development)

The homepage and Web/Lite validator keep the same layouts and canonical report semantics while tightening three visible contrasts: the homepage's gold focus outline now uses a darker amber, the locale/PDF form boundaries use a darker grey-blue, and the homepage footer is legible against its actual page background. The productive Chromium suites measure **computed rendered CSS colors**, rather than assuming that a `:focus-visible` rule or a 3 px outline alone establishes visibility. The scoped smoke verifies sampled normal text at **4.5:1 minimum**, and sampled input borders and keyboard focus outlines at **3:1 minimum**, including the real Tab transition and both page backgrounds. Opaque `rgb()` colors are required by the probe so unsupported transparent/composited colors fail the check instead of receiving fictitious passing ratios.

This is a limited regression around selected text, buttons, input boundaries and keyboard focus, **not** full-page WCAG 2.2 conformance, large-text classification, exhaustive state/contrast testing, assistive-technology testing or human visual/institutional acceptance. It does not alter LaTeX, PDFs, canonical JSON/CSV columns, validation verdicts, the normative catalog, server interactions or release authorization.

## Bidirectional site navigation (v3.1.0 development)

In the published Pages **development site**, the Web/Lite header offers a native keyboard-accessible **return to project website** link. Its same-origin relative URL is `../?lang=<locale>`, with the locale always selected from the four whitelisted interface codes PT-BR, EN, ES and FR. Switching the validator's interface language updates its link text and destination immediately; a direct `validator/?lang=` link also sets the correct return URL on first render. The homepage's existing two language-aware validator links complete the round trip. The return link never adds user document data, report output or settings to the URL, and navigation is initiated **only** when the user activates the link.

A validator served standalone at its own origin root (`/` or `/index.html`, without the bundled project homepage) automatically **hides** the unavailable return link; local PDF validation remains operational. Other deployments that preserve the `validator/` folder hierarchy should serve the homepage at the parent path to activate the return link.

The packaged Pages Chromium test exercises site → validator → site → validator in all four languages using real link clicks, same-origin and whitelisted query assertions, a visible keyboard focus outline, and unchanged locale storage/CSP/no-external-network rules. This verifies the browser route and accessibility attributes, **not** independent assistive-technology or full WCAG certification. The validator's report, JSON/CSV machine schema, normative catalog and PDF data flow are unaffected.

## Browser regression

The Linux Integration `web-lite` scope compiles a real reference PDF, assembles the same `_site/validator` tree used by GitHub Pages, opens that productive package in headless Chrome, selects/uploads the PDF and runs the same `analyze` path used by the button. It then repeats the UI flow with a valid non-A4 negative PDF.

On a Web/Lite-only PR, the scoped TeX integration suite must explicitly prepare the canonical reference PDF, the six non-article profile PDFs (feeding five genuine positive/negative document-type artifacts) and two class-rendered duplex-margin PDFs **before** the browser stage. This is selected as `validator-source`, `web-lite-positive`, `profiles`, and `pdf-geometry` with their real dependencies; it is not a synthetic test fixture or an exemption. The static CI contract fails if those prerequisites are removed. On a `main` push the full 42-check suite is still mandatory.

The browser is run behind a loopback deny proxy with external DNS/background network disabled. Performance logs must show zero HTTP(S) requests outside the local test origin, and browser logs must show zero CSP violations. This proves that page load and both PDF analyses do not require external network access; there is no CDN fallback.

CLI/Deep uses qpdf with JSON support to read the PDF catalog language and actual bookmarks, including when the PDF uses object streams. Without qpdf, those two checks report manual review; the other checks still run.

The E2E requires Web/Lite to keep Deep-only `font.embedded` and `pdfa.deep` in `MANUAL REVIEW`; only CLI/Deep may certify those checks automatically.

For local reproduction after a canonical/reference PDF exists, assemble the Pages package and run the same browser harness explicitly:

```bash
sh tools/ci/build-pages-site.sh
python3 tests/integration/validator/web-lite-e2e.py \
  --pdf artifacts/validation/web-lite-positive.pdf \
  --profile portable \
  --site-root _site/validator \
  --evidence /tmp/abntexto-ufc-web-lite/web-lite-e2e.json
```

The harness requires Chrome/Chromium plus a compatible `chromedriver`. It writes the JSON evidence next to a verbose `web-lite-chromedriver.log`; both should be retained when diagnosing a browser-startup failure. In CI, the `web-lite` Linux Integration scope owns this execution and stores host-side evidence under `runner.temp`.

The repository tracks `.github/workflows/pages.yml` to publish `site/` together with this `validator/` tree from canonical `main`. The Pages workflow owns deployment evidence, while the Linux Integration `web-lite` scope owns browser-level regression of the productive validator UI.
