# 信息检索与证据协议

## 目录

- [1. Source hierarchy（来源层级）](#1-source-hierarchy来源层级)
- [2. 检索前先拆概念](#2-检索前先拆概念)
- [3. 五类必查文献](#3-五类必查文献)
- [4. Snowballing（滚雪球）](#4-snowballing滚雪球)
- [5. 论文阅读表](#5-论文阅读表)
- [6. PDF 审计](#6-pdf-审计)
- [7. 期刊分区](#7-期刊分区)
- [8. Negative search（否定检索）](#8-negative-search否定检索)
- [9. Novelty 结论边界](#9-novelty-结论边界)
- [10. Evidence ledger（证据账本）](#10-evidence-ledger证据账本)

## 1. Source hierarchy（来源层级）

按任务优先：

1. 正式期刊论文和会议论文；
2. 作者或机构正式版本；
3. 官方预印本；
4. 官方数据、标准和文档；
5. 系统综述与高质量综述；
6. 二手报道仅用于发现线索，不承担关键技术结论。

技术问题尽量使用 primary sources（第一手来源）。

## 2. 检索前先拆概念

为每个核心概念建立：

- 精确术语；
- 历史旧称；
- 邻近学科术语；
- 同义表述；
- 目标对象；
- 保证类型；
- 失败或边界关键词。

示例框架：

```text
[target object]
AND [method]
AND [guarantee]
AND [setting]
AND [boundary / failure]
```

## 3. 五类必查文献

1. **Seminal**：问题从哪里来；
2. **Recent**：最近 3–6 年进展；
3. **Closest**：与目标对象、定理和设置最接近；
4. **Contradictory**：结论相反、复现失败或方法受批评；
5. **Boundary / impossibility**：下界、不可识别、非正则和不可能性。

## 4. Snowballing（滚雪球）

对最接近论文执行：

- backward search：参考文献；
- forward search：后续引用；
- author search：作者后续工作；
- terminology search：论文使用的新术语；
- theorem search：定理名称和保证类型；
- appendix search：限制、证明和失败场景。

## 5. 论文阅读表

每篇至少提取：

| 字段 | 要求 |
|---|---|
| Citation | 作者、年份、版本、状态 |
| Problem | 精确问题 |
| Target | 估计或优化对象 |
| Assumptions | 核心假设 |
| Method | 方法，不只模型名称 |
| Guarantee | 定理、覆盖、收敛、遗憾或无 |
| Data | 数据来源、时间、频率 |
| Evaluation | 基线与指标 |
| Limitations | 作者承认与审计发现 |
| Exact overlap | 与候选方向的重合 |
| Residual gap | 剩余缺口 |
| Kill risk | 是否淘汰某项主张 |

## 6. PDF 审计

不能只读摘要。至少检查：

- 定义和符号；
- 主要定理的完整假设；
- 证明依赖的已有结果；
- 附录中的限制；
- 表格和图是否支持正文结论；
- 数据切分与未来信息；
- 代码或补充材料；
- “future work” 是否真的未被后续论文解决。

## 7. 期刊分区

Q1/Q2 判断必须：

- 明确年份；
- 明确 JCR、SJR/Scopus 或中科院口径；
- 明确学科分类；
- 不把某一口径永久化；
- 不以分区替代论文质量分析。

## 8. Negative search（否定检索）

主动使用：

- failure；
- limitation；
- impossibility；
- lower bound；
- non-identifiability；
- weak identification；
- singularity；
- counterexample；
- no free lunch；
- replication；
- data leakage；
- overfitting；
- invalid bootstrap；
- non-uniformity。

## 9. Novelty 结论边界

允许说：

> 在已检索的数据库、关键词、时间范围与文献链中，尚未发现同时满足 X、Y、Z 的直接工作。

不允许说：

> 全球首次、从来没人做过。

除非存在可验证的正式证据，而一般情况下不存在这种证明。

## 10. Evidence ledger（证据账本）

每个重要主张记录：

```text
claim_id
claim
status: supported / contradicted / unresolved
source
exact supporting location
version/date
scope
caveat
```

检索失败也要记录检索式与不足，避免把“没找到”误写成“没有”。
