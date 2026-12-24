---
name: research-pipeline
description: "Use at the start of any research session in a project, and before moving to a new research stage (idea, novelty, kill-test, theory, experiment, code, spend, paper, review)."
---

# Research pipeline

Read `docs/STATUS.md` and `docs/LESSONS.md`. Say which stage we are in and what is needed to leave it.

If the project has no `docs/STATUS.md`, it does not use these gates: treat the table as a map from the task to its
skill, take the status from the project's `CLAUDE.md`, and do not create gate files unless the user asks.

| # | Stage | Skill | Leaves the stage when |
|---|---|---|---|
| 1 | Literature | `litcrawl` | funnel done, gap list with verified IDs |
| 2 | Idea | `idea-forge` | one idea with premise, ceiling and top 3 objections |
| 3 | Novelty | `novelty-check` | every claim component has a verdict; 5 closest papers read in full |
| 4 | Kill-test | `kill-test` | pre-written rule passed on a real model |
| 5 | Method and theory | `method-design`, `theory-check`, then `proof-check` | design, notation and statements fixed; each statement has a way to be false; no proof verdict is FALSE or GAP |
| 6 | Experiment design | `research-experiment-design` | pre-registered plan in `experiments/configs/` |
| 7 | Code and spend | `code-audit` | tests fail without their fixes; money gate met |
| 8 | Results | `research-rigor-audit` | every claim marked yes/partial/no from committed raw files |
| 9 | Paper | `research-paper-writing`, `tikz-figures` | no red TODOs left |
| 10 | Review | `hostile-review` | blockers fixed or stated as limitations |

## Two modes
- **Explore (stages 1-3): creativity leads.** Several ideas may run side by side. Gray, weak or half-formed is
  fine; wild ideas are wanted; cheap spikes on local open models are welcome and labeled throwaway. Verdicts are
  advice and a score, not a veto; the user chooses what to carry forward.
- **Commit (stage 4 onward): strict.** Once one idea is chosen for the kill-test, the gates below apply.
Honesty rules (real citations, no invented results) and the money gate apply in both.

## Gates

- Record each exit in `docs/STATUS.md`: stage, PASS / FAIL / OVERRIDE, evidence file, date.
- **In commit mode, do not start a stage while an earlier one lacks PASS or OVERRIDE.** Choosing an idea to
  carry to the kill-test is enough to pass stages 1-3 if their notes exist.
- A gray zone is FAIL. OVERRIDE needs the user's own words, quoted in the row. Never infer it.
- FAIL goes back a stage or drops the idea. Add a dropped idea to the dead directions in `docs/LESSONS.md`.
- If the claim changes, stages 3 onward reset.
- Overwrite `STATUS.md`; do not append history.

## Ralph loop (`ralph-loop` plugin)

Only for bounded work with a checklist: literature rounds, one fix-and-recheck cycle, citation checking.
Always set `--max-iterations` (3 for fix cycles, 5 for literature) and a completion promise that names the
checklist. It never decides a gate, changes a pre-written threshold, spends money or pushes.
If a fix cycle is not clean after its limit, stop: shrink the code or the claim.
