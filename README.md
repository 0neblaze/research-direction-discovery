# Research Direction Discovery

一个面向 Codex 的中文科研选题 Skill：通过双向问答、系统文献检索、数学形式化、创新性审计、可行性验证、边界条件和淘汰机制，把宽泛兴趣收窄为可验证、可实施的研究方向。

它优化的是研究问题质量、证据可审计性与执行可行性，不承诺期刊分区或录用结果。

## 核心能力

- 从宽泛领域生成并比较相互有实质差异的候选方向；
- 建立最近文献、相反证据和不可能性结果的证据矩阵；
- 明确数学对象、假设、目标定理、实证主张与反例；
- 执行三轮 Novelty Audit（创新性审计）和 Feasibility Audit（可行性审计）；
- 使用 Gate（阶段门槛）、kill condition（淘汰条件）和 Pivot（转向）管理长期研究决策；
- 初始化并校验可持续维护的研究工作区。

## 安装

推荐让 Codex 安装固定版本：

> 请安装 `https://github.com/0neblaze/research-direction-discovery/tree/v0.1.0/skills/research-direction-discovery`

也可以使用 Codex 自带的安装脚本：

```bash
python3 "${CODEX_HOME:-$HOME/.codex}/skills/.system/skill-installer/scripts/install-skill-from-github.py" \
  --repo 0neblaze/research-direction-discovery \
  --ref v0.1.0 \
  --path skills/research-direction-discovery
```

默认安装位置为 `${CODEX_HOME:-$HOME/.codex}/skills/research-direction-discovery`。安装后，从下一轮对话开始可用。

## 调用示例

```text
使用 $research-direction-discovery，从零帮我找一个统计学习与优化交叉的研究方向。
```

```text
使用 $research-direction-discovery，对这个选题做三轮创新性审计，并明确淘汰条件。
```

## 仓库结构

```text
skills/research-direction-discovery/
├── SKILL.md
├── agents/openai.yaml
├── assets/                 # 研究状态、计划书、账本和注册表模板
├── references/             # 工作流、证据、数学推断和质量标准
└── scripts/
    ├── init_research_workspace.py
    └── validate_research_workspace.py
```

## 工作区脚本

初始化研究工作区：

```bash
python3 skills/research-direction-discovery/scripts/init_research_workspace.py /path/to/research-project
```

校验最小研究状态：

```bash
python3 skills/research-direction-discovery/scripts/validate_research_workspace.py /path/to/research-project
```

初始化器默认保留已存在的同名文件。只有明确需要覆盖模板生成文件时才使用 `--force`。

## 使用边界

- 不用于承诺 Q1/Q2 录用或替代导师、伦理审查和正式同行评议；
- 不把“组合多个高级术语”视为创新；
- 找不到相似论文不等于证明原创；
- 未经用户授权，不会自动在项目中写入研究状态；
- 需要最新论文、期刊分区或软件状态时，必须使用可核验来源并注明时间口径。

## English summary

Research Direction Discovery is a Chinese-first Codex skill for turning broad interests into precise, auditable, and feasible research directions. It combines iterative dialogue, literature mapping, mathematical formalization, novelty and feasibility audits, explicit kill criteria, and gate-based research planning. It improves the conditions for strong research without promising publication or journal placement.

## License

[MIT](LICENSE)
