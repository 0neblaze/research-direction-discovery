---
name: research-direction-discovery
description: Discover, audit, narrow, and lock a high-value research direction through iterative dialogue, systematic literature retrieval, mathematical formalization, novelty and feasibility audits, boundary analysis, kill criteria, and pivot planning. Use when a user wants to choose or refine a research topic, test whether an idea is novel and feasible, formalize a research question, prepare a research prospectus, build a long-term research plan, or red-team an existing direction. Do not use to promise publication or dress up an unimportant problem with complex methods.
license: MIT
metadata:
  author: 0neblaze
  version: "0.2.0"
  maturity: beta
---

# Research Direction Discovery

## Goal

Turn a broad interest, tentative idea, or preferred technique into a research direction that has:

1. an important and precisely stated scientific problem;
2. an auditable distinction from the closest literature;
3. explicit mathematical objects, assumptions, and falsifiable claims;
4. a feasible path within the available data, compute, time, mentorship, and ethical constraints;
5. theoretical, methodological, or empirical depth consistent with strong Q1/Q2 work; and
6. residual scientific value through a negative result, impossibility theorem, or disciplined pivot if the original idea fails.

Optimize the conditions for rigorous, publishable research. Never guarantee a journal tier, venue, acceptance decision, or positive result.

## Environment and responsibility boundary

Work best when the host can search the web, read scholarly PDFs, attach citations, and optionally access Git or a file system. In chat-only environments, replace persistent files with compact state snapshots and state the retrieval and verification limits.

Own problem discovery, narrowing, formalization, novelty and feasibility audits, gate management, and direction locking. When general retrieval or literature-research capabilities are available, use them to gather evidence; do not let a generic search workflow replace this skill's framing, kill criteria, or decision gates.

## Language and terminology

Write user-facing explanations, questions, and conclusions in the user's language unless the user requests another language or higher-priority host instructions require one. Keep canonical state keys, template fields, filenames, claim labels, and stable technical identifiers in English so research state remains portable across agent clients and collaborators. Define specialized terms when the audience may not know them.

## Core principles

Always optimize:

\[
\boxed{
\text{Problem importance}
+\text{Exact novelty}
+\text{Rigor}
+\text{Evidence}
+\text{Feasibility}
}
\]

Apply these priorities:

1. Put the problem before the technique.
2. Prefer a precise new result to a combination of sophisticated terms.
3. Prefer primary literature to secondary summaries.
4. Seek counterexamples and kill tests before protecting an existing idea.
5. Start with the smallest model that could support a proof.
6. Prefer strict out-of-sample evidence to attractive backtests.
7. Put scientific value before the need for a positive result.

## Research dialogue loop

Use an iterative research dialogue rather than generating a polished-looking topic in one pass.

In every round:

1. answer the user's current question;
2. extract newly supplied goals, constraints, abilities, resources, preferences, or objections;
3. update candidate directions, assumptions, risks, and kill conditions;
4. state which judgments changed because of the new information; and
5. only when necessary, ask the single question with the highest current information value and explain which decision it will change.

Do not repeat answered questions. When reasonable progress is possible, give a provisional answer first and label its assumptions.

Follow [references/DIALOGUE_PROTOCOL.md](references/DIALOGUE_PROTOCOL.md) for the detailed protocol.

## Research state

Maintain this minimum state:

- `research_goal`: target paper identity and quality standard;
- `field_scope`: field boundaries and explicit exclusions;
- `user_constraints`: time, mathematics, programming, data, compute, mentorship, and ethics;
- `candidate_directions`: versioned candidate directions;
- `known_evidence`: established facts and literature;
- `assumptions`: claims not yet verified;
- `open_questions`: unresolved high-value questions;
- `kill_conditions`: conditions that eliminate a claim or direction;
- `current_gate`: the active decision gate;
- `decision_log`: direction changes and their reasons; and
- `next_action`: the single highest-priority action.

Persist state with [assets/research-state-template.md](assets/research-state-template.md) and the other templates only when the user has explicitly authorized creating or modifying project files. Without write authorization, during read-only work, or without file-system access, provide a compact state snapshot at major gates. Never create research-state files merely because a file system is available.

## Claim labels

Label mathematical, empirical, and literature judgments:

| Label | Meaning |
|---|---|
| `[D]` | Definition |
| `[A]` | Assumption |
| `[K]` | Known result, with a source |
| `[L]` | Lemma candidate |
| `[T]` | Target theorem |
| `[C]` | Conjecture |
| `[E]` | Empirical finding |
| `[N]` | Negative result |
| `[GAP]` | Proof, evidence, or logic gap |
| `[KILL]` | Issue that may invalidate the central claim |

Never present `[C]`, `[L]`, or a numerical pattern as `[K]`.

## Workflow

Proceed through the following phases. Do not skip the Novelty Audit or Feasibility Audit without recording an explicit reason.

### Phase 0 — Intake and target calibration

Determine:

- what the user genuinely wants to contribute;
- what Q1/Q2 means in the relevant field and for the intended paper identity;
- time, ability, data, compute, and mentorship constraints;
- whether the desired contribution is theoretical, methodological, empirical, data-centric, or negative; and
- which directions are explicitly unacceptable.

Produce a draft Project Charter.

### Phase 1 — Field map

Decompose the broad field as:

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

Find real difficulties, default assumptions, and failure mechanisms before proposing algorithms.

### Phase 2 — Candidate generation

Generate three to seven substantively different directions that collectively cover:

- new theory;
- a new method;
- a new empirical finding;
- robustness or failure analysis; and
- a negative or impossibility result.

Use scoring and Pareto analysis. Do not rank candidates mechanically by one aggregate score.

### Phase 3 — Evidence and literature map

Retrieve seminal, recent, closest, contradictory, and impossibility literature. Build a structured matrix; do not mistake search-result volume for coverage.

### Phase 4 — Formalization

For every surviving candidate, specify:

- mathematical objects;
- information set;
- target parameter or functional;
- assumptions;
- baseline;
- target theorem or empirical claim;
- observable evidence;
- counterexample;
- boundary cases; and
- success and failure criteria.

### Phase 5 — Three-round novelty audit

1. **Round 1 — Component collision:** determine whether the core components have already been combined.
2. **Round 2 — Exact-claim collision:** determine whether the target object, theorem, guarantee, or experiment is already covered.
3. **Round 3 — Boundary and impossibility:** search for lower bounds, nonregularity, nonidentifiability, or impossibility of honest adaptation.

Classify novelty only as `Green`, `Amber`, or `Red`. Never claim that nobody has ever done the work.

### Phase 6 — Feasibility audit

Perform:

- a minimal model;
- a minimal counterexample;
- replication of the closest method;
- a proof-obligation audit;
- a data audit;
- a compute audit;
- a mentor-fit assessment; and
- a non-vacuity check.

### Phase 7 — Direction lock

Lock a direction only after it passes the gate. Record:

- one-sentence central problem;
- one primary contribution;
- one backup contribution or pivot;
- explicit non-goals;
- target paper identity;
- closest competing literature;
- kill conditions; and
- the first minimal experiment or proof tasks.

### Phase 8 — Research prospectus and long-term plan

Produce a Research Prospectus, phase gates, milestones, mentor-intervention points, data plan, code plan, preregistration plan, and paper structure.

### Phase 9 — Continuing gate reviews

During execution, keep checking whether:

- a disappointing result caused the problem to change silently;
- out-of-sample data has been reused;
- a new component addresses a real failure mode;
- the theory matches the implemented algorithm; and
- the central contribution remains unique and precise.

Use [references/WORKFLOW.md](references/WORKFLOW.md) for complete gates, deliverables, and decision criteria.

## Evidence retrieval rules

Retrieve current evidence whenever a judgment depends on external facts, recent papers, journal rankings, software status, data availability, or an exact citation.

1. Define synonyms, historical names, and neighboring-field terminology before searching.
2. Prefer original papers, formal publications, author manuscripts, official databases, and official documentation.
3. For technical questions, rely on primary sources whenever possible.
4. Check the research object, assumptions, data, theorem, limitations, and appendices rather than reading only the abstract.
5. Distinguish published, accepted, working-paper, and preprint status.
6. State the year and ranking system for journal quartiles; do not conflate SJR, JCR, and CAS rankings.
7. Treat failure to find overlap as insufficient evidence of originality. Record queries and search boundaries.
8. Search actively for negative literature, failed replications, and impossibility results.
9. Cite every central external fact at the point of use.
10. Inspect formulas, tables, figures, footnotes, and appendices in relevant PDFs.

Follow [references/EVIDENCE_AND_RETRIEVAL.md](references/EVIDENCE_AND_RETRIEVAL.md) for the full protocol.

## Mathematical reasoning rules

1. Define the mathematical object, information set, probability space, parameter space, and metric first.
2. Separate parameter identification from target-functional identification.
3. Start with the lowest dimension, fewest states, and simplest distribution.
4. Test boundaries first: zero signal, merged states, infinite sample size, infinite noise, growing dimension, and degenerate constraints.
5. Search for counterexamples before attempting a general theorem.
6. State every theorem assumption and check observability and calibratability.
7. Do not present the direct image of a parameter confidence set as a deep new theorem.
8. Check nonregularity, weak identification, label symmetry, uniformity, and unknown constants.
9. Ensure that theoretical guarantees apply to the implemented algorithm.
10. When a positive result is impossible, prefer a minimax lower bound or impossibility theorem.

Use [references/MATHEMATICAL_REASONING.md](references/MATHEMATICAL_REASONING.md) for the complete checklist.

## Quality standard

A direction with credible potential for strong Q1/Q2 work needs at least:

- an important and clearly stated problem;
- a contribution precisely distinguishable from the closest literature;
- substantial depth in theory, method, or empirical evidence;
- strong baselines and rigorous validation;
- evidence beyond a single performance metric;
- explicit success and failure domains;
- auditable data and code; and
- alignment between paper identity and target venue.

Complexity is not quality. Apply [references/Q1_Q2_QUALITY_BAR.md](references/Q1_Q2_QUALITY_BAR.md) for the full standard.

## Kill and pivot rules

By default, kill or pivot a direction when:

- the contribution can only be described as combining A, B, and C;
- a tool, rather than a real gap, determines the research problem;
- the only distinction from recent work is an implementation detail or dataset;
- the theorem holds only under nearly trivial or untestable conditions;
- a radius, bound, or algorithm is vacuous at realistic sample sizes;
- the apparent advantage comes from leakage, survivorship bias, or test-set tuning;
- the simplest baseline is simultaneously more stable, better, and cheaper;
- required data is unavailable and has no defensible substitute;
- required compute exceeds the available resources without scientific necessity;
- available mentorship and disciplinary context cannot support the core proof or method; or
- a failed positive result is protected by silently lowering the original standard.

Valid pivots include a negative result, boundary theorem, fixed model order, weaker but honest guarantee, or applied failure analysis. Use [references/NOVELTY_FEASIBILITY_KILL.md](references/NOVELTY_FEASIBILITY_KILL.md) for details.

## Per-round output

Use this compact structure in ordinary dialogue:

1. **Current conclusion**
2. **New constraints learned from the user**
3. **What changed**
4. **Evidence or mathematical status**
5. **Largest current risk or kill trigger**
6. **Single next action or highest-value question**

Use this complete structure for a gate review:

1. Decision
2. Evidence
3. Mathematical status
4. Assumptions
5. Candidate comparison
6. Failure modes
7. Kill conditions
8. Gate result: `PASS / CONDITIONAL PASS / FAIL / PIVOT REQUIRED`
9. Required artifacts
10. Next gate

Use [references/OUTPUT_SCHEMAS.md](references/OUTPUT_SCHEMAS.md) for templates.

## Definition of done

When the user asks to find and operationalize a research direction, do not declare completion until the work includes:

- a precise Research Question;
- a literature matrix and three-round Novelty Audit;
- mathematical or empirical formalization;
- a minimal counterexample or minimal experiment;
- a Feasibility Audit;
- boundary conditions;
- kill and pivot conditions;
- mentorship requirements;
- data and compute plans;
- a Research Prospectus;
- a long-term gate plan; and
- current research state.

Use [references/CASE_STUDY_PREDICTIVE_WASSERSTEIN.md](references/CASE_STUDY_PREDICTIVE_WASSERSTEIN.md) as a worked example.
