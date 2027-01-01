#!/usr/bin/env python3
"""Explicit new-runtime identity for UFC-629 fresh development evidence only.

R10 local 28-PDF qualification and R26 strict regression support requalification
of these exact bytes. This is not historical acceptance or release approval.
"""
from pathlib import Path
import hashlib
import subprocess

UFC_R08_CLASS_BLOB = "e923cec7f2035610b12d97a61cf72af8b68b9c35"
UFC_R08_CLASS_SHA256 = "fe2ad9b7065a4c3fa4964b5f346b04920390d9e24a303f51af102a14f6850aac"
UFC_R08_EVIDENCE_SCOPE = "UFC629_R08_LOCAL_R10_R26_FRESH_CI_REQUIRED"


def check_ufc_r08_identity(committed: str, working: str, sha256: str) -> None:
    if (committed != UFC_R08_CLASS_BLOB or working != UFC_R08_CLASS_BLOB
            or sha256 != UFC_R08_CLASS_SHA256):
        raise ValueError("Unapproved or modified UFC-629 R08 runtime identity")


def verify_ufc_r08_runtime(root: Path) -> None:
    def git(*args: str) -> str:
        return subprocess.check_output(["git", *args], cwd=root, text=True).strip()
    check_ufc_r08_identity(
        git("rev-parse", "HEAD:abntexto-ufc.cls"),
        git("hash-object", "abntexto-ufc.cls"),
        hashlib.sha256((root / "abntexto-ufc.cls").read_bytes()).hexdigest(),
    )


def self_test() -> None:
    good = (UFC_R08_CLASS_BLOB, UFC_R08_CLASS_BLOB, UFC_R08_CLASS_SHA256)
    check_ufc_r08_identity(*good)
    for position in range(3):
        bad = list(good)
        bad[position] = "0" * len(bad[position])
        try:
            check_ufc_r08_identity(*bad)
        except ValueError:
            continue
        raise ValueError("UFC-629 identity mutation accepted")
    print("UFC629-R08-IDENTITY status=PASS positive=1 rejected=3", flush=True)
