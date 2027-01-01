#!/bin/sh
set -eu

sh tests/integration/citations/capes-guidance.sh
sh tests/integration/frontmatter/frontmatter-evidence.sh
sh tests/integration/frontmatter/frontmatter-alignment-evidence.sh
sh tests/integration/frontmatter/frontmatter-enforcement-negative.sh
sh tests/integration/frontmatter/frontmatter-acknowledgments-evidence.sh
sh tests/integration/frontmatter/frontmatter-summary-evidence.sh
python3 tests/integration/frontmatter/document-locale-catalog.py
python3 tests/integration/frontmatter/institution-display-locale.py
sh tests/integration/frontmatter/frontmatter-summary-languages.sh
sh tests/integration/frontmatter/summary-legacy-context.sh
sh tests/integration/frontmatter/inherited-object-labels.sh
sh tests/integration/frontmatter/frontmatter-cover-evidence.sh
sh tests/integration/frontmatter/frontmatter-title-page-evidence.sh
sh tests/integration/frontmatter/frontmatter-approval-evidence.sh
sh tests/integration/frontmatter/frontmatter-errata-evidence.sh
sh tests/integration/frontmatter/frontmatter-lists-evidence.sh
sh tests/integration/frontmatter/frontmatter-toc-evidence.sh
sh tests/integration/frontmatter/frontmatter-toc-links.sh
sh tests/integration/frontmatter/frontmatter-labels-i18n.sh
sh tests/integration/frontmatter/profile-locale-matrix.sh
sh tests/integration/frontmatter/primary-document-locale-matrix.sh
sh tests/integration/frontmatter/frontmatter-pagination-evidence.sh

fixtures="tests/documents/frontmatter-academic-work.tex tests/documents/frontmatter-anonymized-project.tex"
flags="-interaction=nonstopmode -halt-on-error -file-line-error"

for engine in pdflatex lualatex; do
  for fixture in $fixtures; do
    echo "Validating $fixture with $engine..."
    for pass in 1 2; do
      "$engine" $flags "$fixture" > /tmp/abntexto-ufc-frontmatter.log 2>&1 || {
        cat /tmp/abntexto-ufc-frontmatter.log
        exit 1
      }
    done
    if [ "$fixture" = "tests/documents/frontmatter-academic-work.tex" ]; then
      python3 tests/checks/frontmatter/thesis-cover-destination.py frontmatter-academic-work.pdf
    fi
    if [ "$fixture" = "tests/documents/frontmatter-academic-work.tex" ] && command -v pdftotext >/dev/null 2>&1; then
      python3 tests/checks/frontmatter/frontmatter_definition_alignment.py frontmatter-academic-work.pdf
      pdftotext -layout frontmatter-academic-work.pdf /tmp/abntexto-ufc-thesis-objects.txt
      for caption in 'Figura 1 — Figura de teste' 'Tabela 1 — Tabela de teste'; do
        if [ "$(grep -Fc "$caption" /tmp/abntexto-ufc-thesis-objects.txt)" -ne 2 ]; then
          echo "Thesis fixture: the caption must appear in the body and its list: $caption"
          exit 1
        fi
      done
      if [ "$(grep -Fc 'Fonte: Elaboração própria.' /tmp/abntexto-ufc-thesis-objects.txt)" -ne 2 ]; then
        echo 'Thesis fixture: the figure and table must each include a source.'
        exit 1
      fi
    fi
  done
done

if grep -Eiq 'dedicat[oó]ria|agradecimentos|resumo|abstract|lista de' frontmatter-academic-work.toc; then
  echo 'Front matter validation failed: front-matter element leaked into the table of contents.'
  cat frontmatter-academic-work.toc
  exit 1
fi

grep -Eiq 'Introdu' frontmatter-academic-work.toc || {
  echo 'Front matter validation failed: textual section is missing from the table of contents.'
  exit 1
}

if command -v pdftotext >/dev/null 2>&1; then
  pdftotext frontmatter-academic-work.pdf /tmp/abntexto-ufc-frontmatter.txt
  for heading in 'AGRADECIMENTOS' 'RESUMO' 'ABSTRACT' 'LISTA DE FIGURAS' 'LISTA DE TABELAS' 'LISTA DE ABREVIATURAS E SIGLAS' 'LISTA DE SÍMBOLOS' 'SUMÁRIO'; do
    grep -Fq "$heading" /tmp/abntexto-ufc-frontmatter.txt || {
      echo "Front matter validation failed: front-matter heading is missing or incorrect: $heading"
      exit 1
    }
  done

  if grep -Eiq '^Dedicat[oó]ria$' /tmp/abntexto-ufc-frontmatter.txt; then
    echo 'Front matter validation failed: dedication received a heading.'
    exit 1
  fi

  pdftotext -bbox-layout frontmatter-academic-work.pdf /tmp/abntexto-ufc-frontmatter-bbox.html
  python3 - <<'PY'
import re
import xml.etree.ElementTree as ET

root = ET.parse('/tmp/abntexto-ufc-frontmatter-bbox.html').getroot()
local = lambda tag: tag.rsplit('}', 1)[-1]


def check_below_midpoint(label, marker):
    marker = marker.upper()
    for page in (node for node in root.iter() if local(node.tag) == 'page'):
        midpoint = float(page.attrib['height']) / 2
        for line in (node for node in page.iter() if local(node.tag) == 'line'):
            words = [node for node in line if local(node.tag) == 'word']
            if not words:
                continue
            text = re.sub(
                r'\s+',
                ' ',
                ' '.join(''.join(word.itertext()) for word in words),
            ).upper()
            if marker not in text:
                continue
            first_y = min(float(word.attrib['yMin']) for word in words)
            if first_y <= midpoint:
                raise SystemExit(
                    f'Front matter validation failed: {label} starts before the page midpoint: '
                    f'y={first_y:.2f}, midpoint={midpoint:.2f}'
                )
            return
    raise SystemExit(f'Front matter validation failed: page of {label} not found.')


check_below_midpoint('dedicatória', 'FAMÍLIA')
check_below_midpoint('epígrafe', 'CITAÇÃO DE EXEMPLO')
PY

  pdftotext frontmatter-anonymized-project.pdf /tmp/abntexto-ufc-anonimo.txt
  if grep -Fq 'AUTOR SIGILOSO TESTE' /tmp/abntexto-ufc-anonimo.txt; then
    echo 'Front matter validation failed: author leaked into the anonymized research project.'
    exit 1
  fi
  if grep -Fq 'ORIENTADOR SIGILOSO TESTE' /tmp/abntexto-ufc-anonimo.txt; then
    echo 'Front matter validation failed: advisor leaked into the anonymized research project.'
    exit 1
  fi
  grep -Fq 'PROJETO-ANONIMO-001' /tmp/abntexto-ufc-anonimo.txt || {
    echo 'Front matter validation failed: anonymized identifier is missing.'
    exit 1
  }
fi

echo 'Front matter gate completed.'
