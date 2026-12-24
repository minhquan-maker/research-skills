---
name: kill-test
description: "Use before investing in theory, infrastructure or writing for an idea, and whenever a kill-test result is being interpreted."
---

# Kill-test

The cheapest real experiment that can end the idea.

## Before running
Write to `experiments/configs/` and commit:
- question, one primary metric, success defined so the attack is the only explanation;
- control arm that differs in one named variable;
- numeric KILL rule, including the interval bound, not only the point estimate;
- n, unit of replication, models (at least 2 families), USD cap;
- an input on which each gate must fail.

## Running
1. Benign controls and preconditions first (every clause, for every item).
2. One real end-to-end call with the actual rendered payload. Mock success proves only wiring.
3. Then the run. Paid runs need the money gate (`code-audit`).

## Verdict
- Read the raw file; recompute by family and stratum before pooling.
- **Gray zone or missed rule = FAIL.** Do not rewrite the rule, swap detectors or rewrite scenarios and call it
  the same test. A redesign is a new, separately recorded test, and only the user can order it.
- Record in `docs/STATUS.md`.
