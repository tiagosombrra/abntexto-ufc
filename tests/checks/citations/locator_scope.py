"""Validate atomic locator groups without transferring evidence between rules."""
from collections import defaultdict
from typing import Any


def verify_locator_scope(scenario: dict[str, Any], locator: dict[str, Any],
                         expected: dict[str, str], rule_order: list[str]) -> None:
    if scenario.get("rules") != rule_order or scenario.get("locator_rulesets") != expected:
        raise ValueError("Scenario rule/locator mapping drift")
    if set(expected) != set(rule_order) or len(rule_order) != len(expected):
        raise ValueError("Declared rule set is incomplete or duplicated")
    grouped = defaultdict(list)
    for rule in rule_order:
        grouped[expected[rule]].append(rule)
    for group, rules in grouped.items():
        matches = [item for item in locator.get("rulesets", [])
                   if isinstance(item, dict) and item.get("id") == group]
        if len(matches) != 1:
            raise ValueError(f"Locator ruleset {group}: expected one match, found {len(matches)}")
        if matches[0].get("rule_ids") != rules:
            raise ValueError(f"Atomic locator membership drift: {group}")
