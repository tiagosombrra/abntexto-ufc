\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{abntexto-ufc}[2026/10/13 v3.1.0 UFC academic document class]

% Historical UFC template: Ednardo Moreira Rodrigues and Alan Batista de Oliveira.
% Historical v2 redesign and maintenance: Tiago Guimarães Sombra.
% Historical lineage adapted from ueceTeX2 by Thiago Nascimento.
% Distributed under LPPL 1.3c or later; see LICENSE.
% LPPL maintenance status: maintained.
% Current Maintainer: Tiago Guimarães Sombra.
% CTAN Work identity: release/ctan/README.md.
% Normative policy and current technical basis: docs/NORMATIVE-BASE.md.
% Always target the latest applicable ABNT edition.

\LoadClass[12pt]{abntexto}

\makeatletter
\@ifclasslater{abntexto}{2026/05/07}{}{%
  \ClassError{abntexto-ufc}
    {abntexto 1.1 or newer is required}
    {Update the TeX distribution before compiling abntexto-ufc.}%
}
\makeatother

% NBR 6023:2025 requires repeated authorship to be rendered explicitly.
\PassOptionsToPackage{repeatfields=true}{biblatex}


% ============================================================================
% Core configuration
% ============================================================================

% Normative mapping: docs/NORMATIVE-BASE.md.

\RequirePackage{iftex}
\RequirePackage[english,brazilian]{babel}
% Optional Babel locales: do not break legacy PT/EN builds on minimal
% TeX installations. Foreign-language PDF builds need the matching .ldf.
\IfFileExists{spanish.ldf}{\babelprovide[import]{spanish}}{}
\IfFileExists{french.ldf}{\babelprovide[import]{french}}{}
\RequirePackage{microtype}
% On short (ragged-bottom) pages, keep notes at the bottom of the text
% block instead of immediately below the preceding paragraph.
\RequirePackage[bottom]{footmisc}

\ExplSyntaxOn

\tl_new:N \g_ufc_document_type_tl
\tl_new:N \g_ufc_print_mode_tl
\tl_new:N \g_ufc_labels_language_tl
\tl_gset:Nn \g_ufc_labels_language_tl {pt}
\bool_new:N \g_ufc_labels_language_explicit_bool
\tl_new:N \g_ufc_document_language_tl
\tl_gset:Nn \g_ufc_document_language_tl {pt}
\bool_new:N \g_ufc_document_language_explicit_bool
\bool_new:N \g_ufc_project_type_explicit_bool
\prop_new:N \g_ufc_summary_seen_prop
\prop_new:N \g_ufc_summary_headings_prop
\prop_new:N \g_ufc_summary_keywords_prop
\prop_gset_from_keyval:Nn \g_ufc_summary_headings_prop
  {pt={Resumo},en={Abstract},es={Resumen},fr={Résumé}}
\prop_gset_from_keyval:Nn \g_ufc_summary_keywords_prop
  {pt={Palavras-chave},en={Keywords},es={Palabras~clave},fr={Mots-clés}}
\tl_new:N \g_ufc_cover_mode_tl
\bool_new:N \g_ufc_catalog_card_bool
\bool_new:N \g_ufc_coat_of_arms_bool
\prop_new:N \g_ufc_metadata_prop
% Metadata can be changed with public \ufcsetup before the first PDF page.
% Protect against late anonymity transitions after serialized pages exist.
\bool_new:N \g_ufc_pdf_document_started_bool
\bool_new:N \g_ufc_pdf_first_page_shipped_bool
\tl_new:N \l_ufc_pdf_previous_type_tl

\bool_new:N \g_ufc_institution_explicit_bool
\bool_new:N \g_ufc_submission_entity_explicit_bool

% Additive display labels: neither document language nor ABNT rules change.
\prop_new:N \g_ufc_heading_labels_prop
\prop_gset_from_keyval:Nn \g_ufc_heading_labels_prop
  {
    pt/acknowledgments = {Agradecimentos},
    pt/errata = {Errata},
    pt/illustrations = {Lista~de~Ilustrações},
    pt/figures = {Lista~de~Figuras},
    pt/tables = {Lista~de~Tabelas},
    pt/text-tables = {Lista~de~Quadros},
    pt/abbreviations = {Lista~de~Abreviaturas~e~Siglas},
    pt/symbols = {Lista~de~Símbolos},
    pt/contents = {Sumário},
    en/acknowledgments = {Acknowledgments},
    en/errata = {Errata},
    en/illustrations = {List~of~Illustrations},
    en/figures = {List~of~Figures},
    en/tables = {List~of~Tables},
    en/text-tables = {List~of~Text~Tables},
    en/abbreviations = {List~of~Abbreviations~and~Acronyms},
    en/symbols = {List~of~Symbols},
    en/contents = {Contents},
    es/acknowledgments = {Agradecimientos},
    es/errata = {Fe~de~erratas},
    es/illustrations = {Lista~de~Ilustraciones},
    es/figures = {Lista~de~Figuras},
    es/tables = {Lista~de~Tablas},
    es/text-tables = {Lista~de~Cuadros},
    es/abbreviations = {Lista~de~Abreviaturas~y~Siglas},
    es/symbols = {Lista~de~Símbolos},
    es/contents = {Índice~general},
    fr/acknowledgments = {Remerciements},
    fr/errata = {Errata},
    fr/illustrations = {Liste~des~illustrations},
    fr/figures = {Liste~des~figures},
    fr/tables = {Liste~des~tableaux},
    fr/text-tables = {Liste~des~encadrés},
    fr/abbreviations = {Liste~des~abréviations~et~sigles},
    fr/symbols = {Liste~des~symboles},
    fr/contents = {Table~des~matières}
  }
\cs_generate_variant:Nn \prop_item:Nn { Ne }
\cs_new:Npn \ufc_label:n #1
  {
    \prop_item:Ne \g_ufc_heading_labels_prop
      { \tl_use:N \g_ufc_labels_language_tl / #1 }
  }


% Canonical translatable institutional phrases; names of universities,
% degrees, people and programs remain user-supplied official metadata.
% Translations are descriptive; institutional approval is a separate gate.
\prop_new:N \g_ufc_document_text_prop
\prop_gset_from_keyval:Nn \g_ufc_document_text_prop
  {
    pt/advisor-male = {Orientador},
    en/advisor-male = {Advisor},
    es/advisor-male = {Director},
    fr/advisor-male = {Directeur~de~recherche},
    pt/advisor-female = {Orientadora},
    en/advisor-female = {Advisor},
    es/advisor-female = {Directora},
    fr/advisor-female = {Directrice~de~recherche},
    pt/coadvisor-male = {Coorientador},
    en/coadvisor-male = {Co-advisor},
    es/coadvisor-male = {Codirector},
    fr/coadvisor-male = {Codirecteur~de~recherche},
    pt/coadvisor-female = {Coorientadora},
    en/coadvisor-female = {Co-advisor},
    es/coadvisor-female = {Codirectora},
    fr/coadvisor-female = {Codirectrice~de~recherche},
    pt/approved-on = {Aprovada~em},
    en/approved-on = {Approved~on},
    es/approved-on = {Fecha~de~aprobación},
    fr/approved-on = {Date~d'approbation},
    pt/examining-committee = {BANCA~EXAMINADORA},
    en/examining-committee = {EXAMINING~COMMITTEE},
    es/examining-committee = {TRIBUNAL~EXAMINADOR},
    fr/examining-committee = {JURY~D'EXAMEN},
    pt/volume = {VOLUME},
    en/volume = {VOLUME},
    es/volume = {VOLUMEN},
    fr/volume = {VOLUME},
    pt/undergraduate-program-line = {Curso~de~Graduação~em},
    en/undergraduate-program-line = {Undergraduate~Program~in},
    es/undergraduate-program-line = {Programa~de~Grado~en},
    fr/undergraduate-program-line = {Programme~de~licence~en},
    pt/specialization-program-line = {Curso~de~Especialização~em},
    en/specialization-program-line = {Specialization~Program~in},
    es/specialization-program-line = {Programa~de~Especialización~en},
    fr/specialization-program-line = {Programme~de~spécialisation~en},
    pt/submitted-on = {Submetido~em},
    en/submitted-on = {Submitted~on},
    es/submitted-on = {Enviado~el},
    fr/submitted-on = {Soumis~le},
    pt/article-approved-on = {Aprovado~em},
    en/article-approved-on = {Approved~on},
    es/article-approved-on = {Aprobado~el},
    fr/article-approved-on = {Approuvé~le},
    pt/references = {Referências},
    en/references = {References},
    es/references = {Referencias},
    fr/references = {Références},
    pt/glossary = {Glossário},
    en/glossary = {Glossary},
    es/glossary = {Glosario},
    fr/glossary = {Glossaire},
    pt/list-charts = {Lista~de~Gráficos},
    en/list-charts = {List~of~Charts},
    es/list-charts = {Lista~de~Gráficos},
    fr/list-charts = {Liste~des~graphiques},
    pt/list-code = {Lista~de~Códigos},
    en/list-code = {List~of~Code~Listings},
    es/list-code = {Lista~de~Códigos},
    fr/list-code = {Liste~des~codes},
    pt/list-algorithms = {Lista~de~Algoritmos},
    en/list-algorithms = {List~of~Algorithms},
    es/list-algorithms = {Lista~de~Algoritmos},
    fr/list-algorithms = {Liste~des~algorithmes},
    pt/caption-chart = {Gráfico},
    en/caption-chart = {Chart},
    es/caption-chart = {Gráfico},
    fr/caption-chart = {Graphique},
    pt/caption-code = {Código},
    en/caption-code = {Code},
    es/caption-code = {Código},
    fr/caption-code = {Code},
    pt/caption-algorithm = {Algoritmo},
    en/caption-algorithm = {Algorithm},
    es/caption-algorithm = {Algoritmo},
    fr/caption-algorithm = {Algorithme},
    pt/appendix = {Apêndice},
    en/appendix = {Appendix},
    es/appendix = {Apéndice},
    fr/appendix = {Appendice},
    pt/annex = {Anexo},
    en/annex = {Annex},
    es/annex = {Anexo},
    fr/annex = {Annexe},
    pt/index = {Índice~remissivo},
    en/index = {Index},
    es/index = {Índice~alfabético},
    fr/index = {Index}
  }
\prop_gput:Nnn \g_ufc_document_text_prop {pt/nature-undergraduate} {Trabalho~de~Conclusão~de~Curso~apresentado~ao~Curso~de~Graduação~em~\ufc_meta_use:n {undergraduate-program}~da~\ufc_institution_display:,~como~requisito~parcial~à~obtenção~do~grau~de~\ufc_meta_use:n {undergraduate-degree}~em~\ufc_meta_use:n {undergraduate-program}.}
\prop_gput:Nnn \g_ufc_document_text_prop {en/nature-undergraduate} {Undergraduate~capstone~submitted~to~the~\ufc_meta_use:n {undergraduate-program}~program~at~the~\ufc_institution_display:\space in~partial~fulfillment~of~the~requirements~for~the~degree~of~\ufc_meta_use:n {undergraduate-degree}~in~\ufc_meta_use:n {undergraduate-program}.}
\prop_gput:Nnn \g_ufc_document_text_prop {es/nature-undergraduate} {Trabajo~de~fin~de~grado~presentado~al~programa~de~\ufc_meta_use:n {undergraduate-program}~de~la~\ufc_institution_display:\space como~requisito~parcial~para~obtener~el~título~de~\ufc_meta_use:n {undergraduate-degree}~en~\ufc_meta_use:n {undergraduate-program}.}
\prop_gput:Nnn \g_ufc_document_text_prop {fr/nature-undergraduate} {Mémoire~de~fin~de~licence~présenté~au~programme~de~\ufc_meta_use:n {undergraduate-program}~de~l'\ufc_institution_display:\space en~vue~de~l'obtention~du~diplôme~de~\ufc_meta_use:n {undergraduate-degree}~en~\ufc_meta_use:n {undergraduate-program}.}
\prop_gput:Nnn \g_ufc_document_text_prop {pt/nature-specialization} {Trabalho~de~Conclusão~de~Curso~apresentado~ao~Curso~de~Especialização~em~\ufc_meta_use:n {specialization-program}~da~\ufc_institution_display:,~como~requisito~parcial~à~obtenção~do~título~de~especialista~em~\ufc_meta_use:n {specialization-program}.}
\prop_gput:Nnn \g_ufc_document_text_prop {en/nature-specialization} {Specialization~capstone~submitted~to~the~\ufc_meta_use:n {specialization-program}~program~at~the~\ufc_institution_display:\space in~partial~fulfillment~of~the~requirements~for~the~specialist~qualification~in~\ufc_meta_use:n {specialization-program}.}
\prop_gput:Nnn \g_ufc_document_text_prop {es/nature-specialization} {Trabajo~final~de~especialización~presentado~al~programa~de~\ufc_meta_use:n {specialization-program}~de~la~\ufc_institution_display:\space como~requisito~parcial~para~obtener~la~especialización~en~\ufc_meta_use:n {specialization-program}.}
\prop_gput:Nnn \g_ufc_document_text_prop {fr/nature-specialization} {Mémoire~de~spécialisation~présenté~au~programme~de~\ufc_meta_use:n {specialization-program}~de~l'\ufc_institution_display:\space en~vue~de~l'obtention~du~titre~de~spécialiste~en~\ufc_meta_use:n {specialization-program}.}
\prop_gput:Nnn \g_ufc_document_text_prop {pt/nature-masters} {Dissertação~apresentada~ao~\ufc_meta_use:n {masters-graduate-program}~da~\ufc_institution_display:,~como~requisito~parcial~à~obtenção~do~título~de~mestre~em~\ufc_meta_use:n {masters-degree-field}.\ufc_meta_if_blank:nF {masters-concentration}{~Área~de~concentração:~\ufc_meta_use:n {masters-concentration}.}}
\prop_gput:Nnn \g_ufc_document_text_prop {en/nature-masters} {Master's~dissertation~submitted~to~the~\ufc_meta_use:n {masters-graduate-program}~at~the~\ufc_institution_display:\space in~partial~fulfillment~of~the~requirements~for~the~degree~of~Master~in~\ufc_meta_use:n {masters-degree-field}.\ufc_meta_if_blank:nF {masters-concentration}{~Area~of~concentration:~\ufc_meta_use:n {masters-concentration}.}}
\prop_gput:Nnn \g_ufc_document_text_prop {es/nature-masters} {Disertación~presentada~al~\ufc_meta_use:n {masters-graduate-program}~de~la~\ufc_institution_display:\space como~requisito~parcial~para~obtener~el~grado~de~Máster~en~\ufc_meta_use:n {masters-degree-field}.\ufc_meta_if_blank:nF {masters-concentration}{~Área~de~concentración:~\ufc_meta_use:n {masters-concentration}.}}
\prop_gput:Nnn \g_ufc_document_text_prop {fr/nature-masters} {Mémoire~présenté~au~\ufc_meta_use:n {masters-graduate-program}~de~l'\ufc_institution_display:\space en~vue~de~l'obtention~du~grade~de~master~en~\ufc_meta_use:n {masters-degree-field}.\ufc_meta_if_blank:nF {masters-concentration}{~Domaine~de~spécialisation:~\ufc_meta_use:n {masters-concentration}.}}
\prop_gput:Nnn \g_ufc_document_text_prop {pt/nature-doctoral} {Tese~apresentada~ao~\ufc_meta_use:n {doctoral-graduate-program}~da~\ufc_institution_display:,~como~requisito~parcial~à~obtenção~do~título~de~doutor~em~\ufc_meta_use:n {doctoral-degree-field}.\ufc_meta_if_blank:nF {doctoral-concentration}{~Área~de~concentração:~\ufc_meta_use:n {doctoral-concentration}.}}
\prop_gput:Nnn \g_ufc_document_text_prop {en/nature-doctoral} {Doctoral~thesis~submitted~to~the~\ufc_meta_use:n {doctoral-graduate-program}~at~the~\ufc_institution_display:\space in~partial~fulfillment~of~the~requirements~for~the~degree~of~Doctor~in~\ufc_meta_use:n {doctoral-degree-field}.\ufc_meta_if_blank:nF {doctoral-concentration}{~Area~of~concentration:~\ufc_meta_use:n {doctoral-concentration}.}}
\prop_gput:Nnn \g_ufc_document_text_prop {es/nature-doctoral} {Tesis~presentada~al~\ufc_meta_use:n {doctoral-graduate-program}~de~la~\ufc_institution_display:\space como~requisito~parcial~para~obtener~el~grado~de~doctor~en~\ufc_meta_use:n {doctoral-degree-field}.\ufc_meta_if_blank:nF {doctoral-concentration}{~Área~de~concentración:~\ufc_meta_use:n {doctoral-concentration}.}}
\prop_gput:Nnn \g_ufc_document_text_prop {fr/nature-doctoral} {Thèse~présentée~au~\ufc_meta_use:n {doctoral-graduate-program}~de~l'\ufc_institution_display:\space en~vue~de~l'obtention~du~grade~de~docteur~en~\ufc_meta_use:n {doctoral-degree-field}.\ufc_meta_if_blank:nF {doctoral-concentration}{~Domaine~de~spécialisation:~\ufc_meta_use:n {doctoral-concentration}.}}
\prop_gput:Nnn \g_ufc_document_text_prop {pt/nature-project} {\ufc_project_type_text:\space apresentado~à~\ufc_submission_entity_display:.}
\prop_gput:Nnn \g_ufc_document_text_prop {en/nature-project} {\ufc_project_type_text:\space submitted~to~\ufc_submission_entity_display:.}
\prop_gput:Nnn \g_ufc_document_text_prop {es/nature-project} {\ufc_project_type_text:\space presentado~a~la~\ufc_submission_entity_display:.}
\prop_gput:Nnn \g_ufc_document_text_prop {fr/nature-project} {\ufc_project_type_text:\space soumis~à~l'\ufc_submission_entity_display:.}
\prop_gput:Nnn \g_ufc_document_text_prop {pt/caption-text-table} {Quadro}
\prop_gput:Nnn \g_ufc_document_text_prop {en/caption-text-table} {Text~Table}
\prop_gput:Nnn \g_ufc_document_text_prop {es/caption-text-table} {Cuadro}
\prop_gput:Nnn \g_ufc_document_text_prop {fr/caption-text-table} {Encadré}
\prop_gput:Nnn \g_ufc_document_text_prop {pt/caption-figure} {Figura}
\prop_gput:Nnn \g_ufc_document_text_prop {en/caption-figure} {Figure}
\prop_gput:Nnn \g_ufc_document_text_prop {es/caption-figure} {Figura}
\prop_gput:Nnn \g_ufc_document_text_prop {fr/caption-figure} {Figure}
\prop_gput:Nnn \g_ufc_document_text_prop {pt/caption-table} {Tabela}
\prop_gput:Nnn \g_ufc_document_text_prop {en/caption-table} {Table}
\prop_gput:Nnn \g_ufc_document_text_prop {es/caption-table} {Tabla}
\prop_gput:Nnn \g_ufc_document_text_prop {fr/caption-table} {Tableau}
\prop_gput:Nnn \g_ufc_document_text_prop {pt/source-label} {Fonte}
\prop_gput:Nnn \g_ufc_document_text_prop {en/source-label} {Source}
\prop_gput:Nnn \g_ufc_document_text_prop {es/source-label} {Fuente}
\prop_gput:Nnn \g_ufc_document_text_prop {fr/source-label} {Source}
\prop_gput:Nnn \g_ufc_document_text_prop {pt/note-label} {Nota}
\prop_gput:Nnn \g_ufc_document_text_prop {en/note-label} {Note}
\prop_gput:Nnn \g_ufc_document_text_prop {es/note-label} {Nota}
\prop_gput:Nnn \g_ufc_document_text_prop {fr/note-label} {Note}

% Long-table continuation markers are supplied by tabularray-abnt in Portuguese.
% Override only package-owned labels, preserving all author-supplied remarks.
\prop_gput:Nnn \g_ufc_document_text_prop {pt/table-firsthead} {continua}
\prop_gput:Nnn \g_ufc_document_text_prop {en/table-firsthead} {continued}
\prop_gput:Nnn \g_ufc_document_text_prop {es/table-firsthead} {continúa}
\prop_gput:Nnn \g_ufc_document_text_prop {fr/table-firsthead} {à~suivre}
\prop_gput:Nnn \g_ufc_document_text_prop {pt/table-conthead} {continuação}
\prop_gput:Nnn \g_ufc_document_text_prop {en/table-conthead} {continuation}
\prop_gput:Nnn \g_ufc_document_text_prop {es/table-conthead} {continuación}
\prop_gput:Nnn \g_ufc_document_text_prop {fr/table-conthead} {suite}
\prop_gput:Nnn \g_ufc_document_text_prop {pt/table-lasthead} {conclusão}
\prop_gput:Nnn \g_ufc_document_text_prop {en/table-lasthead} {concluded}
\prop_gput:Nnn \g_ufc_document_text_prop {es/table-lasthead} {conclusión}
\prop_gput:Nnn \g_ufc_document_text_prop {fr/table-lasthead} {fin}
% Bibliography citation-driver glue must follow the document's explicit locale.
% This label is not the authored jurisdiction title or a translated norm.
\prop_gput:Nnn \g_ufc_document_text_prop {pt/judgment-date-label} {julgado~em}
\prop_gput:Nnn \g_ufc_document_text_prop {en/judgment-date-label} {judged~on}
\prop_gput:Nnn \g_ufc_document_text_prop {es/judgment-date-label} {juzgado~el}
\prop_gput:Nnn \g_ufc_document_text_prop {fr/judgment-date-label} {jugé~le}
\prop_gput:Nnn \g_ufc_document_text_prop {pt/default-project-type} {Projeto~de~pesquisa}
\prop_gput:Nnn \g_ufc_document_text_prop {en/default-project-type} {Research~project}
\prop_gput:Nnn \g_ufc_document_text_prop {es/default-project-type} {Proyecto~de~investigación}
\prop_gput:Nnn \g_ufc_document_text_prop {fr/default-project-type} {Projet~de~recherche}
\cs_new:Npn \ufc_doc_text:n #1
  {
    \prop_item:Ne \g_ufc_document_text_prop
      { \tl_use:N \g_ufc_document_language_tl / #1 }
  }
% Accessible from the bibliography driver after ExplSyntaxOff.
\cs_new:Npn \ufc_judgment_date_label:
  { \ufc_doc_text:n {judgment-date-label} }

\prop_gset_from_keyval:Nn \g_ufc_metadata_prop
  {
    institution = {Universidade~Federal~do~Ceará},
    institution-display = {},
    institution-acronym = {UFC},
    center = {},
    department = {},
    undergraduate-program = {},
    undergraduate-degree = {},
    specialization-program = {},
    masters-graduate-program = {},
    masters-program = {},
    masters-degree-field = {},
    masters-concentration = {},
    doctoral-graduate-program = {},
    doctoral-program = {},
    doctoral-degree-field = {},
    doctoral-concentration = {},
    project-program = {},
    project-type = {Projeto~de~pesquisa},
    submission-entity = {Universidade~Federal~do~Ceará},
    submission-entity-display = {},
    project-nature-statement = {},
    project-identifier = {},
    author = {},
    title = {},
    subtitle = {},
    title-variant = {},
    volume = {},
    year = {},
    location = {Fortaleza},
    submission-date = {},
    approval-date = {},
    article-author-note = {},
    advisor = {},
    advisor-institution = {},
    advisor-unit = {},
    advisor-feminine-label = {false},
    coadvisor = {},
    coadvisor-institution = {},
    coadvisor-unit = {},
    coadvisor-feminine-label = {false},
    epigraph-author = {},
    examiner-2 = {},
    examiner-2-unit = {},
    examiner-2-institution = {},
    examiner-3 = {},
    examiner-3-unit = {},
    examiner-3-institution = {},
    examiner-4 = {},
    examiner-4-unit = {},
    examiner-4-institution = {},
    examiner-5 = {},
    examiner-5-unit = {},
    examiner-5-institution = {},
    examiner-6 = {},
    examiner-6-unit = {},
    examiner-6-institution = {}
  }

\cs_new_protected:Npn \ufc_meta_set:nn #1#2
  { \prop_gput:Nnn \g_ufc_metadata_prop {#1} {#2} }

\cs_new:Npn \ufc_meta_use:n #1
  { \prop_item:Nn \g_ufc_metadata_prop {#1} }

\prg_new_conditional:Npnn \ufc_meta_if_blank:n #1 { T, F, TF }
  {
    \tl_if_blank:eTF { \ufc_meta_use:n {#1} }
      { \prg_return_true: }
      { \prg_return_false: }
  }

% Localized presentation names do not modify legal/institution metadata.
% English display follows the university's international-facing name; scholarly
% author affiliations must follow the separately documented UFC/CEPE convention.
\prop_new:N \g_ufc_institution_display_names_prop
\prop_gset_from_keyval:Nn \g_ufc_institution_display_names_prop
  {
    pt = {Universidade~Federal~do~Ceará},
    en = {Federal~University~of~Ceará},
    es = {Universidad~Federal~de~Ceará},
    fr = {Université~fédérale~du~Ceará}
  }
\cs_new:Npn \ufc_institution_display:
  {
    \ufc_meta_if_blank:nTF {institution-display}
      {
        \bool_if:NTF \g_ufc_institution_explicit_bool
          { \ufc_meta_use:n {institution} }
          {
            \prop_item:Ne \g_ufc_institution_display_names_prop
              { \tl_use:N \g_ufc_document_language_tl }
          }
      }
      { \ufc_meta_use:n {institution-display} }
  }
\cs_new:Npn \ufc_submission_entity_display:
  {
    \ufc_meta_if_blank:nTF {submission-entity-display}
      {
        \ufc_meta_if_blank:nTF {submission-entity}
          { \ufc_institution_display: }
          {
            \bool_if:NTF \g_ufc_submission_entity_explicit_bool
              { \ufc_meta_use:n {submission-entity} }
              { \ufc_institution_display: }
          }
      }
      { \ufc_meta_use:n {submission-entity-display} }
  }

\keys_define:nn { ufc }
  {
    document-language .choice:,
    document-language / pt .code:n =
      {
        \tl_gset:Nn \g_ufc_document_language_tl {pt}
        \bool_gset_true:N \g_ufc_document_language_explicit_bool
        \bool_if:NF \g_ufc_labels_language_explicit_bool
          { \tl_gset:Nn \g_ufc_labels_language_tl {pt} }
      },
    document-language / en .code:n =
      {
        \tl_gset:Nn \g_ufc_document_language_tl {en}
        \bool_gset_true:N \g_ufc_document_language_explicit_bool
        \bool_if:NF \g_ufc_labels_language_explicit_bool
          { \tl_gset:Nn \g_ufc_labels_language_tl {en} }
      },
    document-language / es .code:n =
      {
        \tl_gset:Nn \g_ufc_document_language_tl {es}
        \bool_gset_true:N \g_ufc_document_language_explicit_bool
        \bool_if:NF \g_ufc_labels_language_explicit_bool
          { \tl_gset:Nn \g_ufc_labels_language_tl {es} }
      },
    document-language / fr .code:n =
      {
        \tl_gset:Nn \g_ufc_document_language_tl {fr}
        \bool_gset_true:N \g_ufc_document_language_explicit_bool
        \bool_if:NF \g_ufc_labels_language_explicit_bool
          { \tl_gset:Nn \g_ufc_labels_language_tl {fr} }
      },

    labels-language .choice:,
    labels-language / pt .code:n =
      {
        \tl_gset:Nn \g_ufc_labels_language_tl {pt}
        \bool_gset_true:N \g_ufc_labels_language_explicit_bool
      },
    labels-language / en .code:n =
      {
        \tl_gset:Nn \g_ufc_labels_language_tl {en}
        \bool_gset_true:N \g_ufc_labels_language_explicit_bool
      },
    labels-language / es .code:n =
      {
        \tl_gset:Nn \g_ufc_labels_language_tl {es}
        \bool_gset_true:N \g_ufc_labels_language_explicit_bool
      },
    labels-language / fr .code:n =
      {
        \tl_gset:Nn \g_ufc_labels_language_tl {fr}
        \bool_gset_true:N \g_ufc_labels_language_explicit_bool
      },

    type .choice:,
    type / undergraduate-capstone .code:n =
      {
        \tl_gset:Nn \g_ufc_document_type_tl { undergraduate-capstone }
        \bool_gset_true:N \g_ufc_coat_of_arms_bool
      },
    type / specialization-capstone .code:n =
      {
        \tl_gset:Nn \g_ufc_document_type_tl { specialization-capstone }
        \bool_gset_true:N \g_ufc_coat_of_arms_bool
      },
    type / masters-thesis .code:n =
      {
        \tl_gset:Nn \g_ufc_document_type_tl { masters-thesis }
        \bool_gset_true:N \g_ufc_coat_of_arms_bool
      },
    type / doctoral-thesis .code:n =
      {
        \tl_gset:Nn \g_ufc_document_type_tl { doctoral-thesis }
        \bool_gset_true:N \g_ufc_coat_of_arms_bool
      },
    type / research-project .code:n =
      {
        \tl_gset:Nn \g_ufc_document_type_tl { research-project }
        \bool_gset_true:N \g_ufc_coat_of_arms_bool
      },
    type / anonymized-research-project .code:n =
      {
        \tl_gset:Nn \g_ufc_document_type_tl { anonymized-research-project }
        \bool_gset_true:N \g_ufc_coat_of_arms_bool
      },
    type / scientific-article .code:n =
      {
        \tl_gset:Nn \g_ufc_document_type_tl { scientific-article }
        \bool_gset_false:N \g_ufc_coat_of_arms_bool
      },

    print-mode .choice:,
    print-mode / single-sided .code:n =
      { \tl_gset:Nn \g_ufc_print_mode_tl { single-sided } },
    print-mode / double-sided .code:n =
      { \tl_gset:Nn \g_ufc_print_mode_tl { double-sided } },

    cover .choice:,
    cover / auto .code:n =
      { \tl_gset:Nn \g_ufc_cover_mode_tl { auto } },
    cover / true .code:n =
      { \tl_gset:Nn \g_ufc_cover_mode_tl { true } },
    cover / false .code:n =
      { \tl_gset:Nn \g_ufc_cover_mode_tl { false } },

    catalog-card .choice:,
    catalog-card / true .code:n =
      { \bool_gset_true:N \g_ufc_catalog_card_bool },
    catalog-card / false .code:n =
      { \bool_gset_false:N \g_ufc_catalog_card_bool },

    coat-of-arms .choice:,
    coat-of-arms / true .code:n =
      { \bool_gset_true:N \g_ufc_coat_of_arms_bool },
    coat-of-arms / false .code:n =
      { \bool_gset_false:N \g_ufc_coat_of_arms_bool },

    institution .code:n =
      {
        \ufc_meta_set:nn {institution} {#1}
        \bool_gset_true:N \g_ufc_institution_explicit_bool
      },
    institution-display .code:n = { \ufc_meta_set:nn {institution-display} {#1} },
    institution-acronym .code:n = { \ufc_meta_set:nn {institution-acronym} {#1} },
    center .code:n = { \ufc_meta_set:nn {center} {#1} },
    department .code:n = { \ufc_meta_set:nn {department} {#1} },
    undergraduate-program .code:n = { \ufc_meta_set:nn {undergraduate-program} {#1} },
    undergraduate-degree .code:n = { \ufc_meta_set:nn {undergraduate-degree} {#1} },
    specialization-program .code:n = { \ufc_meta_set:nn {specialization-program} {#1} },
    masters-graduate-program .code:n = { \ufc_meta_set:nn {masters-graduate-program} {#1} },
    masters-program .code:n = { \ufc_meta_set:nn {masters-program} {#1} },
    masters-degree-field .code:n = { \ufc_meta_set:nn {masters-degree-field} {#1} },
    masters-concentration .code:n = { \ufc_meta_set:nn {masters-concentration} {#1} },
    doctoral-graduate-program .code:n = { \ufc_meta_set:nn {doctoral-graduate-program} {#1} },
    doctoral-program .code:n = { \ufc_meta_set:nn {doctoral-program} {#1} },
    doctoral-degree-field .code:n = { \ufc_meta_set:nn {doctoral-degree-field} {#1} },
    doctoral-concentration .code:n = { \ufc_meta_set:nn {doctoral-concentration} {#1} },
    project-program .code:n = { \ufc_meta_set:nn {project-program} {#1} },
    project-type .code:n =
      {
        \ufc_meta_set:nn {project-type} {#1}
        \bool_gset_true:N \g_ufc_project_type_explicit_bool
      },
    submission-entity .code:n =
      {
        \ufc_meta_set:nn {submission-entity} {#1}
        \bool_gset_true:N \g_ufc_submission_entity_explicit_bool
      },
    submission-entity-display .code:n = { \ufc_meta_set:nn {submission-entity-display} {#1} },
    project-nature-statement .code:n = { \ufc_meta_set:nn {project-nature-statement} {#1} },
    project-identifier .code:n = { \ufc_meta_set:nn {project-identifier} {#1} },
    author .code:n = { \ufc_meta_set:nn {author} {#1} },
    title .code:n = { \ufc_meta_set:nn {title} {#1} },
    subtitle .code:n = { \ufc_meta_set:nn {subtitle} {#1} },
    title-variant .code:n = { \ufc_meta_set:nn {title-variant} {#1} },
    volume .code:n = { \ufc_meta_set:nn {volume} {#1} },
    year .code:n = { \ufc_meta_set:nn {year} {#1} },
    location .code:n = { \ufc_meta_set:nn {location} {#1} },
    submission-date .code:n = { \ufc_meta_set:nn {submission-date} {#1} },
    approval-date .code:n = { \ufc_meta_set:nn {approval-date} {#1} },
    article-author-note .code:n = { \ufc_meta_set:nn {article-author-note} {#1} },
    advisor .code:n = { \ufc_meta_set:nn {advisor} {#1} },
    advisor-institution .code:n = { \ufc_meta_set:nn {advisor-institution} {#1} },
    advisor-unit .code:n = { \ufc_meta_set:nn {advisor-unit} {#1} },
    advisor-feminine-label .choice:,
    advisor-feminine-label / true .code:n =
      { \ufc_meta_set:nn {advisor-feminine-label} {true} },
    advisor-feminine-label / false .code:n =
      { \ufc_meta_set:nn {advisor-feminine-label} {false} },
    coadvisor .code:n = { \ufc_meta_set:nn {coadvisor} {#1} },
    coadvisor-institution .code:n = { \ufc_meta_set:nn {coadvisor-institution} {#1} },
    coadvisor-unit .code:n = { \ufc_meta_set:nn {coadvisor-unit} {#1} },
    coadvisor-feminine-label .choice:,
    coadvisor-feminine-label / true .code:n =
      { \ufc_meta_set:nn {coadvisor-feminine-label} {true} },
    coadvisor-feminine-label / false .code:n =
      { \ufc_meta_set:nn {coadvisor-feminine-label} {false} },
    epigraph-author .code:n = { \ufc_meta_set:nn {epigraph-author} {#1} },
    examiner-2 .code:n = { \ufc_meta_set:nn {examiner-2} {#1} },
    examiner-2-unit .code:n = { \ufc_meta_set:nn {examiner-2-unit} {#1} },
    examiner-2-institution .code:n = { \ufc_meta_set:nn {examiner-2-institution} {#1} },
    examiner-3 .code:n = { \ufc_meta_set:nn {examiner-3} {#1} },
    examiner-3-unit .code:n = { \ufc_meta_set:nn {examiner-3-unit} {#1} },
    examiner-3-institution .code:n = { \ufc_meta_set:nn {examiner-3-institution} {#1} },
    examiner-4 .code:n = { \ufc_meta_set:nn {examiner-4} {#1} },
    examiner-4-unit .code:n = { \ufc_meta_set:nn {examiner-4-unit} {#1} },
    examiner-4-institution .code:n = { \ufc_meta_set:nn {examiner-4-institution} {#1} },
    examiner-5 .code:n = { \ufc_meta_set:nn {examiner-5} {#1} },
    examiner-5-unit .code:n = { \ufc_meta_set:nn {examiner-5-unit} {#1} },
    examiner-5-institution .code:n = { \ufc_meta_set:nn {examiner-5-institution} {#1} },
    examiner-6 .code:n = { \ufc_meta_set:nn {examiner-6} {#1} },
    examiner-6-unit .code:n = { \ufc_meta_set:nn {examiner-6-unit} {#1} },
    examiner-6-institution .code:n = { \ufc_meta_set:nn {examiner-6-institution} {#1} }
  }

\keys_set:nn { ufc }
  {
    type = undergraduate-capstone,
    print-mode = single-sided,
    cover = auto,
    catalog-card = false,
    coat-of-arms = true
  }

\NewDocumentCommand \ufcsetup { +m }
  {
    \tl_set:NV \l_ufc_pdf_previous_type_tl \g_ufc_document_type_tl
    \keys_set:nn { ufc } { #1 }
    \bool_if:NT \g_ufc_pdf_document_started_bool
      {
        \bool_if:NTF \g_ufc_pdf_first_page_shipped_bool
          {
            % A PDF cannot undo a previously shipped private/public identity.
            % Authored metadata probes after the body remain allowed, but
            % intentionally do not retroactively rewrite PDF Info/XMP.
            \str_if_eq:VnTF \l_ufc_pdf_previous_type_tl
              {anonymized-research-project}
              {
                \str_if_eq:VnF \g_ufc_document_type_tl
                  {anonymized-research-project}
                  {
                    \ClassError{abntexto-ufc}
                      {Cannot~change~anonymity~after~the~first~PDF~page}
                      {Select~the~document~type~before~the~first~page.}
                  }
              }
              {
                \str_if_eq:VnT \g_ufc_document_type_tl
                  {anonymized-research-project}
                  {
                    \ClassError{abntexto-ufc}
                      {Cannot~change~anonymity~after~the~first~PDF~page}
                      {Select~the~document~type~before~the~first~page.}
                  }
              }
          }
          { \ufc_pdf_apply_document_properties: }
      }
  }

\NewExpandableDocumentCommand \ufcDocumentLanguage { }
  { \tl_use:N \g_ufc_document_language_tl }

\NewExpandableDocumentCommand \ufcDocumentType { }
  { \tl_use:N \g_ufc_document_type_tl }

\NewExpandableDocumentCommand \ufcPrintMode { }
  { \tl_use:N \g_ufc_print_mode_tl }

\NewExpandableDocumentCommand \ufcMeta { m }
  { \ufc_meta_use:n {#1} }

\NewDocumentCommand \ufcIfProjectTF { +m +m }
  {
    \str_case:VnF \g_ufc_document_type_tl
      {
        {research-project} {#1}
        {anonymized-research-project} {#1}
      }
      {#2}
  }

\NewDocumentCommand \ufcIfAnonymizedProjectTF { +m +m }
  {
    \str_if_eq:VnTF \g_ufc_document_type_tl {anonymized-research-project} {#1} {#2}
  }

\ExplSyntaxOff


% ============================================================================
% Typography and font policy
% ============================================================================

\RequirePackage{etoolbox}

\ifPDFTeX
  \RequirePackage[T1]{fontenc}
  \RequirePackage{newtxtext}
  \RequirePackage{newtxmath}
\else
  \RequirePackage{fontspec}
  \RequirePackage{unicode-math}
\fi

\ExplSyntaxOn

\tl_new:N \g_ufc_font_family_tl
\tl_new:N \g_ufc_math_font_policy_tl
\bool_new:N \g_ufc_font_strict_bool
\bool_new:N \g_ufc_pdftex_windows_map_loaded_bool
\bool_new:N \l_ufc_font_files_available_bool

\ifPDFTeX
  \tl_gset:Nn \g_ufc_math_font_policy_tl { NEW-TX-MATH }
\else
  \IfFontExistsTF{TeX Gyre Termes Math}
    {
      \setmathfont{TeX Gyre Termes Math}
      \tl_gset:Nn \g_ufc_math_font_policy_tl { TEX-GYRE-TERMES-MATH }
    }
    {
      \IfFontExistsTF{Latin Modern Math}
        {
          \setmathfont{Latin Modern Math}
          \tl_gset:Nn \g_ufc_math_font_policy_tl { LATIN-MODERN-MATH }
          \ClassInfo{abntexto-ufc}{TeX~Gyre~Termes~Math~not~found;~using~Latin~Modern~Math}
        }
        {
          \ClassError{abntexto-ufc}
            {No~supported~OpenType~math~font~was~found}
            {Install~TeX~Gyre~Termes~Math~or~Latin~Modern~Math.}
        }
    }
\fi

\keys_define:nn { ufc }
  {
    font .choice:,
    font / times .code:n =
      { \tl_gset:Nn \g_ufc_font_family_tl { times } },
    font / arial .code:n =
      { \tl_gset:Nn \g_ufc_font_family_tl { arial } },

    strict-font .choice:,
    strict-font / true .code:n =
      { \bool_gset_true:N \g_ufc_font_strict_bool },
    strict-font / false .code:n =
      { \bool_gset_false:N \g_ufc_font_strict_bool },
  }

\keys_set:nn { ufc }
  {
    font = times,
    strict-font = false
  }

\cs_new_protected:Npn \ufc_font_check_files:n #1
  {
    \bool_set_true:N \l_ufc_font_files_available_bool
    \clist_map_inline:nn {#1}
      {
        \file_if_exist:nF {##1}
          { \bool_set_false:N \l_ufc_font_files_available_bool }
      }
  }

\cs_new_protected:Npn \ufc_font_pdftex_load_windows_map:
  {
    \bool_if:NF \g_ufc_pdftex_windows_map_loaded_bool
      {
        \pdfmapfile{+abntexto-ufc-windows.map}
        \bool_gset_true:N \g_ufc_pdftex_windows_map_loaded_bool
      }
  }

% Keep all textual family switches inside the institutional family.
\cs_new_protected:Npn \ufc_font_pdftex_set_text_family:n #1
  {
    \ufc_font_pdftex_load_windows_map:
    \renewcommand{\rmdefault}{#1}
    \renewcommand{\sfdefault}{#1}
    \renewcommand{\ttdefault}{#1}
    \renewcommand{\familydefault}{\rmdefault}
  }

\cs_new_protected:Npn \ufc_font_luatex_set_text_family:n #1
  {
    \setmainfont{#1}
    \setsansfont{#1}
    \setmonofont{#1}
  }

\cs_new_protected:Npn \ufc_font_pdftex_times:
  {
    \ufc_font_check_files:n
      { abntexto-ufc-winfonts-ready.tex, t1times-ttf.fd, ts1times-ttf.fd }
    \bool_if:NTF \l_ufc_font_files_available_bool
      {
        \ufc_font_pdftex_set_text_family:n {times-ttf}
        \ClassInfo{abntexto-ufc}{Using~literal~Times~New~Roman~with~pdfLaTeX}
      }
      {
        \bool_if:NTF \g_ufc_font_strict_bool
          {
            \ClassError{abntexto-ufc}
              {Times~New~Roman~support~is~not~prepared~for~pdfLaTeX}
              {Run~tools/prepare-windows-fonts.ps1~on~Windows~and~compile~again.}
          }
          {
            \renewcommand{\rmdefault}{ntxtlf}
            \renewcommand{\sfdefault}{ntxtlf}
            \renewcommand{\ttdefault}{ntxtlf}
            \renewcommand{\familydefault}{\rmdefault}
            \ClassInfo{abntexto-ufc}{Times~New~Roman~not~prepared~for~pdfLaTeX;~using~NewTX~compatibility~fallback}
          }
      }
  }

\cs_new_protected:Npn \ufc_font_pdftex_arial:
  {
    \ufc_font_check_files:n
      { abntexto-ufc-winfonts-ready.tex, t1arial.fd, ts1arial.fd }
    \bool_if:NTF \l_ufc_font_files_available_bool
      {
        \ufc_font_pdftex_set_text_family:n {arial}
        \ClassInfo{abntexto-ufc}{Using~literal~Arial~with~pdfLaTeX}
      }
      {
        \bool_if:NTF \g_ufc_font_strict_bool
          {
            \ClassError{abntexto-ufc}
              {Arial~support~is~not~prepared~for~pdfLaTeX}
              {Run~tools/prepare-windows-fonts.ps1~on~Windows~and~compile~again.}
          }
          {
            \renewcommand{\rmdefault}{qhv}
            \renewcommand{\sfdefault}{qhv}
            \renewcommand{\ttdefault}{qhv}
            \renewcommand{\familydefault}{\rmdefault}
            \ClassInfo{abntexto-ufc}{Arial~not~prepared~for~pdfLaTeX;~using~TeX~Gyre~Heros~compatibility~fallback}
          }
      }
  }

\cs_new_protected:Npn \ufc_font_luatex_times:
  {
    \IfFontExistsTF{Times New Roman}
      {
        \ufc_font_luatex_set_text_family:n {Times New Roman}
        \ClassInfo{abntexto-ufc}{Using~literal~Times~New~Roman~with~LuaLaTeX}
      }
      {
        \bool_if:NTF \g_ufc_font_strict_bool
          {
            \ClassError{abntexto-ufc}
              {Times~New~Roman~not~found}
              {Install~Times~New~Roman~or~set~strict-font=false.}
          }
          {
            \ClassInfo{abntexto-ufc}{Times~New~Roman~not~found;~using~TeX~Gyre~Termes~compatibility~fallback}
            \ufc_font_luatex_set_text_family:n {TeX Gyre Termes}
          }
      }
  }

\cs_new_protected:Npn \ufc_font_luatex_arial:
  {
    \IfFontExistsTF{Arial}
      {
        \ufc_font_luatex_set_text_family:n {Arial}
        \ClassInfo{abntexto-ufc}{Using~literal~Arial~with~LuaLaTeX}
      }
      {
        \bool_if:NTF \g_ufc_font_strict_bool
          {
            \ClassError{abntexto-ufc}
              {Arial~not~found}
              {Install~Arial~or~set~strict-font=false.}
          }
          {
            \ClassInfo{abntexto-ufc}{Arial~not~found;~using~TeX~Gyre~Heros~compatibility~fallback}
            \ufc_font_luatex_set_text_family:n {TeX Gyre Heros}
          }
      }
  }

\cs_new_protected:Npn \ufc_font_apply:
  {
    \ifPDFTeX
      \str_case:Vn \g_ufc_font_family_tl
        {
          { times } { \ufc_font_pdftex_times: }
          { arial } { \ufc_font_pdftex_arial: }
        }
    \else
      \str_case:Vn \g_ufc_font_family_tl
        {
          { times } { \ufc_font_luatex_times: }
          { arial } { \ufc_font_luatex_arial: }
        }
    \fi
  }

\NewExpandableDocumentCommand \ufcMathFontPolicy { }
  { \tl_use:N \g_ufc_math_font_policy_tl }

\AtEndPreamble{\ufc_font_apply:}

\ExplSyntaxOff


% ============================================================================
% Page and text layout
% ============================================================================

% UFC body text uses 12 pt, 1.5 spacing, 2 cm first-line indent and no extra spacing.
\setlength{\parskip}{0pt}
\setlength{\parindent}{2cm}
\AtBeginDocument{\onehalfsp}

% Public long quotations: UFC's four-centimeter left indent, reduced 10 pt
% text, single line spacing, and no additional first-line indent.
% The extra named environment is an English API alias; the traditional
% 'citacao' spelling is retained for compatibility with ABNT source examples.
\NewDocumentEnvironment{ufcLongQuotation}{}
  {
    \par
    \addvspace{\baselineskip}
    \begingroup
    \setlength{\leftskip}{4cm}
    \setlength{\rightskip}{0pt}
    \setlength{\parindent}{0pt}
    \setlength{\parskip}{0pt}
    \fontsize{10}{12}\selectfont
    \singlesp
    \noindent
  }
  {
    \par
    \endgroup
    \addvspace{\baselineskip}
  }
\NewDocumentEnvironment{citacao}{}
  { \begin{ufcLongQuotation} }
  { \end{ufcLongQuotation} }

% Tagging-safe ABNT alíneas and subalíneas using LaTeX block-list keys.
\ExplSyntaxOn
\cs_new:Npn \ufc_repeated_alinea:n #1
  {
    \prg_replicate:nn {1 + \int_div_truncate:nn {#1 - 1}{26}}
      {\int_to_alph:n {1 + \int_mod:nn {#1 - 1}{26}}}
  }
\box_new:N \l_ufc_alinea_label_box
\dim_new:N \l_ufc_alinea_label_width_dim
\dim_new:N \l_ufc_alinea_text_indent_dim
\NewDocumentEnvironment{ufclettereditems}{O{}}
  {
    % Keep the 2 cm label indent and at least the legacy text indent.
    % An explicit width sample can be supplied for longer markers.
    \hbox_set:Nn \l_ufc_alinea_label_box {#1}
    \dim_set:Nn \l_ufc_alinea_label_width_dim
      {\dim_max:nn {.5cm}{\box_wd:N \l_ufc_alinea_label_box}}
    \int_step_inline:nn {26}
      {
        \hbox_set:Nn \l_ufc_alinea_label_box
          {\ufc_repeated_alinea:n {26 + ##1})}
        \dim_set:Nn \l_ufc_alinea_label_width_dim
          {\dim_max:nn {\l_ufc_alinea_label_width_dim}
            {\box_wd:N \l_ufc_alinea_label_box}}
      }
    \dim_set:Nn \l_ufc_alinea_text_indent_dim
      {\dim_max:nn {2.8cm}{2.1cm + \l_ufc_alinea_label_width_dim}}
    \begin{enumerate}[
    item-label={\ufc_repeated_alinea:n {\value{enumi}})},
    item-vspace=0pt,
    begin-vspace=0pt,
    end-vspace=0pt,
    para-vspace=0pt,
    left-margin=\l_ufc_alinea_text_indent_dim,
    label-width=\l_ufc_alinea_label_width_dim,
    label-sep=\dim_eval:n {\l_ufc_alinea_text_indent_dim - 2cm - \l_ufc_alinea_label_width_dim},
    item-indent=0pt,
    label-align=left
  ]}
  {\end{enumerate}}
\ExplSyntaxOff
\NewDocumentEnvironment{ufcdashedsubitems}{}
  {\begin{enumerate}[
    item-label={---},
    item-vspace=0pt,
    begin-vspace=0pt,
    end-vspace=0pt,
    para-vspace=0pt,
    left-margin=.9cm,
    label-width=.6cm,
    label-sep=.3cm,
    item-indent=0pt,
    label-align=left
  ]}
  {\end{enumerate}}

% UFC section hierarchy. The same hierarchy is mirrored in the table of contents.
\def\sectionfont       {\bfseries\MakeUppercase}
\def\subsectionfont    {\bfseries}
\def\subsubsectionfont {\bfseries\itshape}
\def\paragraphfont     {\itshape}
\def\subparagraphfont  {}

% Use one character space between each section indicator and its title.
\patchcmd{\printsection}{\thesection\quad}{\thesection\space}{}
  {\ClassError{abntexto-ufc}{Cannot patch section separator}{Update the abntexto compatibility layer.}}
\patchcmd{\printsubsection}{\thesubsection\quad}{\thesubsection\space}{}
  {\ClassError{abntexto-ufc}{Cannot patch subsection separator}{Update the abntexto compatibility layer.}}
\patchcmd{\printsubsubsection}{\thesubsubsection\quad}{\thesubsubsection\space}{}
  {\ClassError{abntexto-ufc}{Cannot patch subsubsection separator}{Update the abntexto compatibility layer.}}
\patchcmd{\printparagraph}{\theparagraph\quad}{\theparagraph\space}{}
  {\ClassError{abntexto-ufc}{Cannot patch paragraph separator}{Update the abntexto compatibility layer.}}
\patchcmd{\printsubparagraph}{\thesubparagraph\quad}{\thesubparagraph\space}{}
  {\ClassError{abntexto-ufc}{Cannot patch subparagraph separator}{Update the abntexto compatibility layer.}}

\def\tocsectionfont       {\bfseries\MakeUppercase}
\def\tocsubsectionfont    {\bfseries}
\def\tocsubsubsectionfont {\bfseries\itshape}
\def\tocparagraphfont     {\itshape}
\def\tocsubparagraphfont  {}

% Post-textual entries such as References and Glossary are unnumbered, but their
% titles must start at the same horizontal position as numbered section titles.
% Reserve the shared TOC label width without creating an empty eqbox label,
% which previously produced a visible punctuation artifact.
\DeclareRobustCommand{\ufcTocPosttextualTitle}[1]{%
  % Uppercase only while typesetting the TOC. Never expand \MakeUppercase
  % inside a moving \addcontentsline argument: hyperref can serialize its
  % internal optional [] argument as literal "[ ]" in the PDF text.
  \makebox[\toclabelwidth][l]{}\MakeUppercase{#1}%
}
\appto\pdfstringdefPreHook{%
  \def\ufcTocPosttextualTitle#1{#1}%
}

% One continuous leader run preserves uniform dot pitch. The old forced
% 1.1em leading box followed by a second \leaders run created a single
% 17--20pt gap between the first two dots (regular pitch: 9pt).
\def\ufctocdot{\hbox{$\mathsurround=0pt\mkern4.5mu\hbox{.}\mkern4.5mu$}}
\def\extdotleaders{%
  \nobreak
  \leaders\ufctocdot\hfil
}
\appto\hooktocsection{\let\extleaders=\extdotleaders}

\setcounter{secnumdepth}{5}
\setcounter{tocdepth}{5}

% The current UFC normative profile is section-based. Chapter mode is intentionally disabled.
\renewcommand{\usechapters}{%
  \ClassError{abntexto-ufc}
    {Chapter mode is not supported by the current UFC normative profile}
    {Use section as the primary textual level.}%
}

\ExplSyntaxOn

\bool_new:N \g_ufc_physical_parity_inverted_bool

\cs_new_protected:Npn \ufc_layout_one_sided:
  {
    \newgeometry{
      twoside = false,
      left = 3cm,
      top = 3cm,
      right = 2cm,
      bottom = 2cm
    }
  }

% The logical page counter may start at an even number on a physical recto.
% Keep the established physical binding margins, independent of that offset.
\dim_const:Nn \c_ufc_duplex_inner_margin_dim { 3cm }
\dim_const:Nn \c_ufc_duplex_outer_margin_dim { 2cm }

\cs_new_protected:Npn \ufc_apply_duplex_geometry:nn #1#2
  {
    \newgeometry{
      twoside = true,
      inner = #1,
      outer = #2,
      top = 3cm,
      bottom = 2cm
    }
  }

\cs_new_protected:Npn \ufc_layout_two_sided:
  {
    \bool_if:NTF \g_ufc_physical_parity_inverted_bool
      {
        \ufc_apply_duplex_geometry:nn
          { \dim_use:N \c_ufc_duplex_outer_margin_dim }
          { \dim_use:N \c_ufc_duplex_inner_margin_dim }
      }
      {
        \ufc_apply_duplex_geometry:nn
          { \dim_use:N \c_ufc_duplex_inner_margin_dim }
          { \dim_use:N \c_ufc_duplex_outer_margin_dim }
      }
  }

\cs_new_protected:Npn \ufc_blank_page:
  {
    \thispagestyle{empty}
    \hbox{}
    \newpage
  }

\cs_new_protected:Npn \ufc_next_odd_physical_page:
  {
    \clearpage
    \bool_if:NTF \g_ufc_physical_parity_inverted_bool
      { \int_if_odd:nT { \value{page} } { \ufc_blank_page: } }
      { \int_if_odd:nF { \value{page} } { \ufc_blank_page: } }
  }

% Catalog sheets can advance the physical leaf without advancing \c@page.
% Swap the two existing layout registers without \newgeometry's page break.
\cs_new_protected:Npn \ufc_swap_duplex_margin_registers:
  {
    \dim_set:Nn \l_tmpa_dim { \oddsidemargin }
    \dim_gset:Nn \oddsidemargin { \evensidemargin }
    \dim_gset:Nn \evensidemargin { \l_tmpa_dim }
  }

\cs_new_protected:Npn \ufc_register_uncounted_physical_page:
  {
    \bool_if:NTF \g_ufc_physical_parity_inverted_bool
      { \bool_gset_false:N \g_ufc_physical_parity_inverted_bool }
      { \bool_gset_true:N \g_ufc_physical_parity_inverted_bool }
    \str_if_eq:VnT \g_ufc_print_mode_tl { double-sided }
      { \ufc_swap_duplex_margin_registers: }
  }

\cs_new_protected:Npn \ufc_primary_section_break:
  {
    \str_if_eq:VnTF \g_ufc_print_mode_tl { double-sided }
      { \ufc_next_odd_physical_page: }
      { \clearpage }
  }

\cs_new_protected:Npn \ufc_layout_apply:
  {
    \str_if_eq:VnTF \g_ufc_print_mode_tl { double-sided }
      {
        \cs_set_eq:NN \onesidelayout \ufc_layout_two_sided:
        \cs_set_eq:NN \twosidelayout \ufc_layout_two_sided:
      }
      {
        \cs_set_eq:NN \onesidelayout \ufc_layout_one_sided:
        \cs_set_eq:NN \twosidelayout \ufc_layout_one_sided:
      }
  }

\NewDocumentCommand \ufcPrimarySectionBreak { }
  { \ufc_primary_section_break: }

\NewDocumentCommand \ufcPretextualBreak { }
  { \ufc_primary_section_break: }

\NewDocumentCommand \ufcRegisterUncountedPhysicalPage { }
  { \ufc_register_uncounted_physical_page: }

\AtBeginDocument{\ufc_layout_apply:}

\ExplSyntaxOff

% Keep one public extension point instead of relying on abntexto internals.
\providecommand{\ufcSectionHook}{}
\def\hooksection{\ufcPrimarySectionBreak\ufcSectionHook}

% In duplex mode, every pre-textual element except the catalog card starts on recto.
\AtBeginDocument{%
  \AddToHook{cmd/ufcPrintTitlePage/before}{\ufcPretextualBreak}%
  \AddToHook{cmd/ufcPrintApprovalPage/before}{\ufcIfProjectTF{}{\ufcPretextualBreak}}%
  \AddToHook{cmd/ufcPrintDedication/before}{\ufcPretextualBreak}%
  \AddToHook{cmd/ufcPrintAcknowledgments/before}{\ufcPretextualBreak}%
  \AddToHook{cmd/ufcPrintEpigraph/before}{\ufcPretextualBreak}%
  \AddToHook{cmd/ufcPrintErrata/before}{\ufcPretextualBreak}%
  \AddToHook{cmd/ufcPrintSummary/before}{\ufcPretextualBreak}%
  \AddToHook{cmd/ufcPrintAbstract/before}{\ufcPretextualBreak}%
  \AddToHook{cmd/ufcPrintSummaryInLanguage/before}{\ufcPretextualBreak}%
  \AddToHook{cmd/ufcPrintListOfIllustrations/before}{\ufcPretextualBreak}%
  \AddToHook{cmd/ufcPrintListOfFigures/before}{\ufcPretextualBreak}%
  \AddToHook{cmd/ufcPrintListOfTables/before}{\ufcPretextualBreak}%
  \AddToHook{cmd/ufcPrintListOfTextTables/before}{\ufcPretextualBreak}%
  \AddToHook{cmd/ufcPrintListOfCharts/before}{\ufcPretextualBreak}%
  \AddToHook{cmd/ufcPrintListOfCodeListings/before}{\ufcPretextualBreak}%
  \AddToHook{cmd/ufcPrintListOfAlgorithms/before}{\ufcPretextualBreak}%
  \AddToHook{cmd/ufcPrintListOfAbbreviationsAndAcronyms/before}{\ufcPretextualBreak}%
  \AddToHook{cmd/ufcPrintListOfSymbols/before}{\ufcPretextualBreak}%
  \AddToHook{cmd/ufcPrintTableOfContents/before}{\ufcPretextualBreak}%
  \AddToHook{cmd/appendix/before}{\ufcPrimarySectionBreak}%
  \AddToHook{cmd/annex/before}{\ufcPrimarySectionBreak}%
}

% UFC footnotes use reduced type, single spacing and a 5 cm separator rule.
\makeatletter
\renewcommand{\footnoterule}{%
  \kern 3pt
  \hrule width 5cm
  \kern 3pt
}
\newlength{\ufcFootnoteMarkWidth}
\long\def\@makefntext#1{%
  \parindent=0pt
  \abntsmall\singlesp
  % Measure the unlinked superscript; keep the visible mark in the top-level
  % hbox recognized by the LaTeX footnote-tagging patcher.
  \settowidth{\ufcFootnoteMarkWidth}{\@textsuperscript{\normalfont\@thefnmark}\enspace}%
  \hangindent=\ufcFootnoteMarkWidth
  \hangafter=1
  \noindent
  \hbox to \ufcFootnoteMarkWidth{\@makefnmark\enspace\hss}#1%
}
\makeatother


% ============================================================================
% Optional modules
% ============================================================================

\RequirePackage{etoolbox}

\ExplSyntaxOn

\tl_new:N \g_ufc_table_module_tl
\tl_new:N \g_ufc_code_module_tl
\tl_new:N \g_ufc_algorithm_module_tl
\tl_new:N \g_ufc_glossary_module_tl
\tl_new:N \g_ufc_index_module_tl
\bool_new:N \g_ufc_glossary_initialized_bool
\bool_new:N \g_ufc_index_initialized_bool
\bool_new:N \g_ufc_table_typography_patched_bool

\cs_new_protected:Npn \ufc_table_check_version:
  {
    \IfPackageAtLeastTF{tabularray-abnt}{2025-08-08}
      { }
      {
        \ClassError{abntexto-ufc}
          {tabularray-abnt~2025-08-08~or~newer~is~required}
          {Update~the~TeX~distribution~before~using~tables=tabularray.}
      }
  }

% Compatibility adapter for the tabularray theme store used by tabularray-abnt.
\cs_new_protected:Npn \ufc_table_patch_theme:n #1
  {
    \tl_if_exist:cTF { g__tblr_theme_#1_code_tl }
      {
        \tl_gput_right:cn { g__tblr_theme_#1_code_tl }
          {
            % Keep the upper table identification/title at body size while
            % lower continuation/source/note text remains reduced.
            \bool_if:NTF \g_ufc_article_continuous_bool
              { \SetTblrStyle{caption,lasthead,capcont}{font=\abntsmall} }
              { \SetTblrStyle{caption,lasthead,capcont}{font=\normalsize} }
            \SetTblrStyle{firsthead-text,lasthead-text,conthead-text,lastfoot}{font=\abntsmall}

            % Retain the UFC source/remark label separator regardless of
            % upstream tabularray default changes. Scope to ABNT themes.
            \DefTblrTemplate { remark-sep } { ufc-remark-colon } {:\space}
            \SetTblrTemplate { remark-sep } { ufc-remark-colon }

            % Upstream caption/lasthead/continuation templates explicitly use
            % the 'abnt' variants, so changing only the active template fails.
            \DefTblrTemplate{firsthead-text}{abnt}
              {\par~\hfill(\ufc_doc_text:n {table-firsthead})}
            \DefTblrTemplate{conthead-text}{abnt}
              {\par~\hfill(\ufc_doc_text:n {table-conthead})}
            \DefTblrTemplate{lasthead-text}{abnt}
              {\par~\hfill(\ufc_doc_text:n {table-lasthead})}
            % IBGE 1993 §§4.10-4.12: source, general remarks, then specific notes.
            % The upstream tabularray default places specific notes first.
            % Override only the affected ABNT table theme's final foot order.
            \DefTblrTemplate { lastfoot } { ufc-ibge-note-order }
              {
                \UseTblrTemplate { remark } { default }
                \UseTblrTemplate { note } { default }
              }
            \SetTblrTemplate { lastfoot } { ufc-ibge-note-order }
          }
      }
      {
        \ClassError{abntexto-ufc}
          {tabularray-abnt~theme~'#1'~is~unavailable}
          {Update~tabularray-abnt~before~using~tables=tabularray.}
      }
  }

\cs_new_protected:Npn \ufc_table_apply_typography:
  {
    \bool_if:NF \g_ufc_table_typography_patched_bool
      {
        \ufc_table_patch_theme:n { abnt }
        \ufc_table_patch_theme:n { quadro }
        \bool_gset_true:N \g_ufc_table_typography_patched_bool
      }
  }



% Keep tabularray-abnt's public environment signature while migrating the
% closing rule to a last-page-only theme. The table parser needs literal body
% tokens: expanding the token list *inside* longtblr would misplace \toprule.
\tl_new:N \l_ufc_longabnttblr_body_tl
% Only the class-owned theme guarantees a replacement lastfoot separator.
\cs_new_protected:Npn \ufc_table_migrate_default_bottomrule:
  {
    \tl_if_in:NnT \l_ufc_longabnttblr_body_tl {\bottomrule[}
      {
        \ClassError {abntexto-ufc}
          {Optional~thickness~on~\string\bottomrule~is~not~supported~
           inside~longabnttblr}
          {Use~a~plain~\string\bottomrule~or~the~explicit~
           ufcibgelongtblr~environment.}
      }
    \tl_remove_all:Nn \l_ufc_longabnttblr_body_tl {\bottomrule}
  }
\cs_new_protected:Npn \ufc_table_render_longabnt:nnn #1#2#3
  {
    \ifdefined\AbntTblrFont \AbntTblrFont \fi
    \begin{longtblr}[theme=ufc-ibge-long,#1]{#2}
      #3
    \end{longtblr}
  }

% IBGE 1993 8.3(d): tabularray repeats a body-level
% \bottomrule on every longtblr sub-page. The class-owned longabnttblr
% adapter now migrates a literal body-level \bottomrule to lastfoot while
% preserving the public +o +m +b arguments. Do not patch internal row-foot
% code or change tallabnttblr/quadro. The strict opt-in environment remains.
\bool_new:N \g_ufc_ibge_long_initialized_bool
\cs_new_protected:Npn \ufc_table_register_ibge_long:
  {
    \bool_if:NF \g_ufc_ibge_long_initialized_bool
      {
        \NewTblrTheme { ufc-ibge-long }
          {
            % The existing abnt theme is already patched to preserve UFC
            % caption size and IBGE source/general/specific note order.
            \tl_use:c { g__tblr_theme_abnt_code_tl }
            \DefTblrTemplate { lastfoot } { ufc-ibge-long-conclusion }
              {
                \par\noindent\rule{\linewidth}{\heavyrulewidth}\par
                \UseTblrTemplate { remark } { default }
                \UseTblrTemplate { note } { default }
              }
            \SetTblrTemplate { lastfoot } { ufc-ibge-long-conclusion }
          }
        \NewDocumentEnvironment { ufcibgelongtblr } { O{} +m +b }
          {
            % Fail loudly instead of reintroducing a repeated intermediate
            % row-foot separator that negates the opt-in contract.
            \tl_if_in:nnT {##3} {\bottomrule}
              {
                \ClassError {abntexto-ufc}
                  {Do~not~use~\string\bottomrule~inside~ufcibgelongtblr}
                  {The~final~rule~is~supplied~by~the~table's~lastfoot~
                   template.~Remove~the~body-level~\string\bottomrule.}
              }
            \ifdefined\AbntTblrFont \AbntTblrFont \fi
            \begin{longtblr}[theme=ufc-ibge-long,##1]{##2}
              ##3
            \end{longtblr}
          }
          { }
        % Public tabularray-abnt-compatible default: retain optional
        % caption/remark metadata, colspec, and body-level booktabs syntax.
        % The ABNT lastfoot draws exactly one closing rule, so remove literal
        % \bottomrule tokens before passing the body into the table parser.
        \RenewDocumentEnvironment { longabnttblr } { +o +m +b }
          {
            \tl_set:Nn \l_ufc_longabnttblr_body_tl {##3}
            \IfNoValueTF{##1}
              {
                \ufc_table_migrate_default_bottomrule:
                \exp_args:NnnV \ufc_table_render_longabnt:nnn
                  {} {##2} \l_ufc_longabnttblr_body_tl
              }
              {
                % A caller-supplied theme may replace lastfoot. Do not remove
                % the original rule when its replacement is not guaranteed.
                \regex_match:nnF { (^|,) \s* theme \s* = } {##1}
                  { \ufc_table_migrate_default_bottomrule: }
                \exp_args:NnnV \ufc_table_render_longabnt:nnn
                  {##1} {##2} \l_ufc_longabnttblr_body_tl
              }
          }
          { }
        \bool_gset_true:N \g_ufc_ibge_long_initialized_bool
      }
  }


\keys_define:nn { ufc }
  {
    tables .choice:,
    tables / native .code:n =
      { \tl_gset:Nn \g_ufc_table_module_tl { native } },
    tables / tabularray .code:n =
      {
        \tl_gset:Nn \g_ufc_table_module_tl { tabularray }
        \RequirePackage{xcolor}
        \RequirePackage{tabularray-abnt}
        \ufc_table_check_version:
        \UseTblrLibrary{booktabs}
        \SetAbntTblrFont{\normalsize}
        \ufc_table_apply_typography:
        \ufc_table_register_ibge_long:
      },

    code .choice:,
    code / none .code:n =
      { \tl_gset:Nn \g_ufc_code_module_tl { none } },
    code / listings .code:n =
      {
        \tl_gset:Nn \g_ufc_code_module_tl { listings }
        \RequirePackage{listings}
        % Preserve the institutional text family without the fixed-column
        % inter-glyph spacing caused by a proportional typewriter mapping.
        % Keep indentation and contiguous identifiers readable in real PDFs.
        \lstset{basicstyle=\ttfamily\normalsize,columns=fullflexible,keepspaces=true}
      },
    code / minted .code:n =
      {
        \tl_gset:Nn \g_ufc_code_module_tl { minted }
        \RequirePackage{minted}
        % minted defaults to tt; abntexto-ufc maps tt to the institutional family.
        \setminted{fontfamily=tt,fontsize=\normalsize}
      },

    algorithms .choice:,
    algorithms / none .code:n =
      { \tl_gset:Nn \g_ufc_algorithm_module_tl { none } },
    algorithms / algpseudocodex .code:n =
      {
        \tl_gset:Nn \g_ufc_algorithm_module_tl { algpseudocodex }
        % Keep EndIf/EndWhile visible: hidden block endings still consume line
        % numbers in algpseudocodex and produce visually empty numbered lines.
        \PassOptionsToPackage{noEnd=false}{algpseudocodex}
        % Under PDF management, the upstream rightComments implementation
        % invokes tabto's alignment while math tagging is active and raises
        % "You can't use \halign in math mode." Preserve \Comment (including
        % its marker and contents) with the upstream non-aligned mode.
        % Legacy documents without \DocumentMetadata keep right alignment.
        \cs_if_exist:NT \IfPDFManagementActiveTF
          {
            \IfPDFManagementActiveTF
              { \PassOptionsToPackage{rightComments=false}{algpseudocodex} }
              { }
          }
        \RequirePackage{algpseudocodex}
      },

    glossary .choice:,
    glossary / none .code:n =
      { \tl_gset:Nn \g_ufc_glossary_module_tl { none } },
    glossary / glossaries .code:n =
      {
        \tl_gset:Nn \g_ufc_glossary_module_tl { glossaries }
        \bool_if:NF \g_ufc_glossary_initialized_bool
          {
            \PassOptionsToPackage{lang-warn=false}{datatool-base}
            \RequirePackage[acronym,toc=false]{glossaries}
            \makeglossaries
            \ufc_setup_glossary_module:
            \bool_gset_true:N \g_ufc_glossary_initialized_bool
          }
      },

    index .choice:,
    index / none .code:n =
      { \tl_gset:Nn \g_ufc_index_module_tl { none } },
    index / imakeidx .code:n =
      {
        \tl_gset:Nn \g_ufc_index_module_tl { imakeidx }
        \bool_if:NF \g_ufc_index_initialized_bool
          {
            \RequirePackage{imakeidx}
            \makeindex
            \ufc_setup_index_module:
            \bool_gset_true:N \g_ufc_index_initialized_bool
          }
      },
  }

\tl_gset:Nn \g_ufc_table_module_tl { native }
\tl_gset:Nn \g_ufc_code_module_tl { none }
\tl_gset:Nn \g_ufc_algorithm_module_tl { none }
\tl_gset:Nn \g_ufc_glossary_module_tl { none }
\tl_gset:Nn \g_ufc_index_module_tl { none }

\ExplSyntaxOff


% ============================================================================
% Pre-textual elements
% ============================================================================

\RequirePackage{pdfpages}
\RequirePackage{ragged2e}

\makeatletter
% ABNTexto 1.1 uses a custom entry renderer rather than the kernel's
% dottedtocline. The PDF-management hyperref driver installs links through
% contentsline hooks, which the upstream renderer does not invoke.
% Only adapt lists read through the UFC entry point, and leave the legacy
% hyperref driver (which wraps the entry arguments itself) untouched.
\newcommand{\ufc@toclevel}{0}
\newcommand{\ufc@linkedextline}[5]{%
  \begingroup
    \parindent=0pt \leftskip=#1\relax
    \rightskip=\extrightmargin\relax \parfillskip=-\rightskip
    \advance\leftskip by#2\relax
    \hookextline \hskip-#2\relax
    \UseHookWithArguments{contentsline/text/before}{4}%
      {\ufc@toclevel}{#4}{#5}{\@contentsline@destination}%
    #3{#4}%
    \UseHookWithArguments{contentsline/text/after}{4}%
      {\ufc@toclevel}{#4}{#5}{\@contentsline@destination}%
    \extleaders \nobreak\hbox to\extpagenumwidth{\hfil
      \UseHookWithArguments{contentsline/page/before}{4}%
        {\ufc@toclevel}{#4}{#5}{\@contentsline@destination}%
      #5%
      \UseHookWithArguments{contentsline/page/after}{4}%
        {\ufc@toclevel}{#4}{#5}{\@contentsline@destination}%
      \noprotrusion}%
    \nbpar
  \endgroup
}
\newcommand{\ufc@enabletoclinks}{%
  \let\ufc@originalcontentsline\contentsline
  \def\contentsline##1##2##3##4{%
    \@ifundefined{toclevel@##1}{\def\ufc@toclevel{0}}%
      {\edef\ufc@toclevel{\csname toclevel@##1\endcsname}}%
    \ufc@originalcontentsline{##1}{##2}{##3}{##4}%
  }%
  \let\extline\ufc@linkedextline
}
\newcommand{\ufcstarttoc}[1]{%
  \begingroup
    \ifdefined\IfDocumentMetadataT
      \IfDocumentMetadataT{%
        \IfHookExistsTF{contentsline/text/before}{\ufc@enabletoclinks}{}%
      }%
    \fi
    \@starttoc{#1}%
  \endgroup
}

% Keep one unified illustration list in source order while preserving typed lists.
\def\loilabelwidth{5.4em}
\def\loiifont{\maintocfont}
\def\l@loii{\extline{0pt}{\loilabelwidth}{\loiifont}}
\AddToHook{begindocument}{%
  \let\ufc@baseaddtoext\addtoext
  \def\addtoext#1#2#3{%
    \ufc@baseaddtoext{#1}{#2}{#3}%
    \def\ufc@ext{#1}%
    \def\ufc@lof{lof}%
    \def\ufc@logr{logr}%
    \def\ufc@loq{loq}%
    \ifx\ufc@ext\ufc@lof \ufc@baseaddtoext{loi}{loii}{#3}\fi
    \ifx\ufc@ext\ufc@logr \ufc@baseaddtoext{loi}{loii}{#3}\fi
    \ifx\ufc@ext\ufc@loq \ufc@baseaddtoext{loi}{loii}{#3}\fi
  }%
}
\makeatother

\ExplSyntaxOn

\cs_new_protected:Npn \ufc_input_file:n #1
  {
    \InputIfFileExists{#1}{}{%
      \ClassWarningNoLine{abntexto-ufc}{Input~file~'#1'~not~found}%
    }
  }

\cs_new_protected:Npn \ufc_pretextual_heading:n #1
  {
    \begin{center}
      \bfseries\MakeUppercase{#1}\par
    \end{center}
    \vspace{\baselineskip}
  }

\NewDocumentCommand \ufcPretextualHeading { m }
  { \ufc_pretextual_heading:n {#1} }

\cs_new:Npn \ufc_title_text:
  {
    \MakeUppercase{\ufc_meta_use:n {title}}
    \ufc_meta_if_blank:nF {subtitle}
      {:\space\MakeUppercase{\ufc_meta_use:n {subtitle}}}
  }

\cs_new_protected:Npn \ufc_optional_upper_line:n #1
  {
    \ufc_meta_if_blank:nF {#1}
      { \MakeUppercase{\ufc_meta_use:n {#1}}\par }
  }

\cs_new_protected:Npn \ufc_print_visible_author:
  {
    \ufcIfAnonymizedProjectTF
      {
        \ufc_meta_if_blank:nF {project-identifier}
          { \MakeUppercase{\ufc_meta_use:n {project-identifier}}\par }
      }
      {
        \ufc_meta_if_blank:nF {author}
          { \MakeUppercase{\ufc_meta_use:n {author}}\par }
      }
  }

\cs_new:Npn \ufc_orientation_label:
  {
    \str_if_eq:eeTF {\ufc_meta_use:n {advisor-feminine-label}} {true}
      {\ufc_doc_text:n {advisor-female}}
      {\ufc_doc_text:n {advisor-male}}
  }

\cs_new:Npn \ufc_coorientation_label:
  {
    \str_if_eq:eeTF {\ufc_meta_use:n {coadvisor-feminine-label}} {true}
      {\ufc_doc_text:n {coadvisor-female}}
      {\ufc_doc_text:n {coadvisor-male}}
  }

\cs_new:Npn \ufc_project_type_text:
  {
    \bool_if:NTF \g_ufc_project_type_explicit_bool
      {\ufc_meta_use:n {project-type}}
      {\ufc_doc_text:n {default-project-type}}
  }

% Preserve the original canonical Portuguese formula byte-for-byte in the
% default/explicit PT path. Non-PT project nature statements are localized,
% while an author-provided complete nature-statement still takes precedence.
\cs_new:Npn \ufc_project_nature_text:
  {
    \str_if_eq:VnTF \g_ufc_document_language_tl {pt}
      {
        \ufc_meta_use:n {project-type}~apresentado~à~
        \ufc_submission_entity_display:.
      }
      {\ufc_doc_text:n {nature-project}}
  }

\cs_new:Npn \ufc_nature_text:
  {
    \str_case:VnF \g_ufc_document_type_tl
      {
        {undergraduate-capstone}{\ufc_doc_text:n {nature-undergraduate}}
        {specialization-capstone}{\ufc_doc_text:n {nature-specialization}}
        {masters-thesis}{\ufc_doc_text:n {nature-masters}}
        {doctoral-thesis}{\ufc_doc_text:n {nature-doctoral}}
        {research-project}
          {
            \ufc_meta_if_blank:nTF {project-nature-statement}
              {\ufc_project_nature_text:}
              {\ufc_meta_use:n {project-nature-statement}}
          }
        {anonymized-research-project}
          {
            \ufc_meta_if_blank:nTF {project-nature-statement}
              {\ufc_project_nature_text:}
              {\ufc_meta_use:n {project-nature-statement}}
          }
      }
      {}
  }

\cs_new_protected:Npn \ufc_print_advisors:
  {
    \ufcIfAnonymizedProjectTF
      {}
      {
        \ufc_meta_if_blank:nF {advisor}
          {
            \par\ufc_orientation_label:\c_colon_str\space
            \ufc_meta_use:n {advisor}.
          }
        \ufc_meta_if_blank:nF {coadvisor}
          {
            \par\ufc_coorientation_label:\c_colon_str\space
            \ufc_meta_use:n {coadvisor}.
          }
      }
  }

\int_new:N \l_ufc_committee_count_int
\dim_new:N \l_ufc_signature_gap_dim

\cs_new_protected:Npn \ufc_count_committee_key:n #1
  {
    \ufc_meta_if_blank:nF {#1}
      { \int_incr:N \l_ufc_committee_count_int }
  }

\cs_new_protected:Npn \ufc_setup_signature_spacing:
  {
    \int_zero:N \l_ufc_committee_count_int
    \ufc_count_committee_key:n {advisor}
    \ufc_count_committee_key:n {coadvisor}
    \ufc_count_committee_key:n {examiner-2}
    \ufc_count_committee_key:n {examiner-3}
    \ufc_count_committee_key:n {examiner-4}
    \ufc_count_committee_key:n {examiner-5}
    \ufc_count_committee_key:n {examiner-6}

    % Editorial three/four-member specimens have handwriting space ABOVE
    % each rule, with compact line/name/institution groups. Other public
    % class users may have larger committees: retain adaptive compression.
    \dim_set:Nn \l_ufc_signature_gap_dim { 1.65\baselineskip }
    \int_compare:nNnT { \l_ufc_committee_count_int } > {4}
      { \dim_set:Nn \l_ufc_signature_gap_dim { .25\baselineskip } }
    \int_compare:nNnT { \l_ufc_committee_count_int } > {5}
      { \dim_zero:N \l_ufc_signature_gap_dim }
    \int_compare:nNnT { \l_ufc_committee_count_int } > {6}
      { \dim_set:Nn \l_ufc_signature_gap_dim { -.4\baselineskip } }
  }

\cs_new_protected:Npn \ufc_signature_from_keys:nnn #1#2#3
  {
    \ufc_meta_if_blank:nF {#1}
      {
        \par\vspace{\l_ufc_signature_gap_dim}
        \begingroup
          % No inter-paragraph whitespace inside each signature group.
          % Leave sufficient free space between groups for handwritten signing.
          \centering\singlesp\setlength{\parskip}{0pt}
          % Approximately half the A4 sheet width in the supplied UFC
          % signature specimen, instead of the former short 8 cm rule.
          \rule{10.5cm}{0.5pt}\par\nobreak
          \ufc_meta_use:n {#1}
          \tl_if_blank:nF {#3} {~(#3)}
          \par\nobreak
          \ufc_meta_if_blank:nF {#2}
            { \ufc_meta_use:n {#2}\par }
        \endgroup
      }
  }

\cs_new_protected:Npn \ufc_advisor_signature:
  {
    \ufc_signature_from_keys:nnn
      {advisor}
      {advisor-institution}
      {\ufc_orientation_label:}
  }

\cs_new_protected:Npn \ufc_coadvisor_signature:
  {
    \ufc_signature_from_keys:nnn
      {coadvisor}
      {coadvisor-institution}
      {\ufc_coorientation_label:}
  }

\cs_new_protected:Npn \ufc_examiner_signature:n #1
  {
    \ufc_signature_from_keys:nnn
      {examiner-#1}
      {examiner-#1-institution}
      {}
  }

\cs_new_protected:Npn \ufc_approval_page:
  {
    \ufcIfProjectTF
      {}
      {
        \clearpage
        \thispagestyle{empty}
        \begingroup
          \centering
          \MakeUppercase{\ufc_meta_use:n {author}}\par
          \vspace{2\baselineskip}
          \bfseries\ufc_title_text:\par
          \normalfont
          \vspace{2\baselineskip}
          \noindent\hspace*{8cm}%
          \begin{minipage}{\dimexpr\textwidth-8cm\relax}
            \singlesp\ufc_nature_text:
          \end{minipage}\par
          \vspace{\baselineskip}
          \raggedright
          \ufc_doc_text:n {approved-on}:~\ufc_meta_use:n {approval-date}\par
          \vspace{\baselineskip}
          \centering\bfseries \ufc_doc_text:n {examining-committee}\normalfont\par
          \ufc_setup_signature_spacing:
          % The first block also provides a pen-signing area.
          \vspace{.7\baselineskip}
          \ufc_advisor_signature:
          \ufc_coadvisor_signature:
          \ufc_examiner_signature:n {2}
          \ufc_examiner_signature:n {3}
          \ufc_examiner_signature:n {4}
          \ufc_examiner_signature:n {5}
          \ufc_examiner_signature:n {6}
        \endgroup
        \clearpage
      }
  }

\NewDocumentCommand \ufcPrintApprovalPage { }
  { \ufc_approval_page: }

% UFC dedicatory and epigraph blocks start below the physical page midpoint.
\NewDocumentCommand \ufcPrintDedication { m }
  {
    \clearpage
    \thispagestyle{empty}
    \vspace*{.5\textheight}
    \noindent\hspace*{8cm}%
    \begin{minipage}{\dimexpr\textwidth-8cm\relax}
      \onehalfsp\justifying
      \setlength{\parindent}{0pt}
      \ufc_input_file:n {#1}
    \end{minipage}\par
    \vfill
    \clearpage
  }

\NewDocumentCommand \ufcPrintAcknowledgments { m }
  {
    \clearpage
    \thispagestyle{empty}
    \exp_args:Ne \ufc_pretextual_heading:n { \ufc_label:n {acknowledgments} }
    \justifying\ufc_input_file:n {#1}
    \clearpage
  }

\cs_new_protected:Npn \ufc_epigraph_short:n #1
  {
    \clearpage
    \thispagestyle{empty}
    \vspace*{.5\textheight}
    \noindent\hspace*{8cm}%
    \begin{minipage}{\dimexpr\textwidth-8cm\relax}
      \textquotedblleft\ufc_input_file:n {#1}\textquotedblright
      \ufc_meta_if_blank:nF {epigraph-author}
        { \par\raggedleft\ufc_meta_use:n {epigraph-author} }
    \end{minipage}\par
    \vfill
    \clearpage
  }

\cs_new_protected:Npn \ufc_epigraph_long:n #1
  {
    \clearpage
    \thispagestyle{empty}
    \vspace*{.5\textheight}
    \noindent\hspace*{4cm}%
    \begin{minipage}{\dimexpr\textwidth-4cm\relax}
      \fontsize{10}{12}\selectfont
      \singlesp
      \justifying
      \setlength{\parindent}{0pt}
      \ufc_input_file:n {#1}
      \ufc_meta_if_blank:nF {epigraph-author}
        { \par\raggedleft\ufc_meta_use:n {epigraph-author} }
    \end{minipage}\par
    \vfill
    \clearpage
  }

\NewDocumentCommand \ufcPrintEpigraph { O{short} m }
  {
    \str_case:nnF {#1}
      {
        {short} { \ufc_epigraph_short:n {#2} }
        {long} { \ufc_epigraph_long:n {#2} }
      }
      {
        \ClassError{abntexto-ufc}
          {Invalid~epigraph~type~'#1'}
          {Use~\string\ufcPrintEpigraph[short]~or~\string\ufcPrintEpigraph[long].}
      }
  }

\NewDocumentCommand \ufcPrintErrata { m }
  {
    \clearpage
    \thispagestyle{empty}
    \exp_args:Ne \ufc_pretextual_heading:n { \ufc_label:n {errata} }
    \justifying
    \ufc_input_file:n {#1}
    \clearpage
  }

% Main text language is independent from presentation headings and PDF metadata.
% Existing Portuguese/English summary commands below remain unchanged.
\cs_new_protected:Npn \ufc_summary_select_language:n #1
  {
    \str_case:nnF {#1}
      {
        {pt}{\selectlanguage{brazilian}}
        {en}{\selectlanguage{english}}
        {es}{
          \IfFileExists{spanish.ldf}
            {\selectlanguage{spanish}}
            {\ClassError{abntexto-ufc}
               {Spanish~Babel~support~is~not~installed}
               {Install~the~babel-spanish~language~package.}}
        }
        {fr}{
          \IfFileExists{french.ldf}
            {\selectlanguage{french}}
            {\ClassError{abntexto-ufc}
               {French~Babel~support~is~not~installed}
               {Install~the~babel-french~language~package.}}
        }
      }
      {
        \ClassError{abntexto-ufc}
          {Unsupported~summary~language~'#1'}
          {Use~pt,~en,~es~or~fr.}
      }
  }
\cs_new_protected:Npn \ufc_summary_mark_language:n #1
  {
    \prop_if_in:NnTF \g_ufc_summary_seen_prop {#1}
      {
        \ClassError{abntexto-ufc}
          {Duplicate~summary~language~'#1'}
          {Each~language~may~appear~only~once~with~the~new~summary~API.}
      }
      { \prop_gput:Nnn \g_ufc_summary_seen_prop {#1} {present} }
  }

\AtBeginDocument
  {
    \bool_if:NT \g_ufc_document_language_explicit_bool
      { \exp_args:NV \ufc_summary_select_language:n \g_ufc_document_language_tl }
  }

% Bind inherited LaTeX/abntexto and tabularray-abnt caption names only for
% explicitly internationalized documents; preserve all legacy defaults.
\cs_new_protected:Npn \ufc_localize_inherited_names:
  {
    \bool_if:NT \g_ufc_document_language_explicit_bool
      {
        % Babel restores language-specific caption names after summary switches.
        % Preserve Tabla/Tableau for numeric tables and keep cuadro separate.
        \cs_if_exist:NT \captionsspanish
          { \addto\captionsspanish{\def\tablename{Tabla}} }
        \cs_if_exist:NT \captionsfrench
          { \addto\captionsfrench{\def\tablename{Tableau}} }
        \cs_if_exist:NT \appendixname
          { \cs_gset:Npn \appendixname { \ufc_doc_text:n {appendix} } }
        \cs_if_exist:NT \annexname
          { \cs_gset:Npn \annexname { \ufc_doc_text:n {annex} } }
        % Bind the real abntexto appendix/annex heading and TOC labels.
        \cs_if_exist:NT \appendixlabel
          { \cs_gset:Npn \appendixlabel { \ufc_doc_text:n {appendix}~\theappendix~---~ } }
        \cs_if_exist:NT \annexlabel
          { \cs_gset:Npn \annexlabel { \ufc_doc_text:n {annex}~\theannex~---~ } }
        \cs_if_exist:NT \indexname
          { \cs_gset:Npn \indexname { \ufc_doc_text:n {index} } }
        \cs_if_exist:NT \figurename
          { \cs_gset:Npn \figurename { \ufc_doc_text:n {caption-figure} } }
        \cs_if_exist:NT \tablename
          { \cs_gset:Npn \tablename { \ufc_doc_text:n {caption-table} } }
        % The upstream legend label has active ~ tokens. Spanish Babel
        % treats them as shorthands and the trailing one fails inside a box.
        % Rebind only in explicit locales and retain nonbreaking spaces.
        \cs_if_exist:NT \legendlabel
          {
            \cs_gset:Npn \legendlabel
              {
                \currentlegendID\nobreakspace{}
                \thelegend\nobreakspace{}---\nobreakspace{}
              }
          }
        % The upstream multi-object path aliases legendlabel to this macro.
        \cs_if_exist:NT \sublegendlabel
          {
            \cs_gset:Npn \sublegendlabel
              { (\alph{subplace})\nobreakspace{} }
          }
        % The pinned upstream alternative macro has delimited arguments
        % [#1]#2, which etoolbox cannot reliably append to. Preserve its
        % original body and restore the stable separator immediately after.
        \cs_if_exist:NT \alternativesublegend
          {
            \cs_new_eq:NN \ufc_original_alternativesublegend \alternativesublegend
            \cs_set_protected:Npn \alternativesublegend [##1]##2
              {
                \ufc_original_alternativesublegend [##1] {##2}
                \cs_set:Npn \legendlabel
                  {
                    \currentlegendID\nobreakspace{}
                    \thelegend\nobreakspace{}---\nobreakspace{}
                  }
                \ignorespaces
              }
          }
        \cs_if_exist:NT \srclabel
          { \cs_gset:Npn \srclabel { \ufc_doc_text:n {source-label}:~ } }
        % The public object-note command uses this separate inherited prefix.
        \cs_if_exist:NT \abntextonotelabel
          { \cs_gset:Npn \abntextonotelabel { \ufc_doc_text:n {note-label}:~ } }
        \cs_if_exist:NT \quadroname
          { \cs_gset:Npn \quadroname { \ufc_doc_text:n {caption-text-table} } }
        \cs_if_exist:NT \listquadroname
          { \cs_gset:Npn \listquadroname { \ufc_label:n {text-tables} } }
      }
  }
\AddToHook{begindocument/end}{\ufc_localize_inherited_names:}


\NewDocumentCommand \ufcSummaryKeywordsInLanguage { m m }
  {
    \str_case:nnF {#1}
      { {pt}{} {en}{} {es}{} {fr}{} }
      {
        \ClassError{abntexto-ufc}
          {Unsupported~summary~keyword~language~'#1'}
          {Use~pt,~en,~es~or~fr.}
      }
    \par\vspace{\baselineskip}
    \noindent
    \textbf{\prop_item:Nn \g_ufc_summary_keywords_prop {#1}:}\space #2
  }

\NewDocumentCommand \ufcPrintSummaryInLanguage { m m }
  {
    \ufc_summary_mark_language:n {#1}
    \clearpage
    \thispagestyle{empty}
    \begingroup
      \ufc_summary_select_language:n {#1}
      % In an opt-in summary the legacy keyword helpers follow this
      % summary's language, rather than a fixed PT/EN label. Definitions
      % remain local to this group; old summary/abstract commands retain
      % their historical behavior outside it.
      \RenewDocumentCommand \ufcSummaryKeywords { m }
        { \ufcSummaryKeywordsInLanguage {#1} {##1} }
      \RenewDocumentCommand \keywords { m }
        { \ufcSummaryKeywordsInLanguage {#1} {##1} }
      \exp_args:Ne \ufc_pretextual_heading:n
        { \prop_item:Nn \g_ufc_summary_headings_prop {#1} }
      \setlength{\parindent}{0pt}
      \justifying\ufc_input_file:n {#2}
    \endgroup
    \clearpage
  }

% Required two-version policy: PT -> PT+EN; EN/ES/FR -> main+PT.
% The language identifiers, rather than interface label preferences, determine
% the headings, keyword labels and local Babel language.
\NewDocumentCommand \ufcPrintRequiredSummaries { m m }
  {
    \exp_args:NV \ufc_summary_required_pair:nnn
      \g_ufc_document_language_tl {#1}{#2}
  }
\cs_new_protected:Npn \ufc_summary_required_pair:nnn #1#2#3
  {
    \ufcPrintSummaryInLanguage{#1}{#2}
    \str_if_eq:nnTF {#1}{pt}
      {\ufcPrintSummaryInLanguage{en}{#3}}
      {\ufcPrintSummaryInLanguage{pt}{#3}}
  }

% An optional third (English) version only makes sense for ES/FR manuscripts.
\NewDocumentCommand \ufcPrintOptionalEnglishSummary { m }
  {
    \str_case:VnF \g_ufc_document_language_tl
      {
        {es}{\ufcPrintSummaryInLanguage{en}{#1}}
        {fr}{\ufcPrintSummaryInLanguage{en}{#1}}
      }
      {
        \ClassError{abntexto-ufc}
          {Optional~English~summary~duplicates~the~required~pair}
          {Only~ES/FR~manuscripts~can~add~an~optional~English~summary.}
      }
  }

\ProvideDocumentCommand \ufcSummaryKeywords { m }
  {
    \par\vspace{\baselineskip}
    \noindent\textbf{Palavras-chave:}\space #1
  }

\ProvideDocumentCommand \keywords { m }
  {
    \par\vspace{\baselineskip}
    \noindent\textbf{Keywords:}\space #1
  }

\NewDocumentCommand \ufcPrintSummary { m }
  {
    \clearpage
    \thispagestyle{empty}
    \ufc_pretextual_heading:n {Resumo}
    \begingroup
      \setlength{\parindent}{0pt}
      \justifying\ufc_input_file:n {#1}
    \endgroup
    \clearpage
  }

\NewDocumentCommand \ufcPrintAbstract { m }
  {
    \clearpage
    \thispagestyle{empty}
    \begingroup
      \selectlanguage{english}
      \ufc_pretextual_heading:n {Abstract}
      \setlength{\parindent}{0pt}
      \justifying\ufc_input_file:n {#1}
    \endgroup
    \clearpage
  }

\cs_new_protected:Npn \ufc_pretextual_list:nn #1#2
  {
    \clearpage
    \thispagestyle{empty}
    \ufc_pretextual_heading:n {#1}
    #2
    \clearpage
  }

\NewDocumentCommand \ufcPrintListOfIllustrations { }
  { \exp_args:Ne \ufc_pretextual_list:nn { \ufc_label:n {illustrations} } {\ufcstarttoc{loi}} }

\NewDocumentCommand \ufcPrintListOfFigures { }
  { \exp_args:Ne \ufc_pretextual_list:nn { \ufc_label:n {figures} } {\ufcstarttoc{lof}} }

\NewDocumentCommand \ufcPrintListOfTables { }
  { \exp_args:Ne \ufc_pretextual_list:nn { \ufc_label:n {tables} } {\ufcstarttoc{lot}} }

\NewDocumentCommand \ufcPrintListOfTextTables { }
  { \exp_args:Ne \ufc_pretextual_list:nn { \ufc_label:n {text-tables} } {\ufcstarttoc{loq}} }

\NewDocumentCommand \ufcPrintListOfAbbreviationsAndAcronyms { m }
  {
    \exp_args:Ne \ufc_pretextual_list:nn
      { \ufc_label:n {abbreviations} }
      {\ufc_input_file:n {#1}}
  }

\NewDocumentCommand \ufcPrintListOfSymbols { m }
  {
    \exp_args:Ne \ufc_pretextual_list:nn
      { \ufc_label:n {symbols} }
      {\ufc_input_file:n {#1}}
  }

\NewDocumentEnvironment { ufcdefinitionlist } { O{3cm} }
  {
    \begin{description}[
      style=standard,
      align=left,
      leftmargin=#1,
      labelwidth=\dimexpr#1-.3cm\relax,
      labelsep=.3cm,
      font=\normalfont,
      itemsep=0pt,
      parsep=0pt,
      topsep=0pt
    ]
  }
  { \end{description} }

\NewDocumentCommand \ufcListEntry { m m }
  { \item[#1] #2 }

\NewDocumentCommand \ufcPrintTableOfContents { }
  {
    \clearpage
    \thispagestyle{empty}
    \exp_args:Ne \ufc_pretextual_heading:n { \ufc_label:n {contents} }
    \ufcstarttoc{toc}
    \clearpage
  }

\ExplSyntaxOff


% ============================================================================
% Institutional assets
% ============================================================================

\ExplSyntaxOn

\tl_new:N \g_ufc_coat_of_arms_file_tl
\tl_gset:Nn \g_ufc_coat_of_arms_file_tl { assets/institutional/ufc-coat-of-arms.png }

\keys_define:nn { ufc }
  {
    coat-of-arms-file .tl_gset:N = \g_ufc_coat_of_arms_file_tl
  }

\cs_new_protected:Npn \ufc_include_coat_of_arms:n #1
  {
    \file_if_exist:nTF {#1}
      {
        \includegraphics[width=2.2cm]{#1}
        \par\vspace{.3\baselineskip}
      }
      {
        \ClassWarningNoLine{abntexto-ufc}
          {UFC~coat~of~arms~asset~not~found;~configure~coat-of-arms-file}
      }
  }

\cs_new_protected:Npn \ufc_print_coat_of_arms:
  {
    \bool_if:NT \g_ufc_coat_of_arms_bool
      { \exp_args:NV \ufc_include_coat_of_arms:n \g_ufc_coat_of_arms_file_tl }
  }

\ExplSyntaxOff


% ============================================================================
% Academic work profiles
% ============================================================================

% NBR 14724:2024: volume identification and continuous pagination.
\ExplSyntaxOn

\int_new:N \g_ufc_initial_page_int
\int_new:N \l_ufc_catalog_page_int
\bool_new:N \l_ufc_catalog_included_bool
\int_gset:Nn \g_ufc_initial_page_int {1}

\keys_define:nn { ufc }
  {
    initial-page .code:n =
      {
        \int_compare:nNnTF {#1} > {0}
          {
            \int_gset:Nn \g_ufc_initial_page_int {#1}
            % A new logical even page must not reverse the physical sheet.
            \int_if_odd:nTF {#1}
              { \bool_gset_false:N \g_ufc_physical_parity_inverted_bool }
              { \bool_gset_true:N \g_ufc_physical_parity_inverted_bool }
          }
          {
            \ClassError{abntexto-ufc}
              {Invalid~initial-page~'#1'}
              {Use~an~integer~greater~than~zero.}
          }
      }
  }

\AtBeginDocument
  { \setcounter{page}{\int_use:N \g_ufc_initial_page_int} }

\cs_new_protected:Npn \ufc_work_volume_line:
  {
    \ufc_meta_if_blank:nF {volume}
      { \ufc_doc_text:n {volume}~\ufc_meta_use:n {volume}\par }
  }

\cs_new_protected:Npn \ufc_cover_program_lines:
  {
    \str_case:Vn \g_ufc_document_type_tl
      {
        {undergraduate-capstone}
          {
            \ufc_meta_if_blank:nF {undergraduate-program}
              {
                \MakeUppercase
                  {\ufc_doc_text:n {undergraduate-program-line}~\ufc_meta_use:n {undergraduate-program}}\par
              }
          }
        {specialization-capstone}
          {
            \ufc_meta_if_blank:nF {specialization-program}
              {
                \MakeUppercase
                  {\ufc_doc_text:n {specialization-program-line}~\ufc_meta_use:n {specialization-program}}\par
              }
          }
        {masters-thesis}
          {
            \ufc_optional_upper_line:n {masters-graduate-program}
            \ufc_optional_upper_line:n {masters-program}
          }
        {doctoral-thesis}
          {
            \ufc_optional_upper_line:n {doctoral-graduate-program}
            \ufc_optional_upper_line:n {doctoral-program}
          }
      }
  }

\cs_new_protected:Npn \ufc_cover:
  {
    \clearpage
    \thispagestyle{empty}
    \begingroup
      \centering\bfseries
      \ufc_print_coat_of_arms:
      \MakeUppercase{\ufc_institution_display:}\par
      \ufc_optional_upper_line:n {center}
      \ufc_optional_upper_line:n {department}
      \ufc_cover_program_lines:
      \vspace{2cm}
      \ufc_print_visible_author:
      \vfill
      \ufc_title_text:\par
      \ufc_work_volume_line:
      \vfill
      \MakeUppercase{\ufc_meta_use:n {location}}\par
      \ufc_meta_use:n {year}\par
    \endgroup
    % The external cover is uncounted. Its page anchor must not
    % take the name of the first counted page after the reset.
    \group_begin:
      \hypersetup{pageanchor=false}
      \clearpage
    \group_end:
    \setcounter{page}{\int_use:N \g_ufc_initial_page_int}
  }

\NewDocumentCommand \ufcPrintCover { }
  {
    \str_if_eq:VnF \g_ufc_cover_mode_tl {false}
      { \ufc_cover: }
  }

\AddToHook{cmd/ufcPrintCover/after}
  { \setcounter{page}{\int_use:N \g_ufc_initial_page_int} }

\cs_new_protected:Npn \ufc_title_page:
  {
    \clearpage
    \thispagestyle{empty}
    \begingroup
      \centering
      \ufc_print_visible_author:
      \vspace{4cm}
      \bfseries\ufc_title_text:\par
      \ufc_work_volume_line:
      \normalfont
      \vspace{4cm}
      \noindent\hspace*{8cm}%
      \begin{minipage}{\dimexpr\textwidth-8cm\relax}
        \singlesp
        \ufc_nature_text:
        \ufc_print_advisors:
      \end{minipage}\par
      \vfill
      \MakeUppercase{\ufc_meta_use:n {location}}\par
      \ufc_meta_use:n {year}\par
    \endgroup
    \clearpage
  }

\NewDocumentCommand \ufcPrintTitlePage { O{} }
  { \ufc_title_page: }

% NBR 14724:2024: the catalog-data verso is physical but neither counted nor numbered.
\cs_new_protected:Npn \ufc_catalog_card:n #1
  {
    \bool_if:NT \g_ufc_catalog_card_bool
      {
        \int_set:Nn \l_ufc_catalog_page_int { \value{page} }
        \bool_set_false:N \l_ufc_catalog_included_bool
        \IfFileExists{#1.pdf}
          {
            \includepdf[pages=1,pagecommand={\thispagestyle{empty}}]{#1.pdf}
            \bool_set_true:N \l_ufc_catalog_included_bool
          }
          {
            \IfFileExists{#1}
              {
                \includepdf[pages=1,pagecommand={\thispagestyle{empty}}]{#1}
                \bool_set_true:N \l_ufc_catalog_included_bool
              }
              { \ClassWarningNoLine{abntexto-ufc}{Catalog~card~file~'#1'~not~found} }
          }
        \bool_if:NT \l_ufc_catalog_included_bool
          {
            \setcounter{page}{\int_use:N \l_ufc_catalog_page_int}
            \str_if_eq:VnT \g_ufc_print_mode_tl {double-sided}
              { \ufcRegisterUncountedPhysicalPage }
          }
      }
  }

\NewDocumentCommand \ufcPrintCatalogCard { m }
  { \ufc_catalog_card:n {#1} }

\ExplSyntaxOff


% ============================================================================
% Scientific article presentation
% ============================================================================

% Scientific-article presentation is implemented incrementally from the
% retained authority contract in docs/ARTICLE-NORMATIVE-CONTRACT.md.
% Required front-block elements, optional foreign elements and the article-only
% body typography route are available without changing non-article profiles.

\ExplSyntaxOn

\cs_new_protected:Npn \ufc_article_require_profile:
  {
    \str_if_eq:VnF \g_ufc_document_type_tl {scientific-article}
      {
        \ClassError{abntexto-ufc}
          {Scientific-article~command~used~outside~the~scientific-article~profile}
          {Set~type=scientific-article~before~using~article-specific~commands.}
      }
  }

\cs_new_protected:Npn \ufc_article_require_meta:n #1
  {
    \ufc_meta_if_blank:nT {#1}
      {
        \ClassError{abntexto-ufc}
          {Required~scientific-article~metadata~'#1'~is~missing}
          {Provide~the~required~value~through~\string\ufcsetup.}
      }
  }

\cs_new_protected:Npn \ufc_article_require_summary:n #1
  {
    \tl_if_blank:nT {#1}
      {
        \ClassError{abntexto-ufc}
          {Required~scientific-article~primary~summary~is~missing}
          {Provide~the~primary-language~summary~to~\string\ufcPrintArticleFrontMatter.}
      }
  }

\cs_new_protected:Npn \ufc_article_primary_title:
  {
    \begin{center}
      \begingroup
        \normalsize\singlesp\bfseries
        \ufc_title_text:\par
      \endgroup
    \end{center}
  }

\cs_new_protected:Npn \ufc_article_author:
  {
    \begingroup
      \raggedleft
      \ufc_meta_use:n {author}%
      \footnote{\ufc_meta_use:n {article-author-note}}\par
    \endgroup
  }

\cs_new_protected:Npn \ufc_article_dates:
  {
    \par\noindent
    \ufc_doc_text:n {submitted-on}:~\ufc_meta_use:n {submission-date}.\space
    \ufc_doc_text:n {article-approved-on}:~\ufc_meta_use:n {approval-date}.\par
  }

\cs_new_protected:Npn \ufc_article_primary_summary:n #1
  {
    \par\vspace{\baselineskip}
    \begingroup
      \singlesp
      \setlength{\parindent}{0pt}
      \justifying
      \noindent\textbf{
        \prop_item:Ne \g_ufc_summary_headings_prop
          {\tl_use:N \g_ufc_document_language_tl}:}\space #1\par
    \endgroup
  }

% Foreign title and summary are independently optional. Their rendering here
% is intentionally minimal: optionality and routing are proven without
% inventing typography requirements absent from the retained rules.
\cs_new_protected:Npn \ufc_article_foreign_title:n #1
  {
    \tl_if_blank:nF {#1}
      {
        \par\vspace{\baselineskip}
        \begingroup
          \noindent #1\par
        \endgroup
      }
  }

\cs_new_protected:Npn \ufc_article_foreign_summary:n #1
  {
    \tl_if_blank:nF {#1}
      {
        \par\vspace{\baselineskip}
        \begingroup
          \setlength{\parindent}{0pt}
          \justifying
          \noindent #1\par
        \endgroup
      }
  }

% Explicit translated article summary. Existing two-argument
% \ufcPrintArticleForeignElements remains unchanged for backwards compatibility.
\NewDocumentCommand \ufcPrintArticleTranslatedSummary { m +m }
  {
    \ufc_article_require_profile:
    \str_if_eq:eeTF {#1} {\tl_use:N \g_ufc_document_language_tl}
      {
        \ClassError{abntexto-ufc}
          {Translated~article~summary~duplicates~the~main~language}
          {Select~a~different~language~for~this~summary.}
      }
      {
        \ufc_summary_mark_language:n {#1}
        \par\vspace{\baselineskip}
        \begingroup
          \ufc_summary_select_language:n {#1}
          \setlength{\parindent}{0pt}
          \justifying\noindent
          \textbf{\prop_item:Nn \g_ufc_summary_headings_prop {#1}:}\space
          #2\par
        \endgroup
      }
  }

% The first numbered section enters \textual and restores the shared
% academic-work spacing and indentation. Use the supported \singlesp route
% after the required front block and after every textual transition. The
% profile guard keeps non-article behavior unchanged.
\cs_new_protected:Npn \ufc_article_apply_body_typography:
  {
    \str_if_eq:VnT \g_ufc_document_type_tl {scientific-article}
      {
        \normalsize
        \singlesp
        \setlength{\parindent}{2cm}
        \setlength{\parskip}{0pt}
        \justifying
      }
  }

\AddToHook{cmd/textual/after}{\ufc_article_apply_body_typography:}

\NewDocumentCommand \ufcPrintArticleFrontMatter { +m }
  {
    \ufc_article_require_profile:
    \ufc_article_require_meta:n {title}
    \ufc_article_require_meta:n {author}
    \ufc_article_require_meta:n {article-author-note}
    \ufc_article_require_meta:n {submission-date}
    \ufc_article_require_meta:n {approval-date}
    \ufc_article_require_summary:n {#1}
    \ufc_article_primary_title:
    \ufc_article_author:
    \ufc_article_dates:
    \ufc_article_primary_summary:n {#1}
    \ufc_article_apply_body_typography:
  }

% Opt-in UFC article front block; the preceding legacy route is unchanged.
\bool_new:N \g_ufc_article_continuous_bool

% Explicit opt-in metadata list; the existing single-author fields remain valid.
\seq_new:N \g_ufc_article_authors_seq
\tl_new:N \g_ufc_article_identification_tl
\NewDocumentCommand \ufcArticleAddAuthor { m +m }
  {
    \ufc_article_require_profile:
    \tl_if_blank:nTF {#1}
      { \ClassError{abntexto-ufc}{Empty~article~author}{Provide~the~author~name.} }
      {
        \tl_if_blank:nTF {#2}
          { \ClassError{abntexto-ufc}{Empty~article~author~metadata}{Provide~the~author~affiliation~and~contact.} }
          { \seq_gput_right:Nn \g_ufc_article_authors_seq { {#1}{#2} } }
      }
  }
\NewDocumentCommand \ufcArticleIdentification { m }
  {
    \ufc_article_require_profile:
    \tl_gset:Nn \g_ufc_article_identification_tl {#1}
  }
\int_new:N \l_ufc_article_author_int
\cs_new_protected:Npn \ufc_article_author_row:nn #1#2
  {
    \int_incr:N \l_ufc_article_author_int
    \group_begin:
      \raggedleft
      \renewcommand{\thefootnote}{\prg_replicate:nn {\l_ufc_article_author_int}{*}}
      #1\footnote{#2}\addtocounter{footnote}{-1}\par
    \group_end:
  }
\cs_new_protected:Npn \ufc_article_ufc_author:
  {
    \int_zero:N \l_ufc_article_author_int
    \seq_if_empty:NTF \g_ufc_article_authors_seq
      { \ufc_article_author_row:nn {\ufc_meta_use:n {author}}{\ufc_meta_use:n {article-author-note}} }
      { \seq_map_inline:Nn \g_ufc_article_authors_seq { \ufc_article_author_row:nn ##1 } }
  }

\cs_new_protected:cpn { ps@ufcarticlefirst }
  {
    \cs_set:cpn { @oddhead } { \hfil\abntsmall\thepage }
    \cs_set_eq:cc { @evenhead } { @oddhead }
    \cs_set_eq:cN { @oddfoot } \prg_do_nothing:
    \cs_set_eq:cN { @evenfoot } \prg_do_nothing:
  }

\cs_new_protected:Npn \ufc_article_block_summary:nn #1#2
  {
    \par\vspace{\baselineskip}
    \group_begin:
      \ufc_summary_select_language:n {#1}
      \singlesp
      \setlength{\parindent}{0pt}
      {\centering\bfseries\MakeUppercase{\prop_item:Nn \g_ufc_summary_headings_prop {#1}}\par}
      \vspace{\baselineskip}
      \justifying\noindent #2\par
    \group_end:
  }

% Arguments: primary summary, foreign title, foreign language, foreign summary.
% Blank foreign title and summary are independent omissions.
\NewDocumentCommand \ufcPrintArticleUFCFrontMatter { +m m m +m }
  {
    \ufc_article_require_profile:
    \clist_map_inline:nn {title,submission-date,approval-date}
      { \ufc_article_require_meta:n {##1} }
    \seq_if_empty:NT \g_ufc_article_authors_seq
      {
        \ufc_article_require_meta:n {author}
        \ufc_article_require_meta:n {article-author-note}
      }
    \ufc_article_require_summary:n {#1}
    \tl_if_blank:nF {#4}
      {
        \str_if_eq:eeT {#3} {\tl_use:N \g_ufc_document_language_tl}
          {
            \ClassError{abntexto-ufc}
              {Translated~article~summary~duplicates~the~main~language}
              {Select~a~different~language~for~this~summary.}
          }
      }
    % Select the textual layout before emitting any content. The first
    % section then need not run the upstream geometry-changing transition.
    \bool_gset_true:N \g_ufc_article_continuous_bool
    % UFC article guide: object identifications and captions use the
    % reduced size, unlike the academic-work body-size title convention.
    \cs_set_eq:NN \ufcArticleLegendFont \abntsmall
    \textual
    \cs_set_eq:NN \trytextual \scan_stop:
    \cs_set:Npn \hooksection { \ufcSectionHook }
    \thispagestyle{ufcarticlefirst}
    \ufc_article_primary_title:
    \tl_if_blank:nF {#2}
      { \par\vspace{\baselineskip}{\centering\singlesp\bfseries\MakeUppercase{#2}\par} }
    \ufc_article_ufc_author:
    \exp_args:NV \ufc_article_block_summary:nn \g_ufc_document_language_tl {#1}
    \tl_if_blank:nF {#4}
      {
        \ufc_summary_mark_language:n {#3}
        \ufc_article_block_summary:nn {#3}{#4}
      }
    \par\vspace{\baselineskip}
    {\singlesp
      \noindent\ufc_doc_text:n {submitted-on}:~\ufc_meta_use:n {submission-date}.\par
      \noindent\ufc_doc_text:n {article-approved-on}:~\ufc_meta_use:n {approval-date}.\par}
    \tl_if_empty:NF \g_ufc_article_identification_tl
      { \par\noindent\tl_use:N \g_ufc_article_identification_tl\par }
    \ufc_article_apply_body_typography:
    % A long front block and author insertions can leave insufficient
    % space for the heading and initial paragraph. Keep a minimum room
    % before entering the body, without forcing a page for short articles.
    \par
    \dim_compare:nNnT {\pagegoal-\pagetotal} < {8\baselineskip} {\newpage}
  }


% Article post-textual elements remain in the continuous text flow.
\NewDocumentCommand \ufcArticlePosttextualHeading { m }
  {
    \ufc_article_require_profile:
    \par\addvspace{\baselineskip}
    % Reserve heading room using a break opportunity, not an immediate
    % newpage from stale page-builder totals. The positive and negative
    % skip cancel on the same page; TeX may break before the reservation.
    \penalty -100
    \vskip 6\baselineskip
    \penalty 9999
    \vskip -6\baselineskip
    \nobreak
    \phantomsection
    \addcontentsline{toc}{section}{\ufcTocPosttextualTitle{#1}}
    {\centering\bfseries\noindent\MakeUppercase{#1}\par}
    \nobreak\vspace{\baselineskip}\nobreak
  }

\NewDocumentCommand \ufcPrintArticleForeignElements { +m +m }
  {
    \ufc_article_require_profile:
    \ufc_article_foreign_title:n {#1}
    \ufc_article_foreign_summary:n {#2}
  }

\ExplSyntaxOff


% ============================================================================
% Research project profile
% ============================================================================

% NBR 15287:2025 + compatible UFC institutional requirements.
% Full normative mapping: docs/NORMATIVE-BASE.md.

\ExplSyntaxOn

\cs_new_protected:Npn \ufc_project_entity_line:
  {
    % Honor the explicit display name even when the authored legal field is empty.
    \MakeUppercase{\ufc_submission_entity_display:}\par
  }

\cs_new_protected:Npn \ufc_project_title_extras:
  {
    \ufc_meta_if_blank:nF {title-variant}
      { \MakeUppercase{\ufc_meta_use:n {title-variant}}\par }
    \ufc_meta_if_blank:nF {volume}
      { \ufc_doc_text:n {volume}~\ufc_meta_use:n {volume}\par }
  }

\cs_new_protected:Npn \ufc_project_cover:
  {
    \clearpage
    \thispagestyle{empty}
    \begingroup
      \centering\bfseries
      \ufc_print_coat_of_arms:
      \ufc_project_entity_line:
      \ufc_optional_upper_line:n {center}
      \ufc_optional_upper_line:n {department}
      \ufc_optional_upper_line:n {project-program}
      \vspace{2cm}
      \ufc_print_visible_author:
      \vfill
      \ufc_title_text:\par
      \ufc_project_title_extras:
      \vfill
      \MakeUppercase{\ufc_meta_use:n {location}}\par
      \ufc_meta_use:n {year}\par
    \endgroup
    \clearpage
    \setcounter{page}{1}
  }

\cs_new_protected:Npn \ufc_project_title_page:
  {
    \clearpage
    \thispagestyle{empty}
    \begingroup
      \centering
      \ufc_print_visible_author:
      \vspace{4cm}
      \bfseries\ufc_title_text:\par
      \ufc_project_title_extras:
      \normalfont
      \vspace{4cm}
      \noindent\hspace*{8cm}%
      \begin{minipage}{\dimexpr\textwidth-8cm\relax}
        \singlesp
        \ufc_nature_text:
        \ufc_print_advisors:
      \end{minipage}\par
      \vfill
      \MakeUppercase{\ufc_meta_use:n {location}}\par
      \ufc_meta_use:n {year}\par
    \endgroup
    \clearpage
  }

\RenewDocumentCommand \ufcPrintCover { }
  {
    \str_if_eq:VnF \g_ufc_cover_mode_tl {false}
      {
        \ufcIfProjectTF
          { \ufc_project_cover: }
          { \ufc_cover: }
      }
  }

\RenewDocumentCommand \ufcPrintTitlePage { O{} }
  {
    \ufcIfProjectTF
      { \ufc_project_title_page: }
      { \ufc_title_page: }
  }

\ExplSyntaxOff


% ============================================================================
% Figures, tables, code and algorithms
% ============================================================================

% Keep upper object identification/title within the real object width at body size.
\makeatletter
\providecommand{\ufcObjectLegendHook}{}
\providecommand{\ufcArticleLegendFont}{}
\def\printlegendbox{\hfil\vtop{%
  \leavevmode\targetlegend
  \ufcArticleLegendFont
  % The centered box has the object's width, not its title's natural width.
  % In multiplace, the outer title precedes the group measurement.
  \hsize=\savedplacewidth
  \ifdim\hsize=0pt \hsize=\linewidth \fi
  \ifdim\hsize>\linewidth \hsize=\linewidth \fi
  \normalsize\singlesp
  \ufcArticleLegendFont
  \ufcObjectLegendHook
  \hangfrom{\legendlabel}\savedlegend\strut
}}
\makeatother

\ExplSyntaxOn

% Native abntexto legend areas used by the UFC profile.
\cs_if_exist:cF { IDgrafico }
  { \definelegendplace{grafico}{\ufc_doc_text:n {caption-chart}}{logr} }
\cs_if_exist:cF { IDcode }
  { \definelegendplace{code}{\ufc_doc_text:n {caption-code}}{loc} }
\cs_if_exist:cF { IDalgorithm }
  { \definelegendplace{algorithm}{\ufc_doc_text:n {caption-algorithm}}{loa} }

% tabularray-abnt defines quadro itself when loaded with abntexto.
\cs_new_protected:Npn \ufc_objects_setup_quadro:
  {
    \cs_if_exist:cF { IDquadro }
      { \definelegendplace{quadro}{\ufc_doc_text:n {caption-text-table}}{loq} }
  }
\AtEndPreamble{\ufc_objects_setup_quadro:}

% The unified illustration list follows the same two-argument contract as every
% abntexto l@<extension> renderer: entry payload followed by page.
% Standard LaTeX captions may contribute \numberline entries instead of
% abntexto label-box entries. Initialize LaTeX's number-line width locally so
% both payload forms are rendered within the UFC illustration-label column.
\cs_new_protected:Npn \ufc_objects_set_illustration_renderer:
  {
    \cs_gset_protected:cpn { l@loii } ##1##2
      {
        \group_begin:
          \exp_args:Nc \dim_set:Nn { @tempdima } { \loilabelwidth }
          \extline{0pt}\loilabelwidth\loiifont{##1}{##2}
        \group_end:
      }
  }
\ufc_objects_set_illustration_renderer:

% UFC lists use uppercase headings, but their entries preserve the title casing.
\cs_new_protected:Npn \ufc_objects_setup_list_fonts:
  {
    \cs_gset:Npn \loiifont { \normalfont }

    \cs_if_exist:NT \lofextfont  { \cs_gset:Npn \lofextfont  { \normalfont } }
    \cs_if_exist:NT \logrextfont { \cs_gset:Npn \logrextfont { \normalfont } }
    \cs_if_exist:NT \loqextfont  { \cs_gset:Npn \loqextfont  { \normalfont } }
    \cs_if_exist:NT \lotextfont  { \cs_gset:Npn \lotextfont  { \normalfont } }
    \cs_if_exist:NT \locextfont  { \cs_gset:Npn \locextfont  { \normalfont } }
    \cs_if_exist:NT \loaextfont  { \cs_gset:Npn \loaextfont  { \normalfont } }

    \cs_if_exist:NT \lofifont  { \cs_gset:Npn \lofifont  { \normalfont } }
    \cs_if_exist:NT \logrifont { \cs_gset:Npn \logrifont { \normalfont } }
    \cs_if_exist:NT \loqifont  { \cs_gset:Npn \loqifont  { \normalfont } }
    \cs_if_exist:NT \lotifont  { \cs_gset:Npn \lotifont  { \normalfont } }
    \cs_if_exist:NT \locifont  { \cs_gset:Npn \locifont  { \normalfont } }
    \cs_if_exist:NT \loaifont  { \cs_gset:Npn \loaifont  { \normalfont } }

    \ufc_objects_set_illustration_renderer:
  }
\AddToHook{begindocument/end}{\ufc_objects_setup_list_fonts:}

% Late package initialization can still replace custom list-entry handlers after
% begin-document hooks. Reassert the renderer at the last possible point: just
% before LaTeX reads the populated .loi file.
\cs_new_protected:Npn \ufc_objects_start_illustration_toc:
  {
    \ufc_objects_set_illustration_renderer:
    \ufcstarttoc{loi}
  }

\cs_new_protected:Npn \ufc_objects_print_illustration_list:
  {
    % Preserve the late illustration-list renderer while using the same
    % translated title as the initial frontmatter public definition.
    \exp_args:Ne \ufc_pretextual_list:nn
      { \ufc_label:n {illustrations} }
      {\ufc_objects_start_illustration_toc:}
  }

\RenewDocumentCommand \ufcPrintListOfIllustrations { }
  { \ufc_objects_print_illustration_list: }

% Native longtable's \caption writes \contentsline{table}{\numberline{...}} to
% .lot, while abntexto \legend{table} and tabularray-abnt use the native
% \lotlabelbox inside \contentsline{lot}. Render the former using the same
% localized identification but do not rewrite the original .lot or .aux.
% Scope the compatibility handler to this public list invocation only.
\cs_new_protected:Npn \ufc_objects_start_table_toc:
  {
    \group_begin:
      \cs_set_protected:cpn { l@table } ##1##2
        {
          \group_begin:
            \cs_set:Npn \numberline ####1
              {
                \hbox to \lotlabelwidth
                  {
                    \ufc_doc_text:n {caption-table}\nobreakspace{}####1\nobreakspace{}---\hss
                  }
              }
            \extline{0pt}{\lotlabelwidth}{\normalfont}{##1}{##2}
          \group_end:
        }
      \ufcstarttoc{lot}
    \group_end:
  }

\RenewDocumentCommand \ufcPrintListOfTables { }
  {
    \exp_args:Ne \ufc_pretextual_list:nn
      { \ufc_label:n {tables} }
      { \ufc_objects_start_table_toc: }
  }

\NewDocumentCommand \ufcSource { m }
  { \src{#1} }

\NewDocumentCommand \ufcNote { m }
  { \abntextonote{#1} }

\NewDocumentEnvironment { ufcobject } { O{\placepos} }
  { \begin{place}[#1] }
  { \end{place} }

\NewDocumentCommand \ufcPrintListOfCharts { }
  { \ufc_pretextual_list:nn {\ufc_doc_text:n {list-charts}} {\ufcstarttoc{logr}} }

\NewDocumentCommand \ufcPrintListOfCodeListings { }
  { \ufc_pretextual_list:nn {\ufc_doc_text:n {list-code}} {\ufcstarttoc{loc}} }

\NewDocumentCommand \ufcPrintListOfAlgorithms { }
  { \ufc_pretextual_list:nn {\ufc_doc_text:n {list-algorithms}} {\ufcstarttoc{loa}} }

\cs_new_protected:Npn \ufc_listing_apply_number_margins:
  {
    \cs_if_eq:ccF { lst@PlaceNumber } { @empty }
      { \lstset{xleftmargin=3em,xrightmargin=3em} }
  }

\cs_new_protected:Npn \ufc_objects_setup_listings:
  {
    \lstnewenvironment{ufclisting}[1][\placepos]
      {
        \let\medskipamount\smallskipamount
        \ufc_listing_apply_number_margins:
        \place[##1]\vbox\bgroup
      }
      {
        \egroup\endplace
      }

    % The inherited place environment captures its body inside an \hbox.
    % External listings need vertical mode there; direct imports must retain
    % their original page-breaking and layout behavior.
    \NewDocumentCommand \ufcInputListing { O{} m }
      {
        \mode_if_horizontal:TF
          {
            \mode_if_inner:TF
              { \vbox{ \hsize=\linewidth \lstinputlisting[##1]{##2} } }
              { \lstinputlisting[##1]{##2} }
          }
          { \lstinputlisting[##1]{##2} }
      }
  }

\cs_new_protected:Npn \ufc_objects_setup_minted:
  {
    \NewDocumentCommand \ufcInputMinted { O{\placepos} O{} m m }
      {
        \place[##1]\vbox\bgroup
          \inputminted[##2]{##3}{##4}
        \egroup\endplace
      }
  }

\cs_new_protected:Npn \ufc_algorithm_begin:n #1
  {
    \int_compare:nNnTF {#1} = {0}
      { \begin{algorithmic} }
      {
        \int_compare:nNnTF {#1} > {0}
          {
            \hbox to \linewidth\bgroup
              \hfil
              \vbox\bgroup
                \hsize=\dimexpr\linewidth-6em\relax
                \linewidth=\hsize
                \begin{algorithmic}[#1]
          }
          {
            \ClassError{abntexto-ufc}
              {Invalid~algorithm~line~numbering~frequency~'#1'}
              {Use~zero~for~no~line~numbers~or~a~positive~integer.}
          }
      }
  }

\cs_new_protected:Npn \ufc_algorithm_end:n #1
  {
    \int_compare:nNnTF {#1} = {0}
      { \end{algorithmic} }
      {
        \int_compare:nNnT {#1} > {0}
          {
            \end{algorithmic}
              \egroup
              \hfil
            \egroup
          }
      }
  }

\cs_new_protected:Npn \ufc_objects_setup_algorithms:
  {
    \NewDocumentEnvironment { ufcalgorithm } { O{\placepos} O{1} }
      {
        \place[##1]\vbox\bgroup
        \normalsize
        \ufc_algorithm_begin:n {##2}
      }
      {
        \ufc_algorithm_end:n {##2}
        \egroup\endplace
      }
  }

\cs_new_protected:Npn \ufc_objects_setup_optional:
  {
    \str_case:Vn \g_ufc_code_module_tl
      {
        { listings } { \ufc_objects_setup_listings: }
        { minted }   { \ufc_objects_setup_minted: }
      }

    \str_if_eq:VnT \g_ufc_algorithm_module_tl { algpseudocodex }
      { \ufc_objects_setup_algorithms: }
  }

\AtBeginDocument{\ufc_objects_setup_optional:}

\ExplSyntaxOff


% ============================================================================
% ABNTexto compatibility
% ============================================================================

% ABNTexto 1.1 writes legend entries with \addcontentsline, while older
% development builds route them through \addtoext. Normalize both paths here.

\makeatletter

\AddToHook{begindocument/end}{%
  \ifcsname ufc@baseaddtoext\endcsname
    \let\addtoext\ufc@baseaddtoext
  \fi

  % Unified illustration entries already contain their native typed label box.
  \def\l@loii{\extline{0pt}{0pt}{\maintocfont}}%

  \let\ufc@baseaddcontentsline\addcontentsline
  \def\addcontentsline#1#2#3{%
    \ufc@baseaddcontentsline{#1}{#2}{#3}%
    \edef\ufc@ext{#1}%
    \def\ufc@lof{lof}%
    \def\ufc@logr{logr}%
    \def\ufc@loq{loq}%
    \ifx\ufc@ext\ufc@lof
      \ufc@baseaddcontentsline{loi}{loii}{#3}%
    \fi
    \ifx\ufc@ext\ufc@logr
      \ufc@baseaddcontentsline{loi}{loii}{#3}%
    \fi
    \ifx\ufc@ext\ufc@loq
      \ufc@baseaddcontentsline{loi}{loii}{#3}%
    \fi
  }%
}

\makeatother

% LaTeX 2026 loads the new block implementation whenever \DocumentMetadata is
% present. Avoid enumitem-only description keys so PDF/A documents use the same
% public UFC list API without depending on the incomplete enumitem emulation.
% Keep labels on the same baseline as their definitions and left-align the
% first column at the text-area margin. The definition column keeps the public
% 3 cm offset (label column plus 0.3 cm separation).
\RenewDocumentEnvironment{ufcdefinitionlist}{O{3cm}}
  {%
    \begin{list}{}{%
      \setlength{\leftmargin}{#1}%
      \setlength{\labelwidth}{\dimexpr#1-.3cm\relax}%
      \setlength{\labelsep}{.3cm}%
      \setlength{\rightmargin}{0pt}%
      \setlength{\itemsep}{0pt}%
      \setlength{\parsep}{0pt}%
      \setlength{\topsep}{0pt}%
      \setlength{\partopsep}{0pt}%
      \setlength{\listparindent}{0pt}%
      \renewcommand*\makelabel[1]{%
        \makebox[\labelwidth][l]{\normalfont ##1}%
      }%
    }%
  }
  {\end{list}}


% ============================================================================
% Citations and references
% ============================================================================

\RequirePackage[
  backend=biber,
  style=abnt,
  sorting=nyt,
  sortcites=true,
  maxcitenames=3,
  mincitenames=1,
  maxbibnames=99,
  accite=false,
  extradate=true
]{biblatex}

\ExplSyntaxOn

\seq_new:N \l_ufc_bib_title_words_seq
\tl_new:N \l_ufc_bib_first_word_tl
\tl_new:N \l_ufc_bib_second_word_tl
\clist_const:Nn \c_ufc_bib_leading_words_clist
  { a, o, as, os, um, uma, uns, umas, e, de, da, do, das, dos, em, no, na, nos, nas, por, com, sem, sob, se, que }

\cs_new_protected:Npn \ufc_bib_clean_word:N #1
  { \regex_replace_once:nnN { [\.,;:] \Z } { } #1 }

\cs_new_protected:Npn \ufc_bib_title_cite:n #1
  {
    \seq_set_split:Nnn \l_ufc_bib_title_words_seq { ~ } {#1}
    \tl_set:Nx \l_ufc_bib_first_word_tl
      { \seq_item:Nn \l_ufc_bib_title_words_seq {1} }
    \ufc_bib_clean_word:N \l_ufc_bib_first_word_tl
    \tl_use:N \l_ufc_bib_first_word_tl

    \int_compare:nNnT { \seq_count:N \l_ufc_bib_title_words_seq } > {1}
      {
        \tl_set:Nx \l_tmpa_tl
          { \tl_lower_case:n { \tl_use:N \l_ufc_bib_first_word_tl } }
        \exp_args:NNV \clist_if_in:NnT
          \c_ufc_bib_leading_words_clist \l_tmpa_tl
          {
            \tl_set:Nx \l_ufc_bib_second_word_tl
              { \seq_item:Nn \l_ufc_bib_title_words_seq {2} }
            \ufc_bib_clean_word:N \l_ufc_bib_second_word_tl
            \c_space_tl \tl_use:N \l_ufc_bib_second_word_tl
          }
        \addspace[\textellipsis]\isdot
      }
  }

% NBR 10520:2023 uses normal capitalization in citations.
\DeclareFieldFormat{uppercasecite}{#1}
\DeclareFieldFormat{firstword}{\normalfont\ufc_bib_title_cite:n {#1}}

% Restrict given-name disambiguation to equal surname and publication year.
\prop_new:N \g_ufc_bib_key_hashes_prop
\prop_new:N \g_ufc_bib_id_initial_prop
\prop_new:N \g_ufc_bib_id_level_prop
\clist_new:N \l_ufc_bib_hashes_clist
\tl_new:N \l_ufc_bib_key_tl
\tl_new:N \l_ufc_bib_id_tl
\tl_new:N \l_ufc_bib_hash_tl
\tl_new:N \l_ufc_bib_initial_tl
\tl_new:N \l_ufc_bib_level_tl

\cs_new_protected:Npn \ufc_bib_make_key:nn #1#2
  {
    \tl_set:Nx \l_ufc_bib_key_tl
      { \therefsection | \tl_lower_case:n {#1} | #2 }
  }

\cs_new_protected:Npn \ufc_bib_make_id:n #1
  { \tl_set:Nx \l_ufc_bib_id_tl { \l_ufc_bib_key_tl | #1 } }

\cs_new_protected:Npn \ufc_bib_register_author:nnnn #1#2#3#4
  {
    \ufc_bib_make_key:nn {#1} {#3}
    \tl_set:Nx \l_ufc_bib_hash_tl {#4}
    \tl_set:Nx \l_ufc_bib_initial_tl {#2}
    \ufc_bib_make_id:n { \l_ufc_bib_hash_tl }

    \prop_get:NVNTF
      \g_ufc_bib_key_hashes_prop \l_ufc_bib_key_tl \l_tmpa_tl
      {
        \clist_set:NV \l_ufc_bib_hashes_clist \l_tmpa_tl
        \clist_if_in:NVF \l_ufc_bib_hashes_clist \l_ufc_bib_hash_tl
          {
            \tl_set:Nn \l_ufc_bib_level_tl {1}
            \clist_map_inline:Nn \l_ufc_bib_hashes_clist
              {
                \tl_set:Nx \l_tmpd_tl { \l_ufc_bib_key_tl | ##1 }
                \prop_get:NVN \g_ufc_bib_id_level_prop \l_tmpd_tl \l_tmpb_tl
                \int_compare:nNnT { \l_tmpb_tl } < {1}
                  { \prop_gput:NVn \g_ufc_bib_id_level_prop \l_tmpd_tl {1} }
                \prop_get:NVN \g_ufc_bib_id_initial_prop \l_tmpd_tl \l_tmpc_tl
                \tl_if_eq:NNT \l_tmpc_tl \l_ufc_bib_initial_tl
                  {
                    \prop_gput:NVn \g_ufc_bib_id_level_prop \l_tmpd_tl {2}
                    \tl_set:Nn \l_ufc_bib_level_tl {2}
                  }
              }
            \prop_gput:NVV
              \g_ufc_bib_id_level_prop \l_ufc_bib_id_tl \l_ufc_bib_level_tl
            \prop_gput:NVV
              \g_ufc_bib_id_initial_prop \l_ufc_bib_id_tl \l_ufc_bib_initial_tl
            \clist_put_right:NV \l_ufc_bib_hashes_clist \l_ufc_bib_hash_tl
            \prop_gput:NVx
              \g_ufc_bib_key_hashes_prop \l_ufc_bib_key_tl
              { \clist_use:Nn \l_ufc_bib_hashes_clist {,} }
          }
      }
      {
        \prop_gput:NVV
          \g_ufc_bib_key_hashes_prop \l_ufc_bib_key_tl \l_ufc_bib_hash_tl
        \prop_gput:NVV
          \g_ufc_bib_id_initial_prop \l_ufc_bib_id_tl \l_ufc_bib_initial_tl
        \prop_gput:NVn \g_ufc_bib_id_level_prop \l_ufc_bib_id_tl {0}
      }
  }

\DeclareNameFormat{ufccollectauthor}
  {
    \int_compare:nNnT { \value{listtotal} } = {1}
      {
        \ufc_bib_register_author:nnnn
          { \namepartfamily }
          { \namepartgiveni }
          { \thefield{year} }
          { \thefield{fullhash} }
      }
  }

\ExplSyntaxOff
\AtDataInput{%
  \begingroup
    \setbox0=\hbox{\printnames[ufccollectauthor]{author}}%
  \endgroup
}
\ExplSyntaxOn

\cs_new_protected:Npn \ufc_bib_current_level:
  {
    \ufc_bib_make_key:nn { \namepartfamily } { \thefield{year} }
    \ufc_bib_make_id:n { \thefield{fullhash} }
    \prop_get:NVNF \g_ufc_bib_id_level_prop \l_ufc_bib_id_tl \l_tmpa_tl
      { \tl_set:Nn \l_tmpa_tl {-1} }
  }

\cs_new_protected:Npn \ufc_bib_default_label_name:
  {
    \int_case:nnF { \value{uniquename} }
      {
        {0}
          { \usebibmacro{name:family}
              {\namepartfamily}{\namepartgiven}{\namepartprefix}{\namepartsuffix} }
        {1}
          { \usebibmacro{name:family-given}
              {\namepartfamily}{\namepartgiveni}{\namepartprefix}{\namepartsuffixi} }
        {2}
          { \usebibmacro{name:family-given}
              {\namepartfamily}{\namepartgiven}{\namepartprefix}{\namepartsuffix} }
      }
      { \usebibmacro{name:family}
          {\namepartfamily}{\namepartgiven}{\namepartprefix}{\namepartsuffix} }
  }

\cs_new_protected:Npn \ufc_bib_default_text_label_name:
  {
    \int_case:nnF { \value{uniquename} }
      {
        {0}
          { \usebibmacro{name:family}
              {\namepartfamily}{\namepartgiven}{\namepartprefix}{\namepartsuffix} }
        {1}
          { \usebibmacro{name:given-family}
              {\namepartfamily}{\namepartgiveni}{\namepartprefix}{\namepartsuffix} }
        {2}
          { \usebibmacro{name:given-family}
              {\namepartfamily}{\namepartgiven}{\namepartprefix}{\namepartsuffix} }
      }
      { \usebibmacro{name:family}
          {\namepartfamily}{\namepartgiven}{\namepartprefix}{\namepartsuffix} }
  }

\DeclareNameFormat{labelname}
  {
    \int_compare:nNnTF { \value{listtotal} } = {1}
      {
        \ufc_bib_current_level:
        \int_case:nnF { \l_tmpa_tl }
          {
            {-1} { \ufc_bib_default_label_name: }
            {0}
              { \usebibmacro{name:family}
                  {\namepartfamily}{\namepartgiven}{\namepartprefix}{\namepartsuffix} }
            {1}
              { \usebibmacro{name:family-given}
                  {\namepartfamily}{\namepartgiveni}{\namepartprefix}{\namepartsuffixi} }
            {2}
              { \usebibmacro{name:family-given}
                  {\namepartfamily}{\namepartgiven}{\namepartprefix}{\namepartsuffix} }
          }
          { \ufc_bib_default_label_name: }
      }
      { \ufc_bib_default_label_name: }
    \usebibmacro{name:andothers}
  }

\DeclareNameFormat{textlabelname}
  {
    \int_compare:nNnTF { \value{listtotal} } = {1}
      {
        \ufc_bib_current_level:
        \int_case:nnF { \l_tmpa_tl }
          {
            {-1} { \ufc_bib_default_text_label_name: }
            {0}
              { \usebibmacro{name:family}
                  {\namepartfamily}{\namepartgiven}{\namepartprefix}{\namepartsuffix} }
            {1}
              { \usebibmacro{name:given-family}
                  {\namepartfamily}{\namepartgiveni}{\namepartprefix}{\namepartsuffix} }
            {2}
              { \usebibmacro{name:given-family}
                  {\namepartfamily}{\namepartgiven}{\namepartprefix}{\namepartsuffix} }
          }
          { \ufc_bib_default_text_label_name: }
      }
      { \ufc_bib_default_text_label_name: }
    \usebibmacro{name:andothers}
  }

\ExplSyntaxOff

\makeatletter

% Keep complete years in same-author citations.
\AtEveryCitekey{\global\let\cbx@lastyear\@undefined}

% Backport the current biblatex-abnt apud formatting.
\renewcommand*{\addapud}{%
  \renewcommand*{\compcitedelim}{%
    \ifnumequal{\value{multicitecount}}{\value{multicitetotal}}%
      {\space\mkbibitalic{\bibstring{apud}}}%
      {\addsemicolon}%
    \space}%
  \renewcommand*{\multicitedelim}{%
    \ifnumequal{\value{multicitecount}}{\value{multicitetotal}}%
      {\space\mkbibitalic{\bibstring{apud}}}%
      {\addsemicolon}%
    \space}%
  \renewcommand*{\textcitedelim}{%
    \ifnumequal{\value{multicitecount}}{\value{multicitetotal}}%
      {\addspace\mkbibitalic{\bibstring{apud}}}%
      {\addsemicolon}%
    \space}%
}

\xpatchcmd{\@apud}
  {\isdot\addspace\bibstring{apud}\addspace}
  {\isdot\addspace\mkbibitalic{\bibstring{apud}}\addspace}
  {}{}

\RenewDocumentCommand{\textapud}{o o m o o m}{%
  \citelastname{#3}\addspace%
  \mkbibparens{%
    \IfNoValueTF{#2}{%
      \IfNoValueTF{#1}{%
        \citeyearorsh*{#3}%
      }{%
        \citeyearorsh*[#1]{#3}%
      }%
    }{%
      \citeyearorsh*[#1][#2]{#3}%
    }\addspace%
    \IfNoValueTF{#5}{%
      \IfNoValueTF{#4}{%
        \plaincite[\mkbibitalic{\blx@imc@bibxstring{apud}}][]{#6}%
      }{%
        \plaincite[\mkbibitalic{\blx@imc@bibxstring{apud}}][#4]{#6}%
      }%
    }{%
      \cite[\mkbibitalic{\blx@imc@bibxstring{apud}} #4][#5]{#6}%
    }%
  }%
}

\makeatother

\ExplSyntaxOn

\NewDocumentCommand \ufcAddBibliographyResource { m }
  { \addbibresource{#1} }

% Resolve localized labels before hyperref's PDF-string expansion.
\cs_new_protected:Npn \ufc_add_posttextual_toc:n #1
  { \addcontentsline{toc}{section}{\ufcTocPosttextualTitle{#1}} }

\cs_new_protected:Npn \ufc_print_references:
  {
    \bool_if:NTF \g_ufc_article_continuous_bool
      { \par\addvspace{\baselineskip}\nobreak }
      { \ufc_primary_section_break: }
    \cs_if_exist:NT \phantomsection { \phantomsection }
    \exp_args:Ne \ufc_add_posttextual_toc:n {\ufc_doc_text:n {references}}
    \begingroup
      \parindent=0pt
      \begin{center}
        \bfseries\MakeUppercase{\ufc_doc_text:n {references}}\par
      \end{center}
      \vspace{\baselineskip}
      \singlesp
      \raggedright
      \setlength{\bibitemsep}{\baselineskip}
      \printbibliography[heading=none]
    \endgroup
  }

\NewDocumentCommand \ufcPrintReferences { }
  { \ufc_print_references: }

\ExplSyntaxOff


% ============================================================================
% NBR 6023:2025 compatibility
% ============================================================================

% Temporary compatibility layer for rules not yet covered by the released
% biblatex-abnt. Normative baseline: docs/NORMATIVE-BASE.md.

% NBR 6023:2025: unknown publication data are omitted for documents with URL.
\renewbibmacro*{publisher}{%
  \iflistundef{publisher}
    {\ifboolexpr{
       test {\iftoggle{nosn}}
       or
       not test {\iffieldundef{url}}
     }
       {}
       {\printtext[brackets]{\mkbibemph{\bibstring{sinenomine}}}}}
    {\printlist{publisher}}%
}

\renewbibmacro*{location}{%
  \iflistundef{location}
    {\ifboolexpr{
       test {\iftoggle{nosl}}
       or
       not test {\iffieldundef{url}}
     }
       {}
       {\printtext[brackets]{\mkbibemph{\bibstring{sineloco}}}}}
    {\printlist{location}}%
}

% NBR 6023:2025: event city is optional.
\renewbibmacro*{venue}{\printfield{venue}}

\renewbibmacro*{publisher+location+date}{%
  \ifboolexpr{
    test {\iflistundef{publisher}}
    and
    test {\iflistundef{location}}
    and
    not test {\iftoggle{nosl}}
    and
    not test {\iftoggle{nosn}}
    and
    test {\iffieldundef{url}}
  }{%
    \printtext[brackets]{\mkbibemph{\bibstring{sineloco}}%
    \setunit{\addcolon\addnbspace}%
    \mkbibemph{\bibstring{sinenomine}}}%
  }{%
    \ifboolexpr{
      test {\ifnameundef{author}}
      and
      test {\ifnameundef{editor}}
      and
      test {\iflistundef{publisher}}
      and
      not test {\iflistundef{organization}}
    }{%
      \usebibmacro{location}%
    }{%
      \usebibmacro{location}%
      \setunit*{\addcolon\addspace}%
      \usebibmacro{publisher}%
    }%
  }%
  \setunit*{\addcomma\addspace}%
  \usebibmacro{date}%
  \newunit%
}

\renewbibmacro*{publisher+location+issue+date}{%
  \ifboolexpr{
    test {\iflistundef{publisher}}
    and
    test {\iflistundef{location}}
    and
    not test {\iftoggle{nosl}}
    and
    not test {\iftoggle{nosn}}
    and
    test {\iffieldundef{url}}
  }{%
    \printtext[brackets]{\mkbibemph{\bibstring{sineloco}}%
    \setunit{\addcolon\addnbspace}%
    \mkbibemph{\bibstring{sinenomine}}}%
  }{%
    \ifboolexpr{
      test {\ifnameundef{author}}
      and
      test {\ifnameundef{editor}}
      and
      test {\iflistundef{publisher}}
      and
      not test {\iflistundef{organization}}
    }{%
      \usebibmacro{location}%
    }{%
      \usebibmacro{location}%
      \setunit*{\addcolon\addspace}%
      \usebibmacro{publisher}%
    }%
  }%
  \setunit*{\addcomma\addspace}%
  \printfield[number]{issue}%
  \setunit*{\addcomma\addspace}%
  \usebibmacro{date}%
  \newunit%
}

% NBR 6023:2025: jurisprudence may include the judgment date.
\newbibmacro*{ufc:judgmentdate}{%
  \iffieldundef{eventyear}
    {}
    {\printtext{\csname ufc_judgment_date_label:\endcsname\addspace}%
     \printeventdate}%
}

\DeclareBibliographyDriver{jurisdiction}{%
  \usebibmacro{bibindex}%
  \usebibmacro{begentry}%
  \usebibmacro{author/organization}%
  \setunit{\labelnamepunct}%
  \usebibmacro{title}%
  \setunit{\addcomma\addspace}%
  \usebibmacro{ufc:judgmentdate}%
  \newunit
  \newblock
  \printlist{language}%
  \newunit
  \newblock
  \usebibmacro{byauthor}%
  \newunit
  \newblock
  \usebibmacro{byeditor+others}\newunit
  \usebibmacro{bytranslator+others}%
  \newunit
  \newblock
  \printfield{version}%
  \newunit
  \newblock
  \iffieldundef{relatedtype}{}{\bibstring{\strfield{relatedtype}}}%
  \setunit*{\addcolon\addspace}%
  \newblock
  \usebibmacro{journal+section}%
  \setunit*{\addcomma\addspace}%
  \printlist{publisher}%
  \setunit*{\addcomma\addspace}%
  \printlist{location}%
  \setunit*{\addcomma\addspace}%
  \usebibmacro{volume+number+eid}%
  \setunit{\addcomma\addspace}%
  \printfield{pages}%
  \setunit*{\addcomma\addspace}%
  \printfield{pagetotal}%
  \setunit{\addcomma\addspace}%
  \usebibmacro{issue+date}%
  \newunit
  \newblock
  \printfield{note}%
  \printunit{\addperiod\addspace}%
  \newblock
  \iftoggle{bbx:isbn}{\printfield{issn}}{}%
  \newunit
  \newblock
  \usebibmacro{doi+eprint+url}%
  \newunit
  \newblock
  \usebibmacro{addendum+pubstate}%
  \setunit{\bibpagerefpunct}%
  \newblock
  \usebibmacro{pageref}%
  \setunit*{\addperiod\addspace}%
  \newunit
  \newblock
  \iftoggle{bbx:related}
    {\usebibmacro{related:init}\usebibmacro{related}}
    {}%
  \usebibmacro{finentry}%
}


% ============================================================================
% Post-textual elements
% ============================================================================

% Normative mapping: docs/NORMATIVE-BASE.md.
% References are implemented in bibliography.def. This module owns the optional
% glossary and index presentation; appendices and annexes use abntexto public APIs.

\ExplSyntaxOn

\cs_new_protected:Npn \ufc_posttextual_heading:nn #1#2
  {
    \ufc_primary_section_break:
    \cs_if_exist:NT \phantomsection { \phantomsection }
    \addcontentsline{toc}{section}{#1}
    \begin{center}
      \bfseries\MakeUppercase{#2}\par
    \end{center}
    \vspace{\baselineskip}
  }

\cs_new_protected:Npn \ufc_posttextual_heading:n #1
  { \ufc_posttextual_heading:nn { \ufcTocPosttextualTitle{#1} } {#1} }

\cs_new_protected:Npn \ufc_aligned_posttextual_heading:n #1
  {
    \ufc_posttextual_heading:nn
      { \ufcTocPosttextualTitle{#1} }
      {#1}
  }

% Compatibility for the measured tabularray 2026A (2026-12-26) release:
% trial cell measurement globally sets \glsifmeasuring and leaves it set.
% Restore the incoming predicate before final cell output via public hooks.
% Do not apply this narrowly qualified workaround to untested releases.
\cs_new_eq:NN \l_ufc_tblr_glsifmeasuring_saved_cs \prg_do_nothing:
\AddToHook{begindocument/end}
  {
    \IfPackageAtLeastTF{tabularray}{2026-12-26}
      {
        \IfPackageAtLeastTF{tabularray}{2026-12-27}
          { }
          {
            \cs_if_exist:NT \glsifmeasuring
              {
                \cs_if_exist:NT \AddToTblrHook
                  {
                    \AddToTblrHook{trial/before}[abntexto-ufc/glossaries]
                      {
                        \cs_set_eq:NN \l_ufc_tblr_glsifmeasuring_saved_cs
                          \glsifmeasuring
                      }
                    \AddToTblrHook{trial/after}[abntexto-ufc/glossaries]
                      {
                        \cs_gset_eq:NN \glsifmeasuring
                          \l_ufc_tblr_glsifmeasuring_saved_cs
                      }
                  }
              }
          }
      }
      { }
  }

\cs_new_protected:Npn \ufc_setup_glossary_module:
  {
    \newglossarystyle{ufc}
      {
        \setglossarystyle{list}
        \renewcommand*{\glossentry}[2]
          {
            \item[\glstarget{####1}{\glossentryname{####1}:}]
            \glossentrydesc{####1}.%
          }
        \renewcommand*{\subglossentry}[3]
          {
            \item[\glstarget{####2}{\glossentryname{####2}:}]
            \glossentrydesc{####2}.%
          }
      }
    \setglossarystyle{ufc}
    \glstocfalse
  }

\NewDocumentCommand \ufcPrintGlossary { }
  {
    \cs_if_exist:NTF \printglossary
      {
        \exp_args:Ne \ufc_aligned_posttextual_heading:n {\ufc_doc_text:n {glossary}}
        \begingroup
          \setglossarysection{none}
          \glstocfalse
          \onehalfsp
          \printglossary[style=ufc,title={}]
        \endgroup
      }
      {
        \ClassWarningNoLine{abntexto-ufc}
          {Glossary~requested~without~glossary=glossaries}
      }
  }

\cs_new_protected:Npn \ufc_index_heading:n #1
  { \ufc_posttextual_heading:n {#1} }

\cs_new_protected:Npn \ufc_setup_index_module:
  { \indexsetup{level=\ufc_index_heading:n} }

\NewDocumentCommand \ufcPrintIndex { }
  {
    \cs_if_exist:NTF \printindex
      {
        \begingroup
          % NBR 6034:2026, 6.10 and 6.13, for the Portuguese index only.
          \str_if_eq:VnT \g_ufc_document_language_tl {pt}
            {
              \cs_set:Npn \seename {ver}
              \cs_set:Npn \alsoname {ver~também}
            }
          \onehalfsp
          \printindex
        \endgroup
      }
      {
        \ClassWarningNoLine{abntexto-ufc}
          {Index~requested~without~index=imakeidx}
      }
  }

\ExplSyntaxOff


% PDF information and outline navigation
% ============================================================================

% Load hyperref only after all class modules, so its document-level section
% destinations work without overriding the institution's printed typography.
% A PDF/A declaration alone does not populate Title/Author metadata or outlines.
\RequirePackage[unicode,hidelinks]{hyperref}

\ExplSyntaxOn

\seq_new:N \l_ufc_pdf_article_author_names_seq
\cs_new_protected:Npn \ufc_pdf_article_author_name:nn #1#2
  { \seq_put_right:Nn \l_ufc_pdf_article_author_names_seq {#1} }
\cs_new_protected:Npn \ufc_pdf_apply_public_author:
  {
    \str_if_eq:VnTF \g_ufc_document_type_tl {scientific-article}
      {
        \seq_if_empty:NTF \g_ufc_article_authors_seq
          { \hypersetup{pdfauthor={\ufc_meta_use:n {author}}} }
          {
            \seq_clear:N \l_ufc_pdf_article_author_names_seq
            \seq_map_inline:Nn \g_ufc_article_authors_seq
              { \ufc_pdf_article_author_name:nn ##1 }
            \hypersetup
              { pdfauthor={\seq_use:Nn \l_ufc_pdf_article_author_names_seq {,~}} }
          }
      }
      { \hypersetup{pdfauthor={\ufc_meta_use:n {author}}} }
  }

\cs_new_protected:Npn \ufc_pdf_apply_document_properties:
  {
    % Source-authored fields are finalized by \ufcsetup in the preamble.
    % Keep presentation metadata independent of institution name translation.
    \hypersetup
      {
        pdftitle={\ufc_meta_use:n {title}},
        pdfsubject={\tl_use:N \g_ufc_document_type_tl}
      }
    \str_if_eq:VnTF \g_ufc_document_type_tl {anonymized-research-project}
      {
        % Never expand or copy the original authored name into PDF Info/XMP.
        \hypersetup{pdfauthor={}}
      }
      {
        \ufc_pdf_apply_public_author:
      }
  }

\AddToHook{begindocument/end}
  {
    \ufc_pdf_apply_document_properties:
    \bool_gset_true:N \g_ufc_pdf_document_started_bool
  }

\AddToHook{shipout/after}
  { \bool_gset_true:N \g_ufc_pdf_first_page_shipped_bool }

\ExplSyntaxOff

\endinput
