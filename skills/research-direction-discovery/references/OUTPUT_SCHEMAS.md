# Output and State Templates

## 1. Standard Round

```markdown
## Current Conclusion

## What Was Newly Learned from the User’s Answer

## Changes in Research State

## Evidence and Mathematical Status

## Current Greatest Risk

## Next Action / Single Highest-Value Question
```

## 2. Gate Review

```markdown
# Gate N Review

## Decision
PASS / CONDITIONAL PASS / FAIL / PIVOT REQUIRED

## Evidence

## Mathematical Status

## Assumptions

## Candidate Comparison

## Failure Modes

## Kill Conditions

## Required Artifacts

## Next Gate
```

## 3. Candidate Card

```yaml
candidate_id:
title:
one_sentence_problem:
primary_contribution:
paper_identity:
closest_work:
exact_difference:
importance:
novelty_status:
minimal_model:
minimal_test:
data:
compute:
advisor_fit:
key_assumptions:
kill_conditions:
pivot:
current_gate:
```

## 4. Formal Problem Card

```markdown
[D] Observable data
[D] Latent structure
[D] Information set
[D] Target functional
[D] Loss / risk
[A] Assumptions
[K] Closest known result
[GAP] Exact missing result
[T] Target theorem or claim
[L] Required lemmas
[C] Empirical hypotheses
[KILL] Counterexample / impossibility risk
[E] Required evidence
```

## 5. Research State

See `assets/research-state-template.md` for details.

## 6. Literature Matrix

See `assets/literature-matrix.csv` for details.

## 7. Question Ledger

Each question must record “why it matters” and “what the answer changes”; see `assets/question-ledger.csv`.

## 8. Decision Log

Each upgrade, downgrade, elimination, or pivot of a direction must record the date, evidence, and impact; see `assets/decision-log-template.md`.
