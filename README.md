<div align="center">

# Research Direction Discovery

**Turn a broad research interest into a precise, auditable, and feasible research direction.**

[English](README.md) | [简体中文](README.zh-CN.md)

[![Agent Skills](https://img.shields.io/badge/Agent%20Skills-compatible-6f42c1)](https://agentskills.io/specification)
[![Version](https://img.shields.io/badge/version-0.2.0-blue)](skills/research-direction-discovery/SKILL.md)
[![License](https://img.shields.io/badge/license-MIT-green)](LICENSE)
[![Python](https://img.shields.io/badge/Python-%E2%89%A53.9-3776AB?logo=python&logoColor=white)](https://www.python.org/)

</div>

Research Direction Discovery is a portable [Agent Skills](https://agentskills.io/specification) package for discovering, auditing, narrowing, and locking high-value research directions. It combines iterative dialogue, systematic evidence retrieval, mathematical formalization, novelty and feasibility audits, explicit kill criteria, and gate-based planning.

It improves the conditions for rigorous research. It does **not** promise publication, journal placement, or a positive result.

## Install in one command

**Recommended — GitHub CLI 2.90+:**

```bash
gh skill install 0neblaze/research-direction-discovery research-direction-discovery --agent universal --scope user --pin main
```

**macOS, Linux, or WSL fallback:**

```bash
curl -fsSL https://raw.githubusercontent.com/0neblaze/research-direction-discovery/main/install.sh | bash
```

**Windows PowerShell fallback:**

```powershell
irm https://raw.githubusercontent.com/0neblaze/research-direction-discovery/main/install.ps1 | iex
```

Until v0.2.0 is released, all three commands above explicitly track the moving `main` branch. The standalone installers default to the `universal` client and the shared user directory `~/.agents/skills`; selecting `claude-code` uses `~/.claude/skills`. Review any remote script before running it; [safer inspect-first commands](#inspect-before-running) are provided below.

## Contents

- [Install in one command](#install-in-one-command)
- [Why this skill](#why-this-skill)
- [What it does](#what-it-does)
- [Workflow](#workflow)
- [Installation options](#installation-options)
- [Supported agent clients](#supported-agent-clients)
- [Example prompts](#example-prompts)
- [Research workspace](#research-workspace)
- [Project structure](#project-structure)
- [Scientific boundaries](#scientific-boundaries)
- [License](#license)

## Why this skill

Research-direction advice often fails in predictable ways:

- it starts with a fashionable technique instead of an important problem;
- it treats “I could not find a paper” as proof of novelty;
- it hides assumptions, boundary cases, or impossible guarantees;
- it ignores data, compute, time, mentorship, and ethics constraints;
- it preserves a weak topic because effort has already been invested; or
- it promises a journal tier before the contribution exists.

This skill replaces one-shot topic generation with an auditable decision process.

## What it does

- Maps a broad field into objects, failure modes, methods, evidence settings, and applications.
- Generates substantively different theoretical, methodological, empirical, robustness, and negative-result candidates.
- Builds a literature matrix around seminal, recent, closest, contradictory, and impossibility results.
- Formalizes objects, assumptions, targets, baselines, counterexamples, and falsification criteria.
- Runs three rounds of novelty auditing and a separate feasibility audit.
- Uses Gates, kill conditions, and pivots to prevent sunk-cost topic preservation.
- Produces a Research Prospectus, mentor brief, decision log, hypothesis registry, and long-term plan.
- Adapts user-facing responses to the user's language when host policy permits, while keeping portable state keys and templates in English.

## Workflow

```mermaid
flowchart LR
    A["Calibrate goals<br/>and constraints"] --> B["Map the field<br/>and failure modes"]
    B --> C["Generate<br/>3–7 candidates"]
    C --> D["Build the evidence<br/>and literature map"]
    D --> E["Formalize claims,<br/>assumptions, and tests"]
    E --> F["Run the three-round<br/>novelty audit"]
    F --> G["Audit feasibility<br/>and non-vacuity"]
    G --> H{"Pass the Gate?"}
    H -- "No" --> I["Kill or pivot"]
    I --> C
    H -- "Yes" --> J["Lock the direction<br/>and write the prospectus"]
```

## Installation options

### Target a specific agent client

The official GitHub CLI command handles client-specific paths and update provenance:

```bash
gh skill install 0neblaze/research-direction-discovery research-direction-discovery --agent claude-code --scope user --pin main
gh skill install 0neblaze/research-direction-discovery research-direction-discovery --agent codex --scope user --pin main
gh skill install 0neblaze/research-direction-discovery research-direction-discovery --agent github-copilot --scope user --pin main
gh skill install 0neblaze/research-direction-discovery research-direction-discovery --agent opencode --scope user --pin main
```

The standalone installers accept the same agent names:

```bash
curl -fsSL https://raw.githubusercontent.com/0neblaze/research-direction-discovery/main/install.sh | bash -s -- --agent claude-code --scope user
```

```powershell
& ([scriptblock]::Create((irm https://raw.githubusercontent.com/0neblaze/research-direction-discovery/main/install.ps1))) -Agent claude-code -Scope user
```

Use `--scope project` or `-Scope project` for a repository-local install. Use `--dest` or `-Destination` to override the parent skills directory.

### Pin a version

After v0.2.0 is published, pin both the installer and downloaded archive:

```bash
gh skill install 0neblaze/research-direction-discovery research-direction-discovery --agent universal --scope user --pin v0.2.0
```

```bash
curl -fsSL https://raw.githubusercontent.com/0neblaze/research-direction-discovery/v0.2.0/install.sh | bash -s -- --ref v0.2.0
```

```powershell
& ([scriptblock]::Create((irm https://raw.githubusercontent.com/0neblaze/research-direction-discovery/v0.2.0/install.ps1))) -Ref v0.2.0
```

### Inspect before running

Download, inspect, and then execute the script if you do not want to pipe remote code directly into a shell:

```bash
(
  installer=$(mktemp "${TMPDIR:-/tmp}/research-direction-discovery-install.XXXXXX") || exit
  trap 'rm -f "$installer"' EXIT HUP INT TERM
  curl -fsSLo "$installer" \
    https://raw.githubusercontent.com/0neblaze/research-direction-discovery/main/install.sh &&
    less "$installer" &&
    bash "$installer"
)
```

```powershell
$installer = Join-Path ([System.IO.Path]::GetTempPath()) ("research-direction-discovery-install-$([guid]::NewGuid().ToString('N')).ps1")
try {
    Invoke-WebRequest https://raw.githubusercontent.com/0neblaze/research-direction-discovery/main/install.ps1 -OutFile $installer -ErrorAction Stop
    Get-Content $installer -ErrorAction Stop
    & $installer
} finally {
    Remove-Item -LiteralPath $installer -Force -ErrorAction SilentlyContinue
}
```

Both scripts support `--help`/`-Help`, dry-run, local-source testing, explicit replacement, and a timestamped backup of an existing installation.

Installations are serialized with a lock directory. If a crash or power loss leaves `.research-direction-discovery.install.lock`, confirm that no installer is still running before removing that stale lock and retrying.

### Manual installation

Download or clone the repository, then copy `skills/research-direction-discovery` into a skills directory supported by your agent client.

```bash
git clone https://github.com/0neblaze/research-direction-discovery.git
```

Inspect `SKILL.md` and bundled scripts before installing any third-party skill.

## Supported agent clients

The core package follows the open Agent Skills format and does not depend on a specific model provider. These common locations are supported by the respective clients:

| Client | Project scope | User scope |
|---|---|---|
| Claude Code | `.claude/skills/research-direction-discovery` | `~/.claude/skills/research-direction-discovery` |
| Codex | `.agents/skills/research-direction-discovery` | `~/.agents/skills/research-direction-discovery` |
| GitHub Copilot | `.agents/skills/...` or `.github/skills/...` | `~/.agents/skills/...` or `~/.copilot/skills/...` |
| OpenCode | `.agents/skills/...` or `.opencode/skills/...` | `~/.agents/skills/...` or `~/.config/opencode/skills/...` |

The optional `agents/openai.yaml` file improves presentation in compatible OpenAI clients. The core workflow does not require it.

## Example prompts

```text
Use the research-direction-discovery skill to help me narrow a research direction
at the intersection of statistical learning and optimization. I have nine months,
public data, and no dedicated research mentor.
```

```text
Audit this topic for exact novelty, feasibility, hidden assumptions, and kill
conditions. Do not protect the idea if the closest literature already covers it.
```

```text
Use the research-direction-discovery skill to compare three candidate topics.
Keep the state keys in English, but respond in the language I use.
```

## Research workspace

The package includes deterministic scripts for creating and validating persistent research state.

Initialize a workspace:

```bash
python3 skills/research-direction-discovery/scripts/init_research_workspace.py \
  /path/to/research-project
```

Validate its minimum state:

```bash
python3 skills/research-direction-discovery/scripts/validate_research_workspace.py \
  /path/to/research-project
```

The initializer preserves existing files by default. Use `--force` only when you intentionally want to replace files created from the bundled templates.

## Project structure

```text
.
├── install.sh                        # macOS, Linux, and WSL installer
├── install.ps1                       # Windows PowerShell installer
├── README.md                         # Default English documentation
├── README.zh-CN.md                   # Simplified Chinese documentation
└── skills/
    └── research-direction-discovery/
        ├── SKILL.md                  # Canonical agent instructions
        ├── LICENSE
        ├── agents/
        │   └── openai.yaml           # Optional OpenAI client metadata
        ├── assets/                   # Research-state and planning templates
        ├── references/               # Detailed protocols and quality standards
        └── scripts/
            ├── init_research_workspace.py
            └── validate_research_workspace.py
```

## Scientific boundaries

This skill must not:

- promise Q1/Q2 publication, acceptance, or journal placement;
- treat technical complexity as scientific importance;
- call an idea novel merely because no overlap appeared in one search;
- turn a single metric improvement into a complete contribution;
- hide leakage, untestable assumptions, vacuous guarantees, or missing baselines;
- write persistent project state without explicit authorization; or
- preserve a failed direction by silently lowering its original standard.

## License

Distributed under the [MIT License](LICENSE).
