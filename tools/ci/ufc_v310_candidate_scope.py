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
# The owner requested this separate editorial correction. Its local geometry
# evidence is not the prior R08 attestation; fresh CI and human review are mandatory.
UFC_EDITORIAL_CLASS_BLOB = "5a76400f07f1a8d8c2b05028ed17dea32d0375d8"
UFC_EDITORIAL_CLASS_SHA256 = "11615a9a9ec2a9a8f81fa26b0090dfb0fa496ace3820cefd4c8ed1e2a3a7b159"
UFC_EDITORIAL_EVIDENCE_SCOPE = "UFC629_EDITORIAL_LOCAL_GEOMETRY_FRESH_CI_REQUIRED"
# Metadata correction requires its own fresh evidence; preserve prior identities.
UFC_AUTHOR_METADATA_CLASS_BLOB = "68a2d0d97c10b48a2ba0f808751a225abb6247c2"
UFC_AUTHOR_METADATA_CLASS_SHA256 = "1d897fb603ba3fbd98a0df70fe20b8da95611df227ce82f072e18be22cad2b94"
UFC_AUTHOR_METADATA_EVIDENCE_SCOPE = "UFC629_AUTHOR_METADATA_FRESH_CI_REQUIRED"
UFC_DEVELOPMENT_IDENTITIES = {
    UFC_AUTHOR_METADATA_CLASS_BLOB: (UFC_AUTHOR_METADATA_CLASS_SHA256,
                                    UFC_AUTHOR_METADATA_EVIDENCE_SCOPE),
    UFC_R08_CLASS_BLOB: (UFC_R08_CLASS_SHA256, UFC_R08_EVIDENCE_SCOPE),
    UFC_EDITORIAL_CLASS_BLOB: (UFC_EDITORIAL_CLASS_SHA256, UFC_EDITORIAL_EVIDENCE_SCOPE),
}


def check_ufc_candidate_identity(committed: str, working: str, sha256: str) -> str:
    identity = UFC_DEVELOPMENT_IDENTITIES.get(committed)
    if identity is None or working != committed or sha256 != identity[0]:
        raise ValueError("Unapproved or modified UFC-629 runtime identity")
    return identity[1]


def verify_ufc_candidate_runtime(root: Path) -> str:
    def git(*args: str) -> str:
        return subprocess.check_output(["git", *args], cwd=root, text=True).strip()
    return check_ufc_candidate_identity(
        git("rev-parse", "HEAD:abntexto-ufc.cls"),
        git("hash-object", "abntexto-ufc.cls"),
        hashlib.sha256((root / "abntexto-ufc.cls").read_bytes()).hexdigest(),
    )


def self_test() -> None:
    rejected = 0
    for blob, (sha256, scope) in UFC_DEVELOPMENT_IDENTITIES.items():
        good = (blob, blob, sha256)
        if check_ufc_candidate_identity(*good) != scope:
            raise ValueError("Incorrect evidence scope")
        for position in range(3):
            bad = list(good)
            bad[position] = "0" * len(bad[position])
            try:
                check_ufc_candidate_identity(*bad)
            except ValueError:
                rejected += 1
                continue
            raise ValueError("UFC-629 identity mutation accepted")
    try:
        check_ufc_candidate_identity(UFC_EDITORIAL_CLASS_BLOB, UFC_EDITORIAL_CLASS_BLOB,
                                     UFC_R08_CLASS_SHA256)
    except ValueError:
        rejected += 1
    else:
        raise ValueError("Historic identity transferred to editorial runtime")
    print(f"UFC629-CANDIDATE-IDENTITY status=PASS positive={len(UFC_DEVELOPMENT_IDENTITIES)} rejected={rejected}", flush=True)
