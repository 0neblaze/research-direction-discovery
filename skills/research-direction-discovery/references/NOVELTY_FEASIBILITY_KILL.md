# Novelty, Feasibility, Kill Criteria, and Pivots

## Contents

- [1. Three-round Novelty Audit](#1-three-round-novelty-audit)
- [2. Novelty Rating](#2-novelty-rating)
- [3. Candidate Direction Scoring](#3-candidate-direction-scoring)
- [4. General Kill Criteria](#4-general-kill-criteria)
- [5. Gate Decisions](#5-gate-decisions)
- [6. Sound Pivots](#6-sound-pivots)
- [7. Stop-Loss (Research Stop-Loss)](#7-stop-loss-research-stop-loss)

## 1. Three-round Novelty Audit

### Round 1 — Component Collision

Check whether the core object, method, and application have already been combined directly. If that combination is already covered, it cannot be claimed as a contribution merely because it is a “first combination.”

### Round 2 — Claim Collision

Compare:

- The same target;
- The same data structure;
- The same guarantee;
- The same boundary;
- The same decision consequence;
- The same experimental mechanism.

Merely changing the data, solver, model architecture, or terminology is usually insufficient.

### Round 3 — Boundary and Impossibility

Look for:

- Minimax lower bound;
- Non-identifiability;
- Singular model;
- Impossibility of honest adaptation;
- No-free-lunch;
- Invalid inference under dependence;
- Model-selection uncertainty.

## 2. Novelty Rating

- `Green`: No direct overlap was found; the difference corresponds to an important claim; and a proof or experimental route exists.
- `Amber`: A gap may exist, but the proposal is highly similar to an existing framework or its theory remains unclear.
- `Red`: The core claim is already covered, only engineering differences remain, or the result is generally impossible with no valuable pivot.

## 3. Candidate Direction Scoring

Recommended default weights; adjust them by discipline as needed:

| Dimension | Weight |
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

Use the total score only for organization. Make the final selection using the Pareto frontier so that one dimension cannot mask a fatal weakness.

## 4. General Kill Criteria

### Problem-level

- The problem is unimportant or has only a very narrow tooling value;
- The evaluation metric does not represent the actual objective;
- The problem is unfalsifiable;
- Any outcome can be interpreted as success.

### Novelty-level

- It is merely A+B+C;
- Recent work has already established the same conclusion;
- Only the dataset or model name changes;
- It relies on the unverified claim that “no one has done it.”

### Theory-level

- The conclusion holds only under assumptions that cannot be observed or calibrated;
- The bound is vacuous at realistic sample sizes;
- The target quantity must remain strictly separated from the most meaningful boundary;
- The main theorem is a trivial set inclusion or a direct concatenation of existing results;
- The theoretical object differs from the code implementation.

### Evidence-level

- It works only on the training set or on a test set inspected repeatedly;
- Baselines are weak;
- Results depend on very few parameter settings or random seeds;
- Missing data, survivorship bias, or look-ahead information is present;
- Only a single performance metric improves.

### Feasibility-level

- Gaps in data, equipment, time, or supervision cannot be filled;
- The first verifiable result requires too much preparatory work;
- Reproducing the core baseline is no longer feasible;
- The computational scale is driven by unnecessary complexity.

## 5. Gate Decisions

- `PASS`: Evidence is sufficient to enter the next stage;
- `CONDITIONAL PASS`: Proceed, but resolve the specified risk within a defined time limit;
- `FAIL`: The core claim cannot be pursued;
- `PIVOT REQUIRED`: The original claim has failed, but a valuable pivot exists.

## 6. Sound Pivots

1. Positive result → an impossibility result or lower bound;
2. Adaptive result → an honest guarantee at a fixed model order;
3. General theory → near-optimal theory under explicit separation conditions;
4. Theoretical breakthrough → a paper on failure mechanisms and rigorous applications;
5. High-dimensional model → low-dimensional factors or decision-aware projections;
6. New algorithm → a systematic study of undercoverage or instability in recent methods.

A pivot must change the formal claim; do not continue to package a weaker result under the old title.

## 7. Stop-Loss (Research Stop-Loss)

Set the following in advance for high-risk problems:

- Literature-search cutoff gate;
- Minimal-counterexample cutoff gate;
- Reproduction cutoff gate;
- Candidate-lemma cutoff gate;
- Data-availability cutoff gate.

If a gate is exceeded without substantive progress, conduct a red-team review instead of adding models indefinitely.
