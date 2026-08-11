# Mathematical Reasoning and Formalization Protocol

## Contents

- [1. Start with the Object](#1-start-with-the-object)
- [2. Standard Form](#2-standard-form)
- [3. Separate Parameters from Targets](#3-separate-parameters-from-targets)
- [4. Minimal Model Principle](#4-minimal-model-principle)
- [5. Boundary Checks](#5-boundary-checks)
- [6. Proof Obligations](#6-proof-obligations)
- [7. Counterexamples First](#7-counterexamples-first)
- [8. Honest Adaptation](#8-honest-adaptation)
- [9. Numerical Phenomena and Theorems](#9-numerical-phenomena-and-theorems)
- [10. Close the Loop at the Decision Layer](#10-close-the-loop-at-the-decision-layer)
- [11. Shareable Reasoning Records](#11-shareable-reasoning-records)

## 1. Start with the Object

For every candidate problem, specify:

- probability space;
- observables;
- latent variables;
- information set;
- parameter space;
- target functional;
- loss / risk;
- metric / topology;
- estimator or decision rule.

## 2. Standard Form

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

## 3. Separate Parameters from Targets

Do not assume that non-identifiability of the full parameter implies non-identifiability of the target. Study the mapping:

\[
\theta \mapsto \psi(\theta)
\]

What is actually needed is stability, identification, and inference for the target \(\psi(\theta)\), not for every parameter coordinate.

Check:

- label symmetry;
- nuisance parameters;
- quotient space;
- prediction-equivalent parameters;
- decision-equivalent distributions.

## 4. Minimal Model Principle

Increase complexity in the following order:

1. scalar;
2. two states / two groups;
3. homoscedastic or linear structure;
4. fixed model order;
5. fixed time point;
6. low-dimensional;
7. fully parameterized.

Only after the basic phenomenon and minimal theorem hold should you add dimensionality, nonparametric structure, temporal consistency, or multistage decisions.

## 5. Boundary Checks

Check at least:

- the signal tending to 0;
- two states or components merging;
- the variance tending to 0 or infinity;
- the sample size tending to infinity;
- the dimension growing with the sample size;
- the probability of a rare state tending to 0;
- the transition matrix approaching non-ergodicity;
- the constraint set degenerating;
- transaction costs tending to 0 or becoming large;
- model misspecification.

## 6. Proof Obligations

For every target theorem, list:

1. the exact quantifiers in the conclusion;
2. what randomness the probability is over;
3. whether the result is pointwise or uniform;
4. whether constants are known or unknown;
5. whether assumptions are verifiable or can be calibrated;
6. whether the result corresponds exactly to the algorithm output;
7. whether the convergence rate is non-vacuous;
8. whether the result explodes near the boundary;
9. whether it is merely a direct corollary of an existing theorem;
10. whether a matching lower bound exists.

## 7. Counterexamples First

For every claim, first construct the simplest counterexample:

- the same observed distribution with different parameters;
- large parameter differences with the same target;
- perfect in-sample performance but out-of-sample failure;
- high coverage but an infinitely large set;
- a complex model dominated by a simple model;
- spurious differences caused by label permutation.

## 8. Honest Adaptation

When seeking both uniform coverage and adaptive diameter, actively search for impossibility results. If this is impossible in general:

- prove a lower bound;
- impose minimum separation;
- impose self-similarity;
- restrict the parameter class;
- accept weaker coverage;
- or switch to a local / pointwise result.

## 9. Numerical Phenomena and Theorems

Numerical simulations can:

- reveal phenomena;
- rule out false conjectures;
- verify rates;
- locate boundaries.

However, they cannot prove general coverage, optimality, or consistency. Mark experimental findings with `[E]` and target theory with `[T]`.

## 10. Close the Loop at the Decision Layer

After a statistical object enters optimization, check:

\[
\text{estimation error}
\rightarrow
\text{uncertainty set}
\rightarrow
\text{robust objective}
\rightarrow
\text{true risk / regret}.
\]

Ideally, the result should include risk control or a regret bound, not merely improved backtest metrics.

## 11. Shareable Reasoning Records

There is no need to output hidden reasoning. Output auditable content:

- assumptions used;
- key derivations;
- counterexamples;
- proof obligations;
- gaps;
- why the current conclusion holds or does not hold.
