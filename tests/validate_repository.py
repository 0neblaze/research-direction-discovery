#!/usr/bin/env python3
"""Zero-dependency stdlib validation for research-direction-discovery."""
from __future__ import annotations

import os
import re
import stat
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
SKILL_NAME = "research-direction-discovery"
SKILL_DIR = ROOT / "skills" / SKILL_NAME

REQUIRED_FILES = [
    ROOT / ".gitignore",
    ROOT / ".gitattributes",
    ROOT / "LICENSE",
    ROOT / "README.md",
    ROOT / "README.zh-CN.md",
    ROOT / "AGENTS.md",
    ROOT / "AI" / "README.md",
    ROOT / "install.sh",
    ROOT / "install.ps1",
    SKILL_DIR / "LICENSE",
    SKILL_DIR / "SKILL.md",
    SKILL_DIR / "agents" / "openai.yaml",
]

SKIP_DIRS = {".git", ".cache", "work", ".venv"}


class ValidationError(Exception):
    pass


def check(cond: bool, msg: str) -> None:
    if not cond:
        raise ValidationError(msg)


def walk_paths() -> list[Path]:
    out: list[Path] = []
    for cur, dirs, files in os.walk(ROOT, topdown=True, followlinks=False):
        cur_p = Path(cur)
        dirs[:] = [d for d in sorted(dirs) if d not in SKIP_DIRS]
        for d in list(dirs):
            p = cur_p / d
            out.append(p)
            if p.is_symlink():
                dirs.remove(d)
        for f in sorted(files):
            if f != ".DS_Store" and not f.startswith("._"):
                out.append(cur_p / f)
    return out


def validate_structure() -> None:
    missing = [str(p.relative_to(ROOT)) for p in REQUIRED_FILES if not p.is_file()]
    check(not missing, f"missing required files: {missing}")

    paths = walk_paths()
    symlinks = [str(p.relative_to(ROOT)) for p in paths if p.is_symlink()]
    check(not symlinks, f"symlinks forbidden: {symlinks}")

    caches = [str(p.relative_to(ROOT)) for p in paths if p.name == "__pycache__"]
    check(not caches, f"__pycache__ forbidden: {caches}")

    binaries = []
    for p in paths:
        if p.is_file() and b"\x00" in p.read_bytes():
            binaries.append(str(p.relative_to(ROOT)))
    check(not binaries, f"binary files forbidden: {binaries}")


def validate_skill_metadata() -> None:
    text = (SKILL_DIR / "SKILL.md").read_text(encoding="utf-8")
    check(text.startswith("---\n"), "SKILL.md missing YAML frontmatter")
    parts = text.split("---\n", 2)
    check(len(parts) == 3, "SKILL.md unterminated frontmatter")
    fm = parts[1]
    check(re.search(rf"^name:\s*{re.escape(SKILL_NAME)}\s*$", fm, re.M) is not None, "SKILL.md name mismatch")
    check(re.search(r"^license:\s*MIT\s*$", fm, re.M) is not None, "SKILL.md license must be MIT")
    check(re.search(r"^description:\s*\S+", fm, re.M) is not None, "SKILL.md missing description")

    openai_yaml = (SKILL_DIR / "agents" / "openai.yaml").read_text(encoding="utf-8")
    for field in ("display_name:", "short_description:", "default_prompt:"):
        check(field in openai_yaml, f"agents/openai.yaml missing {field}")

    check(
        (ROOT / "LICENSE").read_text(encoding="utf-8") == (SKILL_DIR / "LICENSE").read_text(encoding="utf-8"),
        "root LICENSE and packaged skill LICENSE differ",
    )


def validate_installers_and_scripts() -> None:
    sh_raw = (ROOT / "install.sh").read_bytes()
    check(b"\r\n" not in sh_raw, "install.sh must use LF line endings")
    if os.name != "nt":
        check(bool((ROOT / "install.sh").stat().st_mode & stat.S_IXUSR), "install.sh must be executable")

    ps1_raw = (ROOT / "install.ps1").read_bytes()
    check(b"\r\n" in ps1_raw, "install.ps1 must use CRLF line endings")

    for py_file in sorted((SKILL_DIR / "scripts").glob("*.py")):
        compile(py_file.read_text(encoding="utf-8"), str(py_file), "exec")


def validate_hygiene() -> None:
    unix_home = "/" + "Users/" + r"[^/\s]+"
    win_home = r"[A-Za-z]:\\" + "Users" + r"\\[^\\\s]+"
    machine_re = re.compile(f"(?:{unix_home}|{win_home})")
    secret_re = re.compile(
        r"(?:AKIA[0-9A-Z]{16}|gh[pousr]_[A-Za-z0-9]{20,}|sk-[A-Za-z0-9_-]{20,}|BEGIN [A-Z ]+PRIVATE KEY)"
    )
    findings: list[str] = []
    for p in walk_paths():
        if not p.is_file() or p.is_symlink():
            continue
        text = p.read_text(encoding="utf-8")
        if machine_re.search(text):
            findings.append(f"machine path in {p.relative_to(ROOT)}")
        if secret_re.search(text):
            findings.append(f"possible secret in {p.relative_to(ROOT)}")
    check(not findings, "; ".join(findings))


def main() -> int:
    checks = [
        validate_structure,
        validate_skill_metadata,
        validate_installers_and_scripts,
        validate_hygiene,
    ]
    try:
        for fn in checks:
            fn()
            print(f"PASS {fn.__name__}")
    except Exception as exc:
        print(f"FAIL {exc}", file=sys.stderr)
        return 1
    print(f"PASS repository validation ({len(checks)} groups)")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
