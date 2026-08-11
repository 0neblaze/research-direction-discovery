# 案例：从“想学量化”到精确统计—优化研究问题

本案例说明 Skill 的探索逻辑，不代表该方向最终一定成功。

## 目录

- [1. 起点：工程兴趣](#1-起点工程兴趣)
- [2. 从策略论文转向验证问题](#2-从策略论文转向验证问题)
- [3. 文献反向塑造问题](#3-文献反向塑造问题)
- [4. 初始宽泛候选](#4-初始宽泛候选)
- [5. 第一轮收窄](#5-第一轮收窄)
- [6. 第二轮抽象升级](#6-第二轮抽象升级)
- [7. 精确候选方向](#7-精确候选方向)
- [8. 新的淘汰条件](#8-新的淘汰条件)
- [9. 过程方法论](#9-过程方法论)

## 1. 起点：工程兴趣

最初问题是如何在 Mac 上部署量化研究环境。首先澄清：

```text
数据 → 研究 → 回测 → 风险 → 模拟交易
```

并区分 Python 技术栈与成熟框架，如 LEAN、Qlib、VeighNa、VectorBT。

### 学到的用户约束

- 不准备真实交易；
- 希望用模拟交易检验策略；
- 目标逐渐转向论文，而非盈利。

这一步把应用目标从 execution（执行）转为 research validation（研究验证）。

## 2. 从策略论文转向验证问题

发现：

> “设计策略并回测赚钱”通常不足以构成优质论文。

于是候选问题转向：

- backtest overfitting；
- regime shift；
- robust portfolio optimization；
- decision-focused learning。

关键抽象升级：

```text
哪个策略赚钱？
→ 哪种验证方法会错误地把噪声当成有效策略？
```

## 3. 文献反向塑造问题

检索近期 Q1/Q2 论文后，学习高水平论文常见思维：攻击流程中的默认箭头，例如：

\[
\text{Better prediction}
\Rightarrow
\text{Better decision}?
\]

\[
\text{Gross alpha}
\Rightarrow
\text{Implementable alpha}?
\]

\[
\widehat P
= P_{\mathrm{true}}?
\]

这一步把“找高级算法”改为“找隐藏假设与失败机制”。

## 4. 初始宽泛候选

曾提出：

```text
Backtest validation
+ regime uncertainty
+ Wasserstein DRO
+ transaction costs
+ prospective paper trading
```

但第一轮 Novelty Audit 发现多个组件与组合已被已有工作覆盖。

### 淘汰结论

- HMM + Wasserstein DRO：已有；
- regime-specific ambiguity sets：已有；
- transition uncertainty：已有；
- 多期 + robust CVaR：已有；
- context-dependent radius：近期工作高度覆盖。

说明“技术组合”不能承担创新。

## 5. 第一轮收窄

剩余裂缝：现有理论常在 observed/accurately decoded regimes（已观察或准确解码状态）下建立，而现实状态是 latent（潜在）的。

候选问题变为：

> 如何把隐藏状态估计误差、转移误差和状态内分布误差纳入 predictive Wasserstein set？

但第二轮审计指出：若只是把 HMM 参数置信集推送到预测分布空间，可能是现有结果的直接组合。

## 6. 第二轮抽象升级

关键概念纠正：

- state uncertainty（状态随机性）不等于 epistemic distribution uncertainty（认知分布不确定性）；
- 高 posterior entropy 不必扩大 Wasserstein 半径；
- 投资组合不需要真实状态标签，而需要下一期 predictive law（预测分布）。

因此研究对象从：

\[
\widehat S_t \stackrel{?}{=} S_t
\]

转为：

\[
Q_{t+1\mid t}^{\star}
=
\mathcal L(X_{t+1}\mid\mathcal F_t).
\]

## 7. 精确候选方向

最终候选：

> 对单条潜在状态时间序列的下一期预测分布，构造 label-invariant（标签不变）、predictive-identifiability-adaptive（预测可识别性自适应）、non-vacuous（非真空）且具有统计覆盖保证的 Wasserstein 集合，并用于分布鲁棒决策。

核心直觉：

\[
\text{参数难识别}
\not\Rightarrow
\text{预测分布难识别}.
\]

当两个状态趋于合并时，完整 HMM 参数可能非正则，但预测分布可能稳定。置信集应适应预测难度，而不是参数坐标难度。

## 8. 新的淘汰条件

- 若 honest coverage 与 adaptive diameter 一般不可能，则转向不可能性定理；
- 若结果只是 HMM filter bound + Wasserstein inequality，则淘汰强理论主张；
- 若半径在状态合并时爆炸而 pooled predictive law 稳定，则方法失败；
- 若简单 global model 同时更小、更准，则自适应方法没有价值；
- 若只能在状态完全可识别时成立，则未解决核心问题。

## 9. 过程方法论

此案例体现的通用模式：

```text
工程问题
→ 明确真实目标
→ 阅读高质量论文学习问题构造方式
→ 生成多个候选
→ 用文献淘汰组合创新
→ 重新定义研究对象
→ 检查边界与不可能性
→ 形成最小可证明问题
→ 设置 Gate、导师和长期计划
```

最重要的不是最终题目，而是每轮根据用户回答、文献证据和数学反例主动降低错误主张、提高问题精度。
