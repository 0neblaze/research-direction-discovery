# 数学推断与形式化协议

## 目录

- [1. 从对象开始](#1-从对象开始)
- [2. 标准形式](#2-标准形式)
- [3. Parameter 与 target 分离](#3-parameter-与-target-分离)
- [4. 最小模型原则](#4-最小模型原则)
- [5. 边界检查](#5-边界检查)
- [6. Proof obligations（证明义务）](#6-proof-obligations证明义务)
- [7. 反例优先](#7-反例优先)
- [8. Honest adaptation（诚实自适应）](#8-honest-adaptation诚实自适应)
- [9. 数值现象与定理](#9-数值现象与定理)
- [10. 决策层闭环](#10-决策层闭环)
- [11. 可分享的推理记录](#11-可分享的推理记录)

## 1. 从对象开始

每个候选问题必须明确：

- probability space（概率空间）；
- observables（可观测量）；
- latent variables（潜变量）；
- information set（信息集）；
- parameter space（参数空间）；
- target functional（目标泛函）；
- loss / risk（损失／风险）；
- metric / topology（度量／拓扑）；
- estimator or decision rule（估计量或决策规则）。

## 2. 标准形式

```text
[D] Definitions
[A] Assumptions
[K] Closest known results
[C] Conjecture
[T] Target theorem
[L] Supporting lemmas
[GAP] Missing steps
[KILL] Counterexample or impossibility risk
```

## 3. Parameter 与 target 分离

不要默认完整参数不可识别就意味着目标不可识别。研究：

\[
\theta \mapsto \psi(\theta)
\]

中，真正需要的是 target \(\psi(\theta)\) 的稳定性、识别和推断，而不是所有参数坐标。

检查：

- label symmetry；
- nuisance parameters；
- quotient space；
- prediction-equivalent parameters；
- decision-equivalent distributions。

## 4. 最小模型原则

从下列顺序升级：

1. 标量；
2. 两状态／两组；
3. 同方差或线性结构；
4. 固定模型阶数；
5. 固定时点；
6. 低维；
7. 完全参数化。

基础现象和最小定理成立后，才增加维度、非参数性、时间一致性或多阶段决策。

## 5. 边界检查

必须检查：

- 信号趋于 0；
- 两状态或两成分合并；
- 方差趋于 0 或无穷；
- 样本量趋于无穷；
- 维数随样本增长；
- 稀有状态概率趋于 0；
- 转移矩阵接近不可遍历；
- 约束集退化；
- 交易成本趋于 0 或很大；
- 模型错设。

## 6. Proof obligations（证明义务）

每个目标定理列出：

1. 结论的精确量词；
2. 概率是对什么随机性；
3. 固定点态还是 uniform；
4. 已知常数还是未知常数；
5. 假设是否可验证或可校准；
6. 是否与算法输出完全对应；
7. 收敛速度是否 non-vacuous；
8. 边界附近是否爆炸；
9. 是否只是已有定理的直接 corollary；
10. 是否存在匹配下界。

## 7. 反例优先

对每项主张先构造最简单反例：

- 相同观测分布、不同参数；
- 参数差异很大、目标相同；
- 样本外失效但样本内完美；
- 高覆盖但集合无限大；
- 更复杂模型被简单模型支配；
- 因标签置换导致伪差异。

## 8. Honest adaptation（诚实自适应）

当希望同时获得 uniform coverage（统一覆盖）和 adaptive diameter（自适应直径）时，必须主动检索不可能性结果。若一般情况下不可能：

- 证明下界；
- 引入最小 separation；
- 引入 self-similarity；
- 限制参数类；
- 接受较弱覆盖；
- 或转为局部／点态结果。

## 9. 数值现象与定理

数值模拟可：

- 发现现象；
- 排除错误猜想；
- 验证速率；
- 定位边界。

但不能证明一般覆盖、最优性或一致性。实验发现必须标 `[E]`，目标理论标 `[T]`。

## 10. 决策层闭环

统计对象进入优化后，检查：

\[
\text{estimation error}
\rightarrow
\text{uncertainty set}
\rightarrow
\text{robust objective}
\rightarrow
\text{true risk / regret}.
\]

理想结果应有风险控制或 regret bound，而不只是更好的回测指标。

## 11. 可分享的推理记录

不要求输出隐藏思维过程。应输出可审计内容：

- 使用的假设；
- 关键推导；
- 反例；
- 证明义务；
- 缺口；
- 为什么当前结论成立或不成立。
