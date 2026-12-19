<!-- ai-repo-blueprint: version=2.0.0 modules=base,agent-skills,sql-search mode=graft -->
# AGENTS.md — research-direction-discovery

Operational contract for AI coding agents maintaining this cross-OS AI skill pack repository (Tree 4A, bilingual OSS root-doc tier).

## Hard Invariants (U1–U5 + Skill-Pack Rules)
- **U1 (Sole AI Locus):** Record ALL AI disclosures and milestone entries exclusively in `AI/README.md` (≤80 lines). NEVER create stray `PLAN.md`, `AUDIT*.md`, `SCRATCH*.md`, `CLAUDE.md`, `GEMINI.md`, or `.log` files outside `.cache/`.
- **U2 (Bilingual OSS Root Tier):** Allowed root `*.md`: `README.md`, `README.zh-CN.md`, `AGENTS.md`, `CHANGELOG.md`, `CONTRIBUTING.md`, `SECURITY.md`, `LICENSE.md` (plus root `justfile`, `install.sh`, `install.ps1`).
- **U3 (Cross-OS Installer Parity):** Keep `install.sh` strictly Unix LF (`\n`, executable `+x`) and `install.ps1` strictly Windows CRLF (`\r\n`). Never commit OS symlinks or files >10 MB.
- **U4 (Deterministic Validation):** Keep skill metadata, fixtures, and installer tests passing under `tests/` and `.github/workflows/validate.yml`; run `just check` (fallbacks: `python -B tools/repo.py check` / `python3 -B tools/repo.py check`).
- **U5 (Search First):** Run `just find <q>` before blind traversal; never rely on OS indexers.

## Path Boundaries
| Path | Tracked | Role |
| :--- | :--- | :--- |
| `skills/<name>/` | Yes | `SKILL.md`, `LICENSE`, `agents/`, `references/`, `prompts/`, `examples/` |
| `install.sh`, `install.ps1` | Yes | Paired POSIX (LF +x) and Windows PowerShell (CRLF) installers |
| `tests/` | Yes | Stdlib Python repository & installer validation suite |
| `.github/workflows/validate.yml` | Yes | Cross-OS CI validation workflow |

## Module Rules
- OSS bilingual root `.md` tier is active (`README.md`, `README.zh-CN.md`, `AGENTS.md`); keep `install.sh` strictly Unix LF (`+x`) and `install.ps1` Windows CRLF.
- Run `just check` (stdlib validator + installer tests + `tools/repo.py check`) and keep `.github/workflows/validate.yml` green.

