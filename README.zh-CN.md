<div align="center">

# 科研方向发现与审计

**把宽泛的研究兴趣转化为精确、可审计且可实施的科研方向。**

[English](README.md) | [简体中文](README.zh-CN.md)

[![Agent Skills](https://img.shields.io/badge/Agent%20Skills-compatible-6f42c1)](https://agentskills.io/specification)
[![Version](https://img.shields.io/badge/version-0.2.0-blue)](skills/research-direction-discovery/SKILL.md)
[![License](https://img.shields.io/badge/license-MIT-green)](LICENSE)
[![Python](https://img.shields.io/badge/Python-%E2%89%A53.9-3776AB?logo=python&logoColor=white)](https://www.python.org/)

</div>

Research Direction Discovery 是一个遵循开放 [Agent Skills](https://agentskills.io/specification) 规范的可移植科研选题 skill，用于发现、审计、收窄并锁定高价值科研方向。它结合迭代式问答、系统证据检索、数学形式化、创新性与可行性审计、明确的淘汰条件和阶段门槛规划。

它优化的是严谨研究所需的条件，**不承诺**论文发表、期刊分区或正面结果。

## 一条命令安装

**推荐方式——GitHub CLI 2.90 或更高版本：**

```bash
gh skill install 0neblaze/research-direction-discovery research-direction-discovery --agent universal --scope user --pin main
```

**macOS、Linux 或 WSL 备用方式：**

```bash
curl -fsSL https://raw.githubusercontent.com/0neblaze/research-direction-discovery/main/install.sh | bash
```

**Windows PowerShell 备用方式：**

```powershell
irm https://raw.githubusercontent.com/0neblaze/research-direction-discovery/main/install.ps1 | iex
```

在 v0.2.0 正式发布前，上述三个命令都会明确跟随持续变化的 `main` 分支。独立安装器默认使用 `universal` 客户端并安装到共享用户目录 `~/.agents/skills`；选择 `claude-code` 时使用 `~/.claude/skills`。运行任何远程脚本前都应先检查源码；下文提供了[先检查再执行](#先检查再执行)的安全替代命令。

## 目录

- [一条命令安装](#一条命令安装)
- [为什么需要这个 skill](#为什么需要这个-skill)
- [核心功能](#核心功能)
- [工作流](#工作流)
- [安装方式](#安装方式)
- [支持的智能体客户端](#支持的智能体客户端)
- [提示词示例](#提示词示例)
- [研究工作区](#研究工作区)
- [项目结构](#项目结构)
- [科学边界](#科学边界)
- [许可证](#许可证)

## 为什么需要这个 skill

科研选题建议经常以可预测的方式失败：

- 从流行技术出发，而不是从重要问题出发；
- 把“没有搜到论文”误当成原创性的证明；
- 隐藏假设、边界情形或不可能实现的保证；
- 忽视数据、算力、时间、导师和伦理约束；
- 因为已经投入精力而继续保护薄弱选题；
- 在贡献尚未成立前承诺期刊分区。

本 skill 用可审计的决策过程取代一次性题目生成。

## 核心功能

- 将宽泛领域拆解为研究对象、失效机制、方法、证据环境和应用。
- 生成在理论、方法、实证、鲁棒性和否定性结果方面有实质差异的候选方向。
- 围绕奠基、近期、最接近、相反和不可能性结果建立文献矩阵。
- 形式化研究对象、假设、目标、基线、反例和证伪标准。
- 执行三轮创新性审计和独立的可行性审计。
- 使用 Gate（阶段门槛）、淘汰条件和转向机制避免沉没成本驱动的选题保护。
- 生成 Research Prospectus（研究计划书）、导师简报、决策日志、假设注册表和长期计划。
- 在宿主策略允许时使用用户的语言回答，同时保持英文状态键和模板的跨客户端可移植性。

## 工作流

```mermaid
flowchart LR
    A["校准目标<br/>与约束"] --> B["绘制领域地图<br/>与失效机制"]
    B --> C["生成<br/>3–7 个候选方向"]
    C --> D["建立证据<br/>与文献地图"]
    D --> E["形式化主张、<br/>假设与检验"]
    E --> F["执行三轮<br/>创新性审计"]
    F --> G["审计可行性<br/>与非真空性"]
    G --> H{"通过阶段门槛？"}
    H -- "否" --> I["淘汰或转向"]
    I --> C
    H -- "是" --> J["锁定方向<br/>并撰写研究计划书"]
```

## 安装方式

### 指定智能体客户端

官方 GitHub CLI 命令会自动处理不同客户端的目录和更新来源：

```bash
gh skill install 0neblaze/research-direction-discovery research-direction-discovery --agent claude-code --scope user --pin main
gh skill install 0neblaze/research-direction-discovery research-direction-discovery --agent codex --scope user --pin main
gh skill install 0neblaze/research-direction-discovery research-direction-discovery --agent github-copilot --scope user --pin main
gh skill install 0neblaze/research-direction-discovery research-direction-discovery --agent opencode --scope user --pin main
```

独立安装器接受相同的客户端名称：

```bash
curl -fsSL https://raw.githubusercontent.com/0neblaze/research-direction-discovery/main/install.sh | bash -s -- --agent claude-code --scope user
```

```powershell
& ([scriptblock]::Create((irm https://raw.githubusercontent.com/0neblaze/research-direction-discovery/main/install.ps1))) -Agent claude-code -Scope user
```

使用 `--scope project` 或 `-Scope project` 可安装到当前项目。使用 `--dest` 或 `-Destination` 可指定父级 skills 目录。

### 固定版本

v0.2.0 发布后，可以同时固定安装器和下载归档的版本：

```bash
gh skill install 0neblaze/research-direction-discovery research-direction-discovery --agent universal --scope user --pin v0.2.0
```

```bash
curl -fsSL https://raw.githubusercontent.com/0neblaze/research-direction-discovery/v0.2.0/install.sh | bash -s -- --ref v0.2.0
```

```powershell
& ([scriptblock]::Create((irm https://raw.githubusercontent.com/0neblaze/research-direction-discovery/v0.2.0/install.ps1))) -Ref v0.2.0
```

### 先检查再执行

如果不希望把远程代码直接传给终端，可以先下载、检查，再执行：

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

两个安装器都支持帮助、dry-run（试运行）、本地源测试、显式替换，以及为已有安装创建时间戳备份。

安装过程通过锁目录避免并发覆盖。如果崩溃或断电留下 `.research-direction-discovery.install.lock`，必须先确认没有安装器仍在运行，再删除这个陈旧锁并重试。

### 手动安装

下载或克隆仓库，然后将 `skills/research-direction-discovery` 复制到智能体客户端支持的 skills 目录。

```bash
git clone https://github.com/0neblaze/research-direction-discovery.git
```

安装任何第三方 skill 前，都应先检查其 `SKILL.md` 和附带脚本。

## 支持的智能体客户端

核心包遵循开放 Agent Skills 格式，不依赖特定模型提供商。以下是各客户端支持的常见目录：

| 客户端 | 项目级目录 | 用户级目录 |
|---|---|---|
| Claude Code | `.claude/skills/research-direction-discovery` | `~/.claude/skills/research-direction-discovery` |
| Codex | `.agents/skills/research-direction-discovery` | `~/.agents/skills/research-direction-discovery` |
| GitHub Copilot | `.agents/skills/...` 或 `.github/skills/...` | `~/.agents/skills/...` 或 `~/.copilot/skills/...` |
| OpenCode | `.agents/skills/...` 或 `.opencode/skills/...` | `~/.agents/skills/...` 或 `~/.config/opencode/skills/...` |

可选的 `agents/openai.yaml` 用于改善兼容 OpenAI 客户端中的展示效果，核心工作流不依赖该文件。

## 提示词示例

```text
使用 research-direction-discovery skill，从零开始帮我寻找统计学习与优化交叉的
科研方向。我有九个月时间、只能使用公开数据，而且没有固定的科研导师。
```

```text
审计这个选题的精确创新性、可行性、隐藏假设和淘汰条件。如果最接近的文献已经
覆盖核心主张，不要保护这个想法。
```

```text
Use the research-direction-discovery skill to narrow a mathematically rigorous
research direction. Respond in English and state the kill conditions explicitly.
```

## 研究工作区

该软件包提供确定性脚本，用于创建和校验可持久化的研究状态。

初始化研究工作区：

```bash
python3 skills/research-direction-discovery/scripts/init_research_workspace.py \
  /path/to/research-project
```

校验最小研究状态：

```bash
python3 skills/research-direction-discovery/scripts/validate_research_workspace.py \
  /path/to/research-project
```

初始化器默认保留已有文件。只有明确需要替换由模板生成的文件时，才使用 `--force`。

## 项目结构

```text
.
├── install.sh                        # macOS、Linux 和 WSL 安装器
├── install.ps1                       # Windows PowerShell 安装器
├── README.md                         # 默认英文说明
├── README.zh-CN.md                   # 简体中文说明
└── skills/
    └── research-direction-discovery/
        ├── SKILL.md                  # 规范化的智能体指令
        ├── LICENSE
        ├── agents/
        │   └── openai.yaml           # 可选 OpenAI 客户端元数据
        ├── assets/                   # 研究状态和规划模板
        ├── references/               # 详细协议与质量标准
        └── scripts/
            ├── init_research_workspace.py
            └── validate_research_workspace.py
```

## 科学边界

本 skill 不得：

- 承诺 Q1/Q2 发表、录用或期刊分区；
- 把技术复杂度当作科学重要性；
- 因为一次检索没有发现重合就宣称原创；
- 把单一指标的改进当成完整贡献；
- 隐藏信息泄漏、不可检验假设、真空保证或缺失基线；
- 在未获明确授权时写入持久化项目状态；
- 通过悄悄降低原始标准来保留失败方向。

## 许可证

本项目依据 [MIT License](LICENSE) 发布。
