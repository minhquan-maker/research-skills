---
name: method-design
description: "Use after an idea passes its kill-test, when designing the method, its math and notation, or choosing an agent framework to build on."
---

# Method design

Input: the novelty verdict and the kill-test result. Output: `docs/theory/method.md`.

## Design
1. **Problem, formally:** system, threat or setting, inputs, outputs, assumptions, goal. One notation table.
2. **At least 2 designs**, each with mechanism, cost, failure cases and the closest published method. The user picks.
3. **Simplest version first.** Every component needs an ablation that could show it is useless.
4. **Math only where it decides something:** a guarantee, a bound, a trade-off or a design rule. Say which
   experiment tests each assumption.
5. **What is new**, per component: ours / adapted / borrowed, with citations. A change here resets `novelty-check`.
6. Then run `theory-check`.

## Framework and baselines
Prefer an existing benchmark or agent framework over a new harness. For each candidate record: maintained, license,
tasks and metrics, how our method plugs in, which published baselines already run, cost per run. Read its code for
the path we will use; do not rely on its README. Reproduce one published number before adding our method.

## Exit
Notation, design, ablations, baselines and framework written and accepted by the user.
