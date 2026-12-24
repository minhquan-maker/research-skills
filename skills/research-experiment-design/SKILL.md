---
name: research-experiment-design
description: "Use when planning an experiment or a new run config, before any results exist."
---

# Experiment design

Adapted from `experimental-design` in K-Dense-AI/scientific-agent-skills (MIT).

## Decide in order
1. **Question and unit of replication.** Items run against one model checkpoint are repeated measurements, not
   replicates. For "generalizes across models", n is the number of model families.
2. **Contrast.** Each comparison changes one named variable and has its control arm. Success is defined so the
   treatment is the only explanation.
3. **Nuisance factors** (model version, prompt cache, method, domain): block on them or randomize; interleave
   arms so session drift does not line up with a condition.
4. **Selection.** The pilot and the confirmatory run do not share a selection step.
5. **Gates.** Numeric, written first, each with an input that makes it fail. Benign controls run first.
6. **Power.** Check n and per-stratum counts. A missed threshold is not evidence of no effect: report the
   interval.
7. **Realism.** At least one end-to-end agent setting before any claim about agents.
8. **Fixed choices.** Detectors and thresholds chosen in advance, or all reported.

## Output
A committed config in `experiments/configs/` with every argument spelled out, the gates, a USD estimate and a
cap. Record the stage in `docs/STATUS.md`.
