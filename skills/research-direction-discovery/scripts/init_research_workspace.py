#!/usr/bin/env python3
"""Initialize a persistent research-direction workspace from bundled templates."""

from __future__ import annotations

import argparse
import shutil
import sys
from pathlib import Path


def copy_template(source: Path, destination: Path, force: bool) -> None:
    if destination.exists() and not force:
        print(f"skip existing: {destination}")
        return
    destination.parent.mkdir(parents=True, exist_ok=True)
    shutil.copy2(source, destination)
    print(f"created: {destination}")


def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument("target", type=Path, help="Target research project directory")
    parser.add_argument("--force", action="store_true", help="Overwrite template-created files")
    args = parser.parse_args()

    skill_root = Path(__file__).resolve().parents[1]
    assets = skill_root / "assets"
    target = args.target.resolve()
    target.mkdir(parents=True, exist_ok=True)

    mapping = {
        "project-charter-template.md": "PROJECT_CHARTER.md",
        "research-state-template.md": "RESEARCH_STATE.md",
        "research-prospectus-template.md": "docs/RESEARCH_PROSPECTUS.md",
        "gate-review-template.md": "docs/GATE_REVIEW.md",
        "mentor-brief-template.md": "docs/MENTOR_BRIEF.md",
        "decision-log-template.md": "logs/DECISION_LOG.md",
        "literature-matrix.csv": "literature/literature_matrix.csv",
        "question-ledger.csv": "logs/question_ledger.csv",
        "hypothesis-registry.csv": "logs/hypothesis_registry.csv",
        "trial-registry.csv": "logs/trial_registry.csv",
    }

    for source_name, destination_name in mapping.items():
        source = assets / source_name
        if not source.exists():
            print(f"missing bundled template: {source}", file=sys.stderr)
            return 2
        copy_template(source, target / destination_name, args.force)

    for directory in ["notes", "proofs", "experiments", "results", "data", "src", "tests"]:
        (target / directory).mkdir(exist_ok=True)

    print(f"\nResearch workspace initialized at: {target}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
