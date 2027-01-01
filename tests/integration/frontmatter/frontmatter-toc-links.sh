#!/bin/sh
set -eu

fixture=tests/documents/frontmatter-toc-links.tex
job=frontmatter-toc-links
cleanup() {
  rm -f "$job.aux" "$job.log" "$job.out" "$job.pdf" "$job.toc" "$job.bcf" "$job.run.xml"
}
trap cleanup EXIT INT TERM
for engine in pdflatex lualatex; do
  for mode in none section page all; do
    cleanup
    for pass in 1 2 3; do
      "$engine" -jobname="$job" -interaction=nonstopmode -halt-on-error -file-line-error \
        "\\def\\UfcTestLinkMode{$mode}\\input{$fixture}" > "/tmp/abntexto-ufc-$job.log" 2>&1 || {
        cat "/tmp/abntexto-ufc-$job.log"
        exit 1
      }
    done
    python3 tests/checks/frontmatter/thesis-toc-links.py "$job.pdf" "$mode"
  done
done
