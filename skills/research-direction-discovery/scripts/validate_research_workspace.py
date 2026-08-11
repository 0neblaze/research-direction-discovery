#!/usr/bin/env python3
"""Validate the minimum persistent state expected by the research skill."""

from __future__ import annotations

import argparse
import csv
from pathlib import Path


REQUIRED_FILES = {
    "PROJECT_CHARTER.md": None,
    "RESEARCH_STATE.md": None,
    "docs/RESEARCH_PROSPECTUS.md": None,
    "docs/GATE_REVIEW.md": None,
    "docs/MENTOR_BRIEF.md": None,
    "logs/DECISION_LOG.md": None,
    "literature/literature_matrix.csv": ["paper_id", "citation", "problem", "target", "exact_overlap", "kill_risk"],
    "logs/question_ledger.csv": ["question_id", "question", "why_it_matters", "status", "state_change"],
    "logs/hypothesis_registry.csv": ["hypothesis_id", "statement", "falsification_test", "status"],
    "logs/trial_registry.csv": ["trial_id", "purpose", "method", "primary_metrics", "test_data_viewed", "decision"],
}


def validate_csv(path: Path, required_columns: list[str]) -> list[str]:
    errors: list[str] = []
    try:
        with path.open(newline="", encoding="utf-8-sig") as handle:
            reader = csv.reader(handle)
            header = next(reader, [])
    except OSError as exc:
        return [f"cannot read {path}: {exc}"]
    missing = [column for column in required_columns if column not in header]
    if missing:
        errors.append(f"{path}: missing columns {missing}")
    return errors


def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument("target", type=Path)
    args = parser.parse_args()
    target = args.target.resolve()

    errors: list[str] = []
    for relative, columns in REQUIRED_FILES.items():
        path = target / relative
        if not path.exists():
            errors.append(f"missing: {relative}")
            continue
        if columns:
            errors.extend(validate_csv(path, columns))

    state = target / "RESEARCH_STATE.md"
    if state.exists():
        text = state.read_text(encoding="utf-8")
        for heading in ["## Current Gate", "## Active Kill Risks `[KILL]`", "## Unique Next Action"]:
            if heading not in text:
                errors.append(f"RESEARCH_STATE.md missing heading: {heading}")

    if errors:
        print("Validation failed:")
        for error in errors:
            print(f"- {error}")
        return 1

    print(f"Validation passed: {target}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
