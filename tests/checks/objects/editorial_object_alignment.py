#!/usr/bin/env python3
"""Validate actual shipout positions for the editorial alignment fixture.

Positions are TeX scaled points written at shipout, not inferred from macro
names or source widths. The fixture is A4, single-sided, 3 cm/2 cm margins.
"""
from __future__ import annotations

import argparse
import json
from pathlib import Path
import re

SP_PER_PT = 65536
PT_PER_MM = 72.27 / 25.4
OBJECT_TOLERANCE_PT = 0.1
# Allow sub-point glyph protrusion from microtype on note markers.
MARK_TOLERANCE_PT = 1.0

REQUIRED = {
    "margin", "title", "source", "object", "footmark",
    "footfirst", "footsecond", "equation", "unnum", "tag",
}


def measure(log: str, mode: str) -> dict:
    positions = {}
    for key, x, y in re.findall(r"(?m)^R04POS:(\w+):(-?\d+):(-?\d+)$", log):
        if key in positions:
            raise ValueError(f"Duplicate shipout marker: {key}")
        positions[key] = (int(x) / SP_PER_PT, int(y) / SP_PER_PT)
    if not REQUIRED <= positions.keys():
        raise ValueError(f"Missing markers: {sorted(REQUIRED - positions.keys())}")

    def dx(a: str, b: str) -> float:
        return positions[a][0] - positions[b][0]

    deltas = {
        "title_object": dx("title", "object"),
        "source_object": dx("source", "object"),
        "mark_margin": dx("footmark", "margin"),
        "hanging": dx("footsecond", "footfirst"),
        "equation_margin": dx("equation", "margin"),
        "unnum_margin": dx("unnum", "margin"),
    }
    right = 190 * PT_PER_MM
    checks = {
        "title_left": abs(deltas["title_object"]) <= OBJECT_TOLERANCE_PT,
        "source_left": abs(deltas["source_object"]) <= OBJECT_TOLERANCE_PT,
        "note_mark_left": abs(deltas["mark_margin"]) <= MARK_TOLERANCE_PT,
        "note_hanging": abs(deltas["hanging"]) <= MARK_TOLERANCE_PT,
        "note_continuation_below": positions["footsecond"][1] < positions["footfirst"][1],
        "object_between_title_and_source": positions["title"][1] > positions["object"][1] > positions["source"][1],
        "equation_number_right": right - 15 <= positions["tag"][0] <= right,
        "equation_mode": (
            0 <= deltas["equation_margin"] <= 36 and 0 <= deltas["unnum_margin"] <= 36
            if mode == "left" else
            deltas["equation_margin"] > 100 and deltas["unnum_margin"] > 100
        ),
    }
    return {"mode": mode, "deltas_pt": {k: round(v, 4) for k, v in deltas.items()},
            "checks": checks, "status": "PASS" if all(checks.values()) else "FAIL"}


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("log", type=Path)
    parser.add_argument("--mode", choices=("center", "left"), required=True)
    args = parser.parse_args()
    result = measure(args.log.read_text(encoding="utf-8", errors="replace"), args.mode)
    print(json.dumps(result, sort_keys=True))
    if result["status"] != "PASS":
        raise SystemExit("Editorial object alignment failed")


if __name__ == "__main__":
    main()
