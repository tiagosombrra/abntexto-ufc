"""Exact-source v3.1.0 freeze and explicit GitHub authorization contract."""
from __future__ import annotations

import copy
import hashlib
import json
import subprocess
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
CONTROL_PATHS = frozenset((
    'AGENTS.md',
    'docs/RELEASE-STATE.md',
    'docs/UFC-CONFORMANCE-PLAN.md',
    'docs/REPOSITORY-MAINTENANCE.md',
    'release/v3-release-candidate.json',
    'tools/release_freeze_contract.py',
    'tests/checks/repository/phase_governance.py',
    'tests/checks/repository/metadata_consistency.py',
    'tests/checks/repository/p012_cross_surface_contract.py',
    'tests/integration/distribution/distribution-bundles.sh',
))
# Canonical JSON digests independently bound to the certified source and receipt.
HISTORICAL_DIGEST = '639c5c4dc1e412c8e486e0ec7a4a1f8475538defe9608522b275843497503ea2'
UNRELEASED_DIGEST = 'c001896d3d683c5913ed8081dd0398c8b364dd54bd312f3ffdba028be622d707'
FROZEN_DIGEST = 'ad1b615f726fc8e21a9b4a475e98edd3f4e5f3107fb2c3e693b2526791cde727'
AUTHORIZED_DIGEST = '3deb94d3b299463a0fb1294252817302c2f16c3de15313dad7b756fb075b0767'
FROZEN_NOTES = 'Exact v3.1.0 source frozen by maintainer decision; publication remains unauthorized. Published v3.0.5 history is immutable.'
SOURCE_INDEX_DIGEST = 'cb9957ecbed01b2429394724f68dc2d7365ed255835c4c9ce476270c6b1a5fe3'
CLASS_SHA256 = '1d897fb603ba3fbd98a0df70fe20b8da95611df227ce82f072e18be22cad2b94'


def digest(value: object) -> str:
    encoded = json.dumps(value, sort_keys=True, separators=(",", ":"), ensure_ascii=True)
    return hashlib.sha256(encoded.encode()).hexdigest()


def validate_candidate(marker: dict) -> bool:
    """Return source-prepared status, raising ValueError on any invalid state."""
    if not isinstance(marker, dict):
        raise ValueError("release marker must be an object")
    candidate = marker.get("next_development_candidate")
    if not isinstance(candidate, dict):
        raise ValueError("missing independent candidate")
    if digest({k: v for k, v in marker.items() if k != "next_development_candidate"}) != HISTORICAL_DIGEST:
        raise ValueError("historical published release changed")
    if candidate.get("candidate_state") == "UNRELEASED":
        # Permit the exact prior prepared state, or its earlier source-open variant.
        previous = copy.deepcopy(candidate)
        step = previous.get("current_change")
        if step == "development-line-open":
            previous["current_change"] = "release-source-metadata-preparation"
        if digest(previous) != UNRELEASED_DIGEST:
            raise ValueError("invalid unreleased candidate")
        return step == "release-source-metadata-preparation"
    if candidate.get("candidate_state") != "FROZEN":
        raise ValueError("freeze state mismatch")
    if candidate.get("publication_authorized") is True:
        if digest(candidate) != AUTHORIZED_DIGEST:
            raise ValueError("GitHub authorization receipt mismatch")
        prior = copy.deepcopy(candidate)
        del prior["github_publication_authorization"]
        prior["publication_authorized"] = False
        prior["notes"] = FROZEN_NOTES
        if digest(prior) != FROZEN_DIGEST:
            raise ValueError("authorized candidate differs from exact certified freeze")
    elif digest(candidate) != FROZEN_DIGEST:
        raise ValueError("freeze identity, evidence, acceptance or publication lock mismatch")
    return True


def validate_frozen_source(marker: dict) -> None:
    """Bind all non-control tracked bytes to the certified source index."""
    if marker["next_development_candidate"]["candidate_state"] != "FROZEN":
        return
    if hashlib.sha256((ROOT / "abntexto-ufc.cls").read_bytes()).hexdigest() != CLASS_SHA256:
        raise ValueError("certified class changed")
    def git(*args: str) -> bytes:
        return subprocess.check_output(["git", "-c", f"safe.directory={ROOT.as_posix()}", *args], cwd=ROOT)
    rows = {}
    for entry in git("ls-files", "--stage", "-z").decode("utf-8").split("\0"):
        if not entry:
            continue
        meta, path = entry.split("\t", 1)
        mode, oid, stage = meta.split()
        if stage != "0":
            raise ValueError("unmerged source index")
        if path not in CONTROL_PATHS:
            rows[path] = [mode, oid]
    if digest(rows) != SOURCE_INDEX_DIGEST:
        raise ValueError("non-control source index differs from certified tree")
    changed = git("diff", "--name-only", "-z").decode("utf-8").split("\0")
    if any(path and path not in CONTROL_PATHS for path in changed):
        raise ValueError("non-control working source differs from index")


def selftest(marker: dict) -> int:
    frozen = copy.deepcopy(marker)
    validate_candidate(frozen)
    is_authorized = frozen["next_development_candidate"]["publication_authorized"]
    changes = [
        (("candidate_state",), "UNRELEASED"),
        (("publication_authorized",), not is_authorized),
        (("maintainer_visual_acceptance",), False),
        (("freeze_receipt",), {}),
        (("freeze_receipt", "source_sha"), "0" * 40),
        (("freeze_receipt", "tree_sha"), "0" * 40),
        (("freeze_receipt", "class_sha256"), "0" * 64),
        (("freeze_receipt", "maintainer_decision"), "PENDING"),
        (("freeze_receipt", "ci", "push_workflows"), 15),
        (("freeze_receipt", "distribution_artifact", "id"), 1),
        (("freeze_receipt", "distribution_artifact", "sha"), "0" * 64),
        (("freeze_receipt", "github_release_state"), "PUBLISHED"),
        (("freeze_receipt", "ctan_state"), "SUBMITTED"),
        (("freeze_receipt", "certified_assets", 0, "sha256"), "0" * 64),
    ]
    if is_authorized:
        changes.extend([
            (("github_publication_authorization",), {}),
            (("github_publication_authorization", "ctan_authorized"), True),
            (("github_publication_authorization", "source_sha"), "0" * 40),
            (("github_publication_authorization", "distribution_artifact_id"), 1),
            (("github_publication_authorization", "freeze_control_ci", "all_passed"), False),
            (("github_publication_authorization", "freeze_control_main_sha"), "0" * 40),
        ])
        prior_frozen = copy.deepcopy(frozen)
        previous = prior_frozen["next_development_candidate"]
        del previous["github_publication_authorization"]
        previous["publication_authorized"] = False
        previous["notes"] = FROZEN_NOTES
        validate_candidate(prior_frozen)
    else:
        prior_frozen = frozen
    bare_authorization = copy.deepcopy(prior_frozen)
    bare_authorization["next_development_candidate"]["publication_authorized"] = True
    mutants = [bare_authorization]
    for path, value in changes:
        mutant = copy.deepcopy(frozen)
        item = mutant["next_development_candidate"]
        for key in path[:-1]:
            item = item[key]
        item[path[-1]] = value
        mutants.append(mutant)
    mutant = copy.deepcopy(frozen)
    mutant["published_release"]["version"] = "3.1.0"
    mutants.append(mutant)
    prior = copy.deepcopy(frozen)
    prior["next_development_candidate"] = {'version': '3.1.0', 'tracking_issue': 489, 'parent_roadmap_issue': 488, 'entry_main_sha': '020ed29054445003273130fc96a9ab3261ff0803', 'current_change': 'release-source-metadata-preparation', 'candidate_state': 'UNRELEASED', 'publication_authorized': False, 'maintainer_visual_acceptance': False, 'notes': 'Separate v3.1.0 development line; frozen GitHub+CTAN v3.0.5 source/tag/assets and acceptance receipts remain authoritative. Package-source metadata is prepared separately from release decisions. This candidate is not approved for public release.'}
    if not validate_candidate(prior):
        raise ValueError("prior prepared state not accepted")
    bare_flip = copy.deepcopy(prior)
    bare_flip["next_development_candidate"]["candidate_state"] = "FROZEN"
    mutants.append(bare_flip)
    for mutant in mutants:
        try:
            validate_candidate(mutant)
        except ValueError:
            continue
        raise ValueError("invalid freeze mutation escaped")
    return len(mutants)
