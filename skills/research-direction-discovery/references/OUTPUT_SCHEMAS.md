# 输出与状态模板

## 1. 普通轮次

```markdown
## 当前结论

## 从用户回答中新学到的内容

## 研究状态变化

## 证据与数学状态

## 当前最大风险

## 下一动作 / 唯一高价值问题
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

详见 `assets/research-state-template.md`。

## 6. Literature Matrix

详见 `assets/literature-matrix.csv`。

## 7. Question Ledger

问题必须记录“为何重要”和“答案改变了什么”，见 `assets/question-ledger.csv`。

## 8. Decision Log

每次方向升级、降级、淘汰或转向都必须记录日期、证据和影响，见 `assets/decision-log-template.md`。
