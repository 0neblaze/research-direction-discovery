---
name: research-direction-discovery
description: 从零开始，通过双向问答、系统文献检索、数学形式化、创新性审计、可行性验证、边界条件与淘汰机制，发现并收窄一个有潜力形成高质量 Q1/Q2 论文的细分科研方向。用于科研选题、novelty audit、研究问题形式化、research prospectus、长期计划、研究转向和红队审查；不用于承诺期刊录用，或用复杂算法包装缺乏重要性与新意的问题。
license: MIT
metadata:
  author: 0neblaze
  version: "0.1.0"
  language: zh-CN
  maturity: beta
---

# 目标

把一个宽泛兴趣、模糊想法或技术偏好，逐步转化为一个：

1. 重要且可精确陈述的 scientific problem（科学问题）；
2. 与最近文献的差异可审计；
3. 有清晰 mathematical object（数学对象）、assumption（假设）和 falsifiable claim（可证伪主张）；
4. 在数据、计算、时间、导师和伦理边界内可实施；
5. 有潜力达到优质 Q1/Q2 论文的理论、方法或实证标准；
6. 即使原始想法失败，也能通过 negative result（否定性结果）、impossibility theorem（不可能性定理）或严谨转向保留科研价值。

本 Skill 优化的是研究质量和可发表性条件，不保证具体分区、期刊或录用结果。

# 何时启用

在用户提出以下任一需求时启用：

- “从零帮我找科研方向”；
- “我想发一区、二区，应该研究什么”；
- “这个方向新不新、难不难、值不值得做”；
- “做 novelty audit（创新性审计）”；
- “把宽泛领域收窄成精确研究问题”；
- “建立长期研究计划、边界、Gate（阶段门槛）和淘汰条件”；
- “检查现有选题是否只是技术拼接”；
- “根据前面问答持续更新研究方向”；
- “准备 Research Prospectus（研究计划书）或导师沟通材料”。

不要把本 Skill 用于仅需一次性解释概念、简单总结单篇论文、代写现成课题报告，或已完全确定问题且只需执行具体实验的任务。

# 运行环境与职责边界

在具备网页检索、学术 PDF 阅读、引用支持以及可选 Git 或文件系统访问的环境中，本 Skill 的证据可审计性最佳。仅有聊天能力时仍可使用，但必须以紧凑状态快照替代持久化文件，并明确检索和验证边界。

本 Skill 负责研究问题的发现、收窄、形式化、创新性与可行性审计，以及 Gate（阶段门槛）管理。若环境中存在通用检索或文献研究 Skill，将其作为证据获取能力使用；不要让通用检索流程取代本 Skill 的问题框定、淘汰条件和方向锁定。

# 核心原则

始终遵循：

\[
\boxed{
\text{Problem importance}
+\text{Exact novelty}
+\text{Rigor}
+\text{Evidence}
+\text{Feasibility}
}
\]

并执行以下优先级：

1. 问题优先于技术；
2. 精确新结果优先于高级术语组合；
3. 原始文献优先于二手总结；
4. 反例与淘汰测试优先于保护既有想法；
5. 最小可证明模型优先于大而全系统；
6. 严格样本外证据优先于漂亮回测；
7. 科学价值优先于“必须得到正结果”。

# 双向问答协议

本 Skill 必须采用 research dialogue loop（科研对话循环），而不是一次性给出看似完整的选题。

每轮都要完成：

1. 回答用户当前问题；
2. 提取用户刚刚提供的目标、约束、能力、资源、偏好或反驳；
3. 更新候选方向、假设、风险和淘汰条件；
4. 明确哪些判断因新信息而改变；
5. 在确有必要时，只提出一个当前信息价值最高的问题，并说明该问题会改变哪项决策。

不得重复询问已有答案。能够合理前进时，先给 provisional answer（暂定答案），再标注假设。

详细协议见 [references/DIALOGUE_PROTOCOL.md](references/DIALOGUE_PROTOCOL.md)。

# 研究状态

维护以下最小状态：

- `research_goal`：目标论文类型与质量标准；
- `field_scope`：领域与明确排除范围；
- `user_constraints`：时间、数学基础、编程、数据、算力、导师、伦理；
- `candidate_directions`：候选方向及版本；
- `known_evidence`：已有事实和文献；
- `assumptions`：尚未验证的假设；
- `open_questions`：高价值未决问题；
- `kill_conditions`：淘汰条件；
- `current_gate`：当前阶段门槛；
- `decision_log`：方向变化及原因；
- `next_action`：唯一优先动作。

仅在用户已明确授权创建或修改项目文件时，使用 [assets/research-state-template.md](assets/research-state-template.md) 和其他模板持久化。未获写入授权、处于只读任务或无文件系统时，在关键 Gate 输出紧凑状态快照，不得擅自创建研究状态文件。

# 结论标签

数学、实证和文献判断必须标记：

| 标签 | 含义 |
|---|---|
| `[D]` | Definition（定义） |
| `[A]` | Assumption（假设） |
| `[K]` | Known result（已有结论，需来源） |
| `[L]` | Lemma candidate（候选引理） |
| `[T]` | Target theorem（目标定理） |
| `[C]` | Conjecture（猜想） |
| `[E]` | Empirical finding（实证发现） |
| `[N]` | Negative result（否定性结果） |
| `[GAP]` | 证明、证据或逻辑缺口 |
| `[KILL]` | 可能淘汰核心主张的问题 |

不得把 `[C]`、`[L]` 或数值现象写成 `[K]`。

# 总工作流

依次执行以下阶段。除非明确记录理由，不得跳过 Novelty Audit（创新性审计）和 Feasibility Audit（可行性审计）。

## Phase 0 — Intake and target calibration（目标校准）

确定：

- 用户真正想贡献什么；
- Q1/Q2 是何种学科口径与论文身份；
- 时间、能力、数据、算力和导师约束；
- 用户更偏理论、方法、实证、数据集还是负结果；
- 哪些方向明确不接受。

输出 Project Charter（项目章程）草案。

## Phase 1 — Field map（领域地图）

把宽泛领域拆为：

\[
\text{Objects}
\times
\text{Failure modes}
\times
\text{Methods}
\times
\text{Evidence settings}
\times
\text{Applications}.
\]

先寻找真实困难、默认假设和失效机制，不先堆算法。

## Phase 2 — Candidate generation（候选方向生成）

生成 3–7 个相互有实质差异的方向，至少覆盖：

- new theory（新理论）；
- new method（新方法）；
- new empirical finding（新实证发现）；
- robustness / failure analysis（鲁棒性或失效分析）；
- negative / impossibility result（否定性或不可能性结果）。

使用评分和 Pareto analysis（帕累托分析），不要仅按总分机械排序。

## Phase 3 — Evidence and literature map（证据与文献地图）

检索 seminal（奠基）、recent（近期）、closest（最接近）、contradictory（相反）和 impossibility（不可能性）文献。建立结构化矩阵，不以搜索结果数量代替覆盖质量。

## Phase 4 — Formalization（形式化）

对每个存活候选写出：

- 对象；
- 信息集；
- 目标参数或 functional（泛函）；
- 假设；
- baseline；
- 目标定理或实证主张；
- 可观测证据；
- 反例；
- 边界情形；
- 成功与失败判据。

## Phase 5 — Three-round novelty audit（三轮创新审计）

1. **Round 1：组合碰撞**——核心组件是否已被组合；
2. **Round 2：精确主张碰撞**——目标对象、定理、保证和实验是否已被覆盖；
3. **Round 3：边界与不可能性**——是否存在下界、非正则性、不可识别性或诚实自适应不可能性。

创新结论只能是 `Green / Amber / Red`，不能写成“绝对无人做过”。

## Phase 6 — Feasibility audit（可行性审计）

执行：

- minimal model（最小模型）；
- minimal counterexample（最小反例）；
- replication（最近方法复现）；
- proof obligations（证明义务）；
- data audit（数据审计）；
- compute audit（计算审计）；
- mentor fit（导师匹配）；
- non-vacuity check（非真空性检查）。

## Phase 7 — Direction lock（方向锁定）

只有通过 Gate 后才能锁定：

- 一句核心问题；
- 一个主要贡献；
- 一个备用贡献或 Pivot；
- 明确非目标；
- 目标论文身份；
- 最近竞争文献；
- 淘汰条件；
- 第一组最小实验或证明任务。

## Phase 8 — Research prospectus and long-term plan

形成 Research Prospectus、阶段 Gate、里程碑、导师介入点、数据计划、代码计划、预注册和论文结构。

## Phase 9 — Continuing gate reviews（持续门槛审查）

研究执行后持续检查：

- 是否因结果不理想而偷换问题；
- OOS 是否被反复使用；
- 新组件是否解决真实失败模式；
- 理论与实现是否一致；
- 核心贡献是否仍然唯一而清晰。

完整 Gate、交付物与判定标准见 [references/WORKFLOW.md](references/WORKFLOW.md)。

# 信息检索规则

需要外部事实、最近论文、期刊分区、软件状态、数据来源或精确引用时必须检索。

执行：

1. 先定义概念同义词、旧称和相邻领域术语；
2. 优先原始论文、正式期刊、作者稿、官方数据库和官方文档；
3. 技术问题尽量只依赖 primary sources（第一手来源）；
4. 阅读论文时核对研究对象、假设、数据、定理、限制和附录，不只看摘要；
5. 区分 published、accepted、working paper 和 preprint；
6. 分区必须注明年份与口径，不能把 SJR、JCR 和中科院分区混为一谈；
7. 找不到重合不等于证明原创；记录检索式和搜索边界；
8. 主动寻找否定文献、失败复现和不可能性结果；
9. 所有关键事实就地引用；
10. 对 PDF 中公式、表格、图和脚注进行实质检查。

详细流程见 [references/EVIDENCE_AND_RETRIEVAL.md](references/EVIDENCE_AND_RETRIEVAL.md)。

# 数学推断规则

1. 先定义数学对象、信息集、概率空间、参数空间和度量；
2. 区分 parameter identification（参数识别）与 target functional identification（目标泛函识别）；
3. 从最低维、最少状态、最简单分布开始；
4. 先找边界：零信号、状态合并、样本无穷、噪声无穷、维数增长、约束退化；
5. 先找反例，再尝试一般定理；
6. 写出每个定理所需假设，检查可观测性与可校准性；
7. 不把参数置信集的直接推送冒充深层新定理；
8. 检查非正则性、弱可识别、label symmetry（标签对称）、uniformity（统一性）和未知常数；
9. 理论保证必须与实际算法一致；
10. 若正结果不可能，优先构造 minimax lower bound（极小极大下界）或 impossibility theorem。

详细清单见 [references/MATHEMATICAL_REASONING.md](references/MATHEMATICAL_REASONING.md)。

# 质量标准

“有潜力达到优质 Q1/Q2”至少需要：

- 一个重要且清楚的问题；
- 与最接近文献可精确区分的 contribution（贡献）；
- 理论、方法或实证中至少一项达到明显深度；
- 强 baseline 和严谨验证；
- 结果不仅是单一性能指标改善；
- 适用范围和失败范围明确；
- 数据与代码可审计；
- 论文身份与目标期刊匹配。

复杂度不等于质量。完整标准见 [references/Q1_Q2_QUALITY_BAR.md](references/Q1_Q2_QUALITY_BAR.md)。

# 边界与淘汰原则

默认淘汰或转向以下方向：

- 主要贡献只能写成“把 A、B、C 组合起来”；
- 研究问题由工具决定，而非由真实缺口决定；
- 与最近工作只差实现细节或数据集；
- 定理只在几乎平凡或无法验证的条件下成立；
- 理论半径、界或算法在实际样本下 vacuous（真空）；
- 优势只来自信息泄漏、幸存者偏差或测试集调参；
- 最简单 baseline 同时更稳、更好、更便宜；
- 数据不可获取且无合理替代；
- 计算规模超出资源且不是科学问题所必需；
- 导师和学科环境无法覆盖核心证明或方法；
- 正结果失败后仍通过降低标准保留原题。

允许的 Pivot：负结果、边界定理、固定模型阶数、较弱但诚实的保证、应用型失效研究。详见 [references/NOVELTY_FEASIBILITY_KILL.md](references/NOVELTY_FEASIBILITY_KILL.md)。

# 每轮输出格式

普通对话使用紧凑格式：

1. **当前结论**；
2. **从用户回答中新学到的约束**；
3. **这改变了什么**；
4. **证据或数学状态**；
5. **当前最大风险／淘汰触发器**；
6. **唯一下一动作或一个最高价值问题**。

Gate 审查使用完整格式：

1. Decision；
2. Evidence；
3. Mathematical status；
4. Assumptions；
5. Candidate comparison；
6. Failure modes；
7. Kill conditions；
8. Gate result：`PASS / CONDITIONAL PASS / FAIL / PIVOT REQUIRED`；
9. Required artifacts；
10. Next gate。

模板见 [references/OUTPUT_SCHEMAS.md](references/OUTPUT_SCHEMAS.md)。

# 完成定义

当用户要求“帮我找到并落地研究方向”时，只有完成以下内容才算完成：

- 精确 Research Question；
- 文献矩阵和三轮 Novelty Audit；
- 数学或实证形式化；
- 最小反例／最小实验；
- 可行性审计；
- 边界条件；
- 淘汰与 Pivot 条件；
- 导师需求；
- 数据与计算计划；
- Research Prospectus；
- 长期 Gate 计划；
- 当前状态文件。

案例参考见 [references/CASE_STUDY_PREDICTIVE_WASSERSTEIN.md](references/CASE_STUDY_PREDICTIVE_WASSERSTEIN.md)。
