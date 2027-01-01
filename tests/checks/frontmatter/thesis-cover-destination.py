#!/usr/bin/env python3
"""Require the first counted page's PDF destination to skip the external cover."""

import json
import subprocess
import sys


def check(pdf):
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
        yield from zip(tree.get("/Names", [])[::2], tree.get("/Names", [])[1::2])
        for kid in tree.get("/Kids", []):
            yield from entries(kid)

    catalog = resolve(objects["trailer"]["value"]["/Root"])
    names = resolve(catalog["/Names"])
    first_counted = [
        resolve(value) for name, value in entries(names["/Dests"])
        if name == "u:page.1"
    ]
    if len(first_counted) != 1:
        raise ValueError(f"expected one page.1 destination, found {len(first_counted)}")
    dest = first_counted[0]
    if isinstance(dest, dict):
        dest = resolve(dest["/D"])
    page_by_object = {page["object"]: index for index, page in enumerate(data["pages"], 1)}
    actual = page_by_object.get(dest[0])
    if actual != 2:
        raise ValueError(f"page.1 points to physical page {actual}; expected title page 2")
    print("Thesis cover destination: PASS (page.1 -> physical page 2)")


if __name__ == "__main__":
    if len(sys.argv) != 2:
        raise SystemExit("Usage: thesis-cover-destination.py PDF")
    try:
        check(sys.argv[1])
    except (OSError, subprocess.CalledProcessError, ValueError, KeyError, IndexError) as exc:
        raise SystemExit(f"Thesis cover destination: FAIL ({exc})") from exc
