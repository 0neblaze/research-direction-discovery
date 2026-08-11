# Detailed Workflow and Gates

## Contents

- [Gate 0 — Project Charter](#gate-0--project-charter)
- [Gate 1 — Field and Problem Map](#gate-1--field-and-problem-map)
- [Gate 2 — Candidate Shortlist](#gate-2--candidate-shortlist)
- [Gate 3 — Literature Map](#gate-3--literature-map)
- [Gate 4 — Formal Research Question](#gate-4--formal-research-question)
- [Gate 5 — Three-round Novelty Audit](#gate-5--three-round-novelty-audit)
- [Gate 6 — Feasibility Audit](#gate-6--feasibility-audit)
- [Gate 7 — Direction Lock](#gate-7--direction-lock)
- [Gate 8 — Research Prospectus](#gate-8--research-prospectus)
- [Gate 9 — Execution Freeze](#gate-9--execution-freeze)
- [Gate 10 — Manuscript Red Team](#gate-10--manuscript-red-team)

## Gate 0 — Project Charter

### Inputs

Broad interests, user background, goals, resources, and constraints.

### Deliverables

- One-sentence project description;
- Target paper identity;
- Quality standard;
- Non-goals;
- User constraints;
- Potential advisor profiles;
- Initial risks.

### Pass Criteria

The problem scope is broad enough for literature retrieval without being prematurely locked to a specific technique.

## Gate 1 — Field and Problem Map

### Task

Build a five-dimensional map covering objects, failure modes, methods, evidence environments, and applications.

### Deliverables

- Domain tree;
- 10–20 default assumptions;
- 5–10 known failure modes;
- 3–7 candidate directions.

### Failure Signal

Candidates differ only by swapping algorithms on the same model.

## Gate 2 — Candidate Shortlist

### Task

Score candidate directions and compare them on the Pareto frontier.

### Deliverables

- Candidate matrix;
- One-sentence contribution for each candidate;
- Main risks;
- Minimal validation task.

### Pass Criteria

At least two candidates are not completely dominated by another on novelty, importance, and feasibility.

## Gate 3 — Literature Map

### Task

Retrieve seminal and recent work, the closest competing work, contradictory findings, and impossibility results.

### Deliverables

- Literature matrix;
- Glossary;
- Citation network;
- List of recent competitors;
- Preliminary Green/Amber/Red assessment.

### Pass Criteria

Be able to explain accurately what the most recent work does, rather than merely listing titles.

## Gate 4 — Formal Research Question

### Deliverables

- `[D]` Object;
- `[A]` Assumptions;
- `[K]` Known results;
- `[T]` Target result;
- Baseline;
- Observable evaluation;
- Counterexamples and boundaries;
- Failure conditions.

### Pass Criteria

The question can be proved, refuted, or experimentally falsified.

## Gate 5 — Three-round Novelty Audit

### Deliverables

- Component-collision table;
- Exact-claim-collision table;
- Boundary/impossibility map;
- Remaining gap;
- `GO / AMBER / RED / PIVOT`.

### Pass Criteria

The remaining gap affects a scientific conclusion rather than an implementation detail.

## Gate 6 — Feasibility Audit

### Task

- Reproduce recent methods;
- Build a minimal model;
- Construct a minimal counterexample;
- Formulate a candidate lemma;
- Audit data, compute, and advisors.

### Pass Criteria

Observe or prove at least one nontrivial phenomenon, with a next verifiable task.

## Gate 7 — Direction Lock

### Deliverables

- Final Research Question;
- Main contribution;
- Fallback Pivot;
- Boundaries;
- Kill conditions;
- First-phase task.

### Pass Criteria

The research narrative must have exactly one central sentence.

## Gate 8 — Research Prospectus

### Deliverables

- 2–5-page prospectus;
- Literature and gap;
- Model;
- Candidate results;
- Minimal experiment;
- Timeline;
- Advisor requirements;
- Data and engineering plan.

## Gate 9 — Execution Freeze

Freeze the following before formal testing:

- Problem;
- Method family;
- Metrics;
- Baselines;
- Data split;
- Cost or error model;
- Change rules.

## Gate 10 — Manuscript Red Team

### Checks

- Whether novelty still holds;
- Whether the theorem and code agree;
- Whether all claims have evidence;
- Whether negative results are disclosed;
- Whether the journal identity matches;
- Whether a reproducibility checklist is present.
