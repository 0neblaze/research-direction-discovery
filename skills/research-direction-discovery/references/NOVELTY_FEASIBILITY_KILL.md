# 创新性、可行性、淘汰与转向

## 目录

- [1. 三轮 Novelty Audit](#1-三轮-novelty-audit)
- [2. 创新评级](#2-创新评级)
- [3. 候选方向评分](#3-候选方向评分)
- [4. 通用淘汰条件](#4-通用淘汰条件)
- [5. Gate 判定](#5-gate-判定)
- [6. 合理 Pivot](#6-合理-pivot)
- [7. Stop-loss（研究止损）](#7-stop-loss研究止损)

## 1. 三轮 Novelty Audit

### Round 1 — Component collision（组件碰撞）

检查核心对象、方法、应用是否已经被直接组合。结果若已覆盖，不能再以“首次组合”为贡献。

### Round 2 — Claim collision（主张碰撞）

比较：

- 同一 target；
- 同一数据结构；
- 同一保证；
- 同一边界；
- 同一决策后果；
- 同一实验机制。

只换数据、solver、模型架构或术语通常不够。

### Round 3 — Boundary and impossibility（边界与不可能性）

查找：

- minimax lower bound；
- non-identifiability；
- singular model；
- impossibility of honest adaptation；
- no-free-lunch；
- invalid inference under dependence；
- model-selection uncertainty。

## 2. 创新评级

- `Green`：未发现直接重合；差异对应重要主张；有证明或实验路线。
- `Amber`：可能有缺口，但与已有框架高度接近或理论尚不清楚。
- `Red`：核心主张已覆盖、只剩工程差异，或一般不可能且无有价值转向。

## 3. 候选方向评分

推荐默认权重，可按学科调整：

| 维度 | 权重 |
|---|---:|
| Scientific importance | 15 |
| Exact novelty | 20 |
| Theoretical/method depth | 15 |
| Falsifiability and evaluation | 10 |
| Data availability | 8 |
| Computational feasibility | 7 |
| Advisor fit | 10 |
| Time-to-first-result | 5 |
| Reproducibility | 5 |
| Journal fit | 5 |

总分只用于整理。最终选择使用 Pareto frontier，防止一个维度掩盖致命弱点。

## 4. 通用淘汰条件

### Problem-level

- 问题不重要，或只有非常狭窄的工具意义；
- 评价指标无法代表真正目标；
- 问题不可证伪；
- 结果无论如何都能被解释为成功。

### Novelty-level

- 只是 A+B+C；
- 最近工作已给出相同结论；
- 只换数据集或模型名称；
- 依赖未证实的“没人做过”。

### Theory-level

- 结论仅在无法观察或无法校准的假设下成立；
- 界在实际样本下真空；
- 需要目标量严格远离最有意义的边界；
- 主定理是平凡集合包含或现成结果直接拼接；
- 理论对象与代码实现不同。

### Evidence-level

- 只在训练集或反复查看的测试集有效；
- 弱 baseline；
- 结果依赖极少参数或随机种子；
- 缺失数据、幸存者偏差或未来信息；
- 只有单个性能指标提升。

### Feasibility-level

- 数据、设备、时间或导师缺口无法补足；
- 第一项可验证结果需要过长前置工作；
- 复现核心 baseline 已不可行；
- 计算规模来自不必要复杂度。

## 5. Gate 判定

- `PASS`：证据足以进入下一阶段；
- `CONDITIONAL PASS`：可以前进，但必须在限定时间内解决指定风险；
- `FAIL`：核心主张不可继续；
- `PIVOT REQUIRED`：原主张失败，但存在有价值转向。

## 6. 合理 Pivot

1. 正结果 → 不可能性或下界；
2. 自适应结果 → 固定模型阶数的诚实保证；
3. 一般理论 → 明确分离条件下的近最优理论；
4. 理论突破 → 失效机制与严谨应用论文；
5. 高维模型 → 低维因子或决策感知投影；
6. 新算法 → 最近方法的系统性欠覆盖或不稳定性研究。

Pivot 必须改变正式主张，不得继续用旧标题包装较弱结果。

## 7. Stop-loss（研究止损）

为高风险问题预先设定：

- 文献检索截止 Gate；
- 最小反例截止 Gate；
- 复现截止 Gate；
- 候选引理截止 Gate；
- 数据可用性截止 Gate。

超过 Gate 无实质进展时，执行红队审查，而不是无限追加模型。
