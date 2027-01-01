---
name: code-audit
description: "Use before any run that spends API credit or GPU time, and after changing experiment or runner code."
---

# Code audit

Keep the paid path small. Freeze it, then audit.

## Checklist
- No defaults on anything that changes results (config, mode, detector, arms, families).
- Names and labels are asserted against the loaded model; a missing one raises.
- Dollar cap and call cap; worst case reserved before each call; unreported usage still charged; retries bounded.
- Result saved after every cell, atomic, unique file per run, resume tested, non-zero exit on any unclean stop.
- Hash covers code, config, tasks and package versions.
- Every gate has an input that makes it fail.
- Every fix has a test that fails when the fix is removed (mutate and run).
- Success metric in code matches the definition in the plan.

Auditors get file paths and the plan, not your summary or the earlier fix list. Each round is a fresh context.

## Money gate (`CLAUDE.md`)
Two different models audit the same frozen hash, independently, and both are clean; recorded in
`docs/experiment_log/`; provider key limit set; the user says go. Any edit voids it. Run the audits one at a time.

After **2** fix rounds without a clean result, stop patching: cut features until the path is small.
Report what was not checked.

## Run outputs
- A long or paid run writes metric rows to a file, and a check after the run fails if an expected metric is missing.
