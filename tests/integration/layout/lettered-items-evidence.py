#!/usr/bin/env python3
"""Verify long Portuguese thesis lists in the rendered PDF (NBR 6024, 4.2)."""
from pathlib import Path
import subprocess
import tempfile
import xml.etree.ElementTree as ET

ROOT = Path(__file__).resolve().parents[3]
WRAPPED = {28: "IBBX", 49: "IWWX", 75: "ITRX"}
def source(last: int, widest: str) -> str:
    content = [
        r"\DocumentMetadata{lang=pt-BR}",
        r"\documentclass{abntexto-ufc}",
        r"\ufcsetup{type=doctoral-thesis,cover=false}",
        r"\begin{document}",
        r"\textual",
        r"\section{Listas}",
        "Lista de controle:",
        r"\begin{ufclettereditems}" + widest,
    ]
    for number in range(1, last + 1):
        marker = f"ITEM{number:03d}"
        extras = ((" " + rf"\mbox{{{WRAPPED[number]}}}") * 25) if number in WRAPPED else ""
        content.append(r"\item " + marker + extras + (":" if number == last else ";"))
    content.extend([
        r"\begin{ufcdashedsubitems}",
        r"\item SUBMARKER.",
        r"\end{ufcdashedsubitems}",
        r"\end{ufclettereditems}",
        r"\end{document}",
    ])
    return "\n".join(content) + "\n"


def measure(pdf: Path, last: int) -> dict:
    xml = subprocess.check_output(["pdftotext", "-bbox-layout", str(pdf), "-"])
    words = [
        [(w.text or "", float(w.attrib["xMin"])) for w in line.findall("{*}word")]
        for line in ET.fromstring(xml).findall(".//{*}line")
    ]
    seen = {}
    for n in range(1, last + 1):
        marker = f"ITEM{n:03d}"
        matches = [line for line in words if any(w[0].rstrip(";:") == marker for w in line)]
        assert len(matches) == 1, (marker, matches)
        # A label may be a separate PDF text line; recover the ordered label
        # stream below, and measure the start of the content independently.
        seen[n] = next(x for t, x in matches[0] if t.rstrip(";:") == marker)
    left_margin = 85.039
    expected_label_x = left_margin + 2 * 72 / 2.54
    labels = [(t, x) for line in words for t, x in line if t.endswith(")") and t[:-1].islower() and t[:-1].isalpha()]
    expected = [chr(97 + (n-1) % 26) * (1 + (n-1) // 26) + ")" for n in range(1, last + 1)]
    assert [t for t, _ in labels] == expected, labels
    assert max(abs(x - expected_label_x) for _, x in labels) < 0.6, labels
    assert max(seen.values()) - min(seen.values()) < 0.2, seen
    wrap_cases = {n: marker for n, marker in WRAPPED.items() if n <= last}
    for n, marker in wrap_cases.items():
        continuation = [line[0][1] for line in words if line and line[0][0] == marker]
        assert continuation and all(abs(x - seen[n]) < 0.2 for x in continuation), (n, seen[n], continuation)
    assert any(t == "—" for line in words for t, _ in line)
    assert any(t == "SUBMARKER." and x > seen[last] for line in words for t, x in line)
    return {"labels": len(labels), "text_x_pt": round(seen[28], 3), "wrap_cases": len(wrap_cases)}


def main() -> None:
    with tempfile.TemporaryDirectory() as directory:
        tmp = Path(directory)
        for name, last, widest in (("default", 52, ""), ("extended", 75, "[mmm)]")):
            src = tmp / f"thesis-lettered-items-{name}.tex"
            src.write_text(source(last, widest), encoding="utf-8")
            for engine in ("pdflatex", "lualatex"):
                result = subprocess.run(
                    [engine, "-interaction=nonstopmode", "-halt-on-error",
                     f"-output-directory={tmp}", str(src)],
                    cwd=ROOT, stdout=subprocess.PIPE, stderr=subprocess.STDOUT, text=True,
                )
                assert result.returncode == 0, result.stdout
                assert "Overfull \\hbox" not in result.stdout, result.stdout
                print(f"LETTERED-ITEMS-EVIDENCE status=PASS engine={engine} "
                      f"scenario={name} {measure(src.with_suffix('.pdf'), last)}")


if __name__ == "__main__":
    main()
