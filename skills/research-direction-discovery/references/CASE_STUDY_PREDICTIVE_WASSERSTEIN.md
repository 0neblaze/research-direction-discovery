# Case Study: From “Wanting to Learn Quantitative Finance” to a Precise Statistical–Optimization Research Question

This case study illustrates the Skill's exploration logic; it does not imply that the direction will ultimately succeed.

## Contents

- [1. Starting Point: Engineering Interests](#1-starting-point-engineering-interests)
- [2. From Strategy Papers to Validation Questions](#2-from-strategy-papers-to-validation-questions)
- [3. How the Literature Reframed the Question](#3-how-the-literature-reframed-the-question)
- [4. Initial Broad Candidate Direction](#4-initial-broad-candidate-direction)
- [5. First Narrowing](#5-first-narrowing)
- [6. Second Round: Raising the Level of Abstraction](#6-second-round-raising-the-level-of-abstraction)
- [7. Precise Candidate Direction](#7-precise-candidate-direction)
- [8. New Elimination Criteria](#8-new-elimination-criteria)
- [9. Process Methodology](#9-process-methodology)

## 1. Starting Point: Engineering Interests

The initial question was how to deploy a quantitative-research environment on a Mac. We first clarified:

```text
Data → Research → Backtesting → Risk → Paper Trading
```

and distinguished the Python technology stack from mature frameworks such as LEAN, Qlib, VeighNa, and VectorBT.

### User Constraints Identified

- No intention to trade with real capital;
- Wants to test strategies through paper trading;
- The goal gradually shifted toward writing a paper rather than pursuing profitability.

This step shifted the application objective from execution to research validation.

## 2. From Strategy Papers to Validation Questions

It became clear that:

> “Designing a strategy and making money in backtests” is generally insufficient for a high-quality paper.

The candidate questions therefore shifted toward:

- backtest overfitting;
- regime shift;
- robust portfolio optimization;
- decision-focused learning.

Key abstraction upgrade:

```text
Which strategy makes money?
→ Which validation method may incorrectly mistake noise for a valid strategy?
```

## 3. How the Literature Reframed the Question

After reviewing recent Q1/Q2 papers, we learned a common mode of reasoning in high-quality research: challenge the default arrows embedded in the workflow, for example:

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

This shifted the task from “searching for sophisticated algorithms” to “identifying hidden assumptions and failure mechanisms.”

## 4. Initial Broad Candidate Direction

An initial broad candidate was:

```text
Backtest validation
+ regime uncertainty
+ Wasserstein DRO
+ transaction costs
+ prospective paper trading
```

However, the first Novelty Audit found that multiple components and their combination had already been covered by prior work.

### Elimination Conclusions

- HMM + Wasserstein DRO: already studied;
- regime-specific ambiguity sets: already studied;
- transition uncertainty: already studied;
- multi-period + robust CVaR: already studied;
- context-dependent radius: extensively covered by recent work.

This demonstrates that a technical combination cannot by itself carry a claim of novelty.

## 5. First Narrowing

The residual gap was that existing theory is often developed under observed or accurately decoded regimes, whereas real-world states are latent.

The candidate question became:

> How can hidden-state estimation error, transition error, and within-state distributional error be incorporated into a predictive Wasserstein set?

However, the second-round audit pointed out that if one merely propagates an HMM parameter confidence set into predictive-distribution space, the result may be a direct combination of existing results.

## 6. Second Round: Raising the Level of Abstraction

Key conceptual corrections:

- state uncertainty does not equal epistemic distribution uncertainty;
- high posterior entropy need not enlarge the Wasserstein radius;
- a portfolio does not require true state labels, but rather the next-period predictive law.

Accordingly, the object of study shifted from:

\[
\widehat S_t \stackrel{?}{=} S_t
\]

to:

\[
Q_{t+1\mid t}^{\star}
=
\mathcal L(X_{t+1}\mid\mathcal F_t).
\]

## 7. Precise Candidate Direction

The final candidate was:

> For the one-step-ahead predictive distribution of a single time series with latent states, construct a label-invariant, predictive-identifiability-adaptive, non-vacuous Wasserstein set with statistical coverage guarantees, and use it for distributionally robust decision-making.

Core intuition:

\[
\text{Parameter non-identifiability}
\not\Rightarrow
\text{Non-identifiability of the predictive distribution}.
\]

When two states approach merging, the full HMM parameterization may become nonregular, while the predictive distribution can remain stable. The confidence set should adapt to predictive difficulty rather than to the difficulty of parameter coordinates.

## 8. New Elimination Criteria

- If honest coverage and adaptive diameter are generally impossible, pivot to an impossibility theorem;
- if the result is merely an HMM filter bound + Wasserstein inequality, discard strong theoretical claims;
- if the radius explodes when states merge while the pooled predictive law remains stable, the method fails;
- if a simple global model is simultaneously smaller and more accurate, the adaptive method has no value;
- if validity holds only when states are fully identifiable, the core problem remains unsolved.

## 9. Process Methodology

This case study illustrates the following general pattern:

```text
Engineering problem
→ Clarify the actual objective
→ Read high-quality papers to learn how research questions are constructed
→ Generate multiple candidates
→ Use the literature to rule out novelty claims based solely on technical combinations
→ Redefine the object of study
→ Check boundary cases and impossibility
→ Formulate the smallest provable problem
→ Set Gates, identify advisors, and establish a long-term plan
```

The most important outcome is not the final topic itself, but the process of systematically reducing unsupported claims and sharpening the question at each round in response to the user's answers, evidence from the literature, and mathematical counterexamples.
