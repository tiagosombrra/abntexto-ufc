#!/usr/bin/env python3
"""Check clickable TOC entries and named destinations in the PDF-management fixture."""
import argparse
from collections import Counter
import json
import subprocess

DESTINATIONS = (
    "section.1",
    "subsection.1.1",
    "subsubsection.1.1.1",
    "paragraph.1.1.1.1",
    "subparagraph.1.1.1.1.1",
)
LINKS_PER_ENTRY = {"none": 0, "section": 1, "page": 1, "all": 2}


def check(pdf, mode):
    data = json.loads(subprocess.check_output(
        ["qpdf", "--json=2", "--json-key=pages", "--json-key=qpdf", pdf]
    ))
    objects = data["qpdf"][1]

    def resolve(value):
        if isinstance(value, str) and f"obj:{value}" in objects:
            return objects[f"obj:{value}"]["value"]
        return value

    def entries(tree):
        tree = resolve(tree)
        names = tree.get("/Names", [])
        yield from zip(names[::2], names[1::2])
        for kid in tree.get("/Kids", []):
            yield from entries(kid)

    pages = data["pages"]
    if len(pages) != 2:
        raise ValueError(f"expected two physical pages, got {len(pages)}")
    catalog = resolve(objects["trailer"]["value"]["/Root"])
    names = resolve(catalog["/Names"])
    wanted = {f"u:{name}" for name in DESTINATIONS}
    targets = {key: resolve(value) for key, value in entries(names["/Dests"]) if key in wanted}
    if set(targets) != wanted:
        raise ValueError(f"missing named destinations: {wanted - set(targets)}")
    for name, dest in targets.items():
        if isinstance(dest, dict):
            dest = resolve(dest["/D"])
        if dest[0] != pages[1]["object"]:
            raise ValueError(f"{name} does not resolve to textual page two")

    annotations = resolve(resolve(pages[0]["object"]).get("/Annots", []))
    found = Counter()
    for ref in annotations:
        annotation = resolve(ref)
        if annotation.get("/Subtype") != "/Link":
            continue
        action = resolve(annotation.get("/A", {}))
        if action.get("/S") != "/GoTo":
            raise ValueError("unexpected non-internal TOC link")
        found[action["/D"]] += 1
    expected = Counter({key: LINKS_PER_ENTRY[mode] for key in wanted if LINKS_PER_ENTRY[mode]})
    if found != expected:
        raise ValueError(f"expected {dict(expected)}; found {dict(found)}")
    print(f"Thesis TOC links: PASS ({mode}, {sum(found.values())} links)")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("pdf")
    parser.add_argument("mode", choices=LINKS_PER_ENTRY)
    args = parser.parse_args()
    try:
        check(args.pdf, args.mode)
    except (OSError, subprocess.CalledProcessError, KeyError, ValueError, IndexError) as exc:
        raise SystemExit(f"Thesis TOC links: FAIL ({exc})") from exc
