# Information Retrieval and Evidence Protocol

## Contents

- [1. Source Hierarchy](#1-source-hierarchy)
- [2. Decompose Concepts Before Searching](#2-decompose-concepts-before-searching)
- [3. Five Literature Categories to Always Check](#3-five-literature-categories-to-always-check)
- [4. Snowballing](#4-snowballing)
- [5. Paper Reading Table](#5-paper-reading-table)
- [6. PDF Audit](#6-pdf-audit)
- [7. Journal Quartiles](#7-journal-quartiles)
- [8. Negative Search](#8-negative-search)
- [9. Boundaries for Novelty Claims](#9-boundaries-for-novelty-claims)
- [10. Evidence Ledger](#10-evidence-ledger)

## 1. Source Hierarchy

Prioritize the following by task relevance:

1. formal journal and conference papers;
2. official versions from authors or institutions;
3. official preprints;
4. official data, standards, and documentation;
5. systematic reviews and high-quality reviews;
6. secondary reporting, used only to discover leads and not to support key technical conclusions.

For technical questions, rely on primary sources whenever possible.

## 2. Decompose Concepts Before Searching

For each core concept, build:

- exact terminology;
- historical names;
- terms used in adjacent disciplines;
- synonymous formulations;
- the target object;
- the type of guarantee;
- failure or boundary keywords.

Example template:

```text
[target object]
AND [method]
AND [guarantee]
AND [setting]
AND [boundary / failure]
```

## 3. Five Literature Categories to Always Check

1. **Seminal**: where the problem originated;
2. **Recent**: developments from the past 3–6 years;
3. **Closest**: work closest to the target object, theorem, and setting;
4. **Contradictory**: opposing conclusions, failed replications, or criticized methods;
5. **Boundary / Impossibility**: lower bounds, non-identifiability, non-regularity, and impossibility results.

## 4. Snowballing

For the closest papers, perform:

- backward search: references;
- forward search: subsequent citations;
- author search: the authors' later work;
- terminology search: new terms introduced by the paper;
- theorem search: theorem names and types of guarantees;
- appendix search: restrictions, proofs, and failure scenarios.

## 5. Paper Reading Table

For each paper, extract at least:

| Field | Requirement |
|---|---|
| Citation | Authors, year, version, status |
| Problem | Exact problem |
| Target | Estimand or optimization target |
| Assumptions | Core assumptions |
| Method | Method, not merely the model name |
| Guarantee | Theorem, coverage, convergence, regret, or none |
| Data | Data source, time span, and frequency |
| Evaluation | Baselines and metrics |
| Limitations | Limitations acknowledged by the authors and found in the audit |
| Exact overlap | Overlap with the candidate direction |
| Residual gap | Remaining gap |
| Kill risk | Whether it eliminates any claim |

## 6. PDF Audit

Do not read only the abstract. At minimum, inspect:

- definitions and notation;
- the complete assumptions of the main theorems;
- prior results on which the proofs rely;
- limitations in the appendix;
- whether tables and figures support the conclusions in the main text;
- data splits and future-information leakage;
- code or supplementary materials;
- whether “future work” has actually been addressed by later papers.

## 7. Journal Quartiles

Any Q1/Q2 assessment must specify:

- the year;
- the classification framework: JCR, SJR/Scopus, or the Chinese Academy of Sciences;
- the subject category;
- do not treat a single classification as permanent;
- do not substitute journal quartile for paper-quality analysis.

## 8. Negative Search

Actively use:

- failure;
- limitation;
- impossibility;
- lower bound;
- non-identifiability;
- weak identification;
- singularity;
- counterexample;
- no free lunch;
- replication;
- data leakage;
- overfitting;
- invalid bootstrap;
- non-uniformity.

## 9. Boundaries for Novelty Claims

Permissible wording:

> Within the databases, keywords, time range, and literature chains searched, no direct work was found that simultaneously satisfies X, Y, and Z.

Do not write:

> This is the first work worldwide; no one has ever done it.

Such a claim is permissible only if verifiable formal evidence exists—and in general, no such proof exists.

## 10. Evidence Ledger

Record every important claim:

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

Search failures must also record the query and its deficiencies, so that “not found” is not miswritten as “does not exist.”
