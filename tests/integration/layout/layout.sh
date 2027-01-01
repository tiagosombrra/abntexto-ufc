#!/bin/sh
set -eu

fixtures="tests/documents/layout-single-sided.tex tests/documents/layout-double-sided.tex"
flags="-interaction=nonstopmode -halt-on-error -file-line-error"
tmp_log="/tmp/abntexto-ufc-layout.log"

cleanup() {
  rm -f \
    layout-single-sided.aux layout-single-sided.log layout-single-sided.out layout-single-sided.pdf layout-single-sided.toc \
    layout-double-sided.aux layout-double-sided.log layout-double-sided.out layout-double-sided.pdf layout-double-sided.toc
}
trap cleanup EXIT INT TERM

check_layout_metrics() {
python3 - "$1" <<'PY'
import re
import sys
from pathlib import Path

text = Path(sys.argv[1]).read_text(encoding='utf-8', errors='replace')


def dim(name):
    match = re.search(rf'{re.escape(name)}=([0-9.]+)pt', text)
    if not match:
        raise SystemExit(f'Layout validation: missing metric: {name}')
    return float(match.group(1))


def scalar(name):
    match = re.search(rf'{re.escape(name)}=([0-9.]+)', text)
    if not match:
        raise SystemExit(f'Layout validation: missing metric: {name}')
    return float(match.group(1))


def close(name, actual, expected, tolerance=0.06):
    if abs(actual - expected) > tolerance:
        raise SystemExit(
            f'Layout validation: {name}: expected {expected:.4f}, observed {actual:.4f}'
        )


pt_per_cm = 72.27 / 2.54
pt_per_bp = 72.27 / 72.0
close('first-line indent', dim('UFC-PARINDENT'), 2.0 * pt_per_cm)
widths = []
for sample in ('ONE', 'TWO'):
    prefix = f'UFC-FOOTNOTE-{sample}'
    mark_width = dim(prefix + '-MARKWIDTH')
    if mark_width <= 0:
        raise SystemExit(f'Layout validation: {sample} mark width must be positive.')
    close(f'{sample} footnote hanging indent', dim(prefix + '-HANG'), mark_width)
    close(f'{sample} footnote font size', scalar(prefix + '-FONTSIZE'), 10.0 * pt_per_bp)
    close(f'{sample} footnote single spacing', dim(prefix + '-BASELINE'), 11.5 * pt_per_bp)
    match = re.search(rf'{prefix}-HANGAFTER=(-?[0-9]+)', text)
    if not match or int(match.group(1)) != 1:
        raise SystemExit(f'Layout validation: {sample} footnote hangafter must be 1.')
    widths.append(mark_width)
if widths[1] <= widths[0]:
    raise SystemExit('Layout validation: two-digit mark must be wider than one-digit mark.')
print(f'LAYOUT-FOOTNOTE-EVIDENCE status=PASS mark_widths_pt={widths} hanging=content-relative')
PY
}

for engine in pdflatex lualatex; do
  for fixture in $fixtures; do
    base=$(basename "$fixture" .tex)
    echo "Validating $fixture with $engine..."
    for pass in 1 2; do
      "$engine" $flags "$fixture" > "$tmp_log" 2>&1 || {
        cat "$tmp_log"
        exit 1
      }
    done

    warnings=$(grep -E 'LaTeX Warning:|Package [^ ]+ Warning:|Class [^ ]+ Warning:|Overfull \\hbox|Overfull \\vbox' "$base.log" | \
      grep -vF -e 'Class abntexto-ufc Warning: Times New Roman not found; using TeX Gyre Termes' || true)
    if [ -n "$warnings" ]; then
      printf '%s\n' "$warnings"
      echo "Layout validation failed: $base/$engine contains an unrecognized warning or overflow."
      exit 1
    fi
    if [ "$base" = layout-single-sided ]; then
      check_layout_metrics "$base.log"
    fi
  done
done


sh tests/integration/layout/section-hierarchy-evidence.sh
python3 tests/integration/layout/lettered-items-evidence.py
sh tests/integration/layout/section-indicator-evidence.sh
sh tests/integration/layout/section-primary-after-spacing-evidence.sh
sh tests/integration/layout/subsection-spacing-evidence.sh
sh tests/integration/layout/section-multiline-hanging-evidence.sh
sh tests/integration/layout/section-unnumbered-centered-evidence.sh
sh tests/integration/layout/body-paragraph-evidence.sh
sh tests/integration/layout/footnote-text-evidence.sh
sh tests/integration/layout/footnote-separator-evidence.sh
sh tests/integration/layout/typography-evidence.sh

echo 'Layout gate completed.'
