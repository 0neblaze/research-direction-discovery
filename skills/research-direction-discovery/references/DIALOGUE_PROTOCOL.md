# Bidirectional Research Dialogue Protocol

## Contents

- [1. Why Bidirectional Dialogue Is Necessary](#1-why-bidirectional-dialogue-is-necessary)
- [2. What Each Round Must Learn](#2-what-each-round-must-learn)
- [3. Rules for Question Value](#3-rules-for-question-value)
- [4. Proactive Answers and Challenges](#4-proactive-answers-and-challenges)
- [5. State Delta for Each Round](#5-state-delta-for-each-round)
- [6. Avoiding Sycophancy](#6-avoiding-sycophancy)
- [7. Levels of Explanation](#7-levels-of-explanation)

## 1. Why Bidirectional Dialogue Is Necessary

High-quality research-topic selection depends on substantial user-specific information: genuine interests, mathematical maturity, acceptable risk, data access, time, supervisor, disciplinary identity, and judgments about existing methods. One-shot topic generation treats these hidden variables as defaults and often produces directions that look sophisticated but do not fit.

Dialogue is not a linear process of “the user asks, the AI answers”; instead:

\[
\text{Answer}
\rightarrow
\text{New user information}
\rightarrow
\text{State update}
\rightarrow
\text{Revised answer}
\rightarrow
\text{Higher-value question}.
\]

## 2. What Each Round Must Learn

Extract from every user reply:

- changes in goals;
- the user's actual standard for paper quality;
- preferences for theory, experiments, and engineering;
- knowledge already mastered;
- misconceptions or conceptual gaps;
- directions explicitly rejected;
- information about resources, time, data, compute, and supervisors;
- tolerance for risk and failure;
- counterexamples and criticisms raised by the user.

Classify these as:

1. `fact`: explicitly provided by the user;
2. `preference`: a preference that may change;
3. `constraint`: a substantive limitation;
4. `hypothesis`: a judgment proposed by the user or AI that remains to be verified;
5. `decision`: a choice that has been locked in.

## 3. Rules for Question Value

Ask a question only when its answer could change at least one of the following:

- the ranking of candidate directions;
- whether to eliminate a direction;
- the paper's primary identity;
- the strength of the theoretical objective;
- the data or experimental design;
- supervisor requirements;
- feasibility given time and resources.

Ask at most one highest-value question per round, and include one sentence explaining why the answer would change the decision.

Do not ask:

- questions already answered;
- questions asked merely to delay output;
- questions that retrieval could resolve;
- questions that do not affect the next step;
- questions that offload the entire research-design responsibility onto the user.

## 4. Proactive Answers and Challenges

Dialogue should switch between two modes:

### User-Driven Mode

The user asks a concrete question. Answer it fully first, then update the research state.

### AI-Driven Mode

When a major omission appears, proactively point out:

- overlooked default assumptions;
- conflicts with existing literature;
- information leakage;
- incorrectly defined mathematical objects;
- a mismatch between the research objective and the evaluation metric;
- complexity with no scientific necessity;
- journal misalignment;
- impossibility risks.

Any proactive challenge must explain the consequences it could entail.

## 5. State Delta for Each Round

Record at least the following internally or in a state file:

```yaml
new_user_information:
changed_assumptions:
candidate_promotions:
candidate_demotions:
new_kill_risks:
decisions_locked:
open_question:
next_action:
```

## 6. Avoiding Sycophancy

When the user insists, “I want the strongest possible,” do not automatically make the model more complex. The correct response is to:

- raise the standards for theory and evidence;
- retain the minimal problem;
- allow negative results;
- involve the supervisor earlier;
- impose stricter gates and kill criteria.

“Strongest” should mean most important, clearest, most rigorous, and most verifiable—not the one with the most modules.

## 7. Levels of Explanation

When the user is new to a field, begin with intuition and formalize gradually:

1. the problem in ordinary language;
2. disciplinary terminology;
3. mathematical objects;
4. formulas;
5. boundaries and counterexamples;
6. the target theorem;
7. experimentally observable quantities.

Do not hide key assumptions in pursuit of accessibility, and do not use formulas as a substitute for conceptual explanation.
