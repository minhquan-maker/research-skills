---
name: research-paper-writing
description: "Writing philosophy, structure, and checklists for a well-read ML/security research paper (NeurIPS/ICML/ICLR/CCS/USENIX Security). Use before drafting or revising any section under paper/, and before claiming a draft is submission-ready."
---

# Research Paper Writing Guide

Condensed on 2026-12-12 from the `ml-paper-writing` skill in
[Orchestra-Research/AI-Research-SKILLs](https://github.com/Orchestra-Research/AI-Research-SKILLs)
(MIT). The upstream template-copying and citation-API walkthroughs are left out. The full skill, with
systems-venue guidance, citation-fetch code and conference LaTeX templates, is linked at the end.

## The one rule that matters most: never hallucinate a citation

Language models invent plausible references, and a fabricated reference is a form of academic
misconduct, not just a stylistic slip. For every citation added while drafting:

- Never write a BibTeX entry from memory. Search and verify first (arXiv/Semantic
  Scholar/CrossRef — or the `litcrawl` skill for anything novelty-adjacent).
- If you cannot verify it, mark it `[CITATION NEEDED]` or `\cite{PLACEHOLDER_...}` and say so
  explicitly — never guess a plausible-sounding reference.

## The Narrative Principle

A paper is not a list of experiments — it's one story with a contribution a reader cares about.
From Neel Nanda (Google DeepMind): three pillars that must be clear by the end of the
introduction:

| Pillar | Question |
|---|---|
| **The What** | 1-3 specific, falsifiable claims |
| **The Why** | Rigorous evidence |
| **The So What** | Why a reader should care |

**If the contribution can't be stated in one sentence, there isn't a paper yet** — check this
again before every major draft pass, not just once at the start.

## Time allocation (Neel Nanda)

Spend roughly **equal time** on: the abstract, the introduction, the figures, and everything
else combined. Reviewers read in order **title → abstract → introduction → Figure 1 → maybe the
rest** — see `tikz-figures` skill for making Figure 1 itself not the thing that loses them.

## Writing style — Gopen & Swan's 7 principles of reader expectation

Violating these forces the reader to spend effort on parsing structure instead of absorbing
content.

| Principle | Rule | Fix |
|---|---|---|
| Subject-verb proximity | Keep subject and verb close | "The model, which was trained on X, achieves Y" → "The model achieves Y after training on X" |
| Stress position | Put the emphasis at the sentence's end | "Accuracy improves by 15% when using attention" → "When using attention, accuracy improves by 15%" |
| Topic position | Context first, new info after | "Given these constraints, we propose..." |
| Old before new | Familiar → unfamiliar | Link back to what's known, then introduce the new |
| One unit, one function | One point per paragraph | Split multi-point paragraphs |
| Action in the verb | Verbs, not nominalizations | "We performed an analysis" → "We analyzed" |
| Context before new | Set the stage before the equation/result | Explain, then show |

**Word choice** (Zachary Lipton): be specific ("accuracy," not "performance"); drop hedging
("may," "can") unless genuinely uncertain; avoid incremental-sounding verbs ("combine," "modify")
when the contribution is novel ("develop," "propose," "introduce"); delete intensifiers ("very,"
"quite," "essentially").

**Micro-tips** (Ethan Perez, Anthropic): minimize pronouns ("This shows" → "This result shows");
verbs early in the sentence; delete filler words ("actually," "basically," "a bit").

**Precision over brevity** (Jacob Steinhardt): one term per concept, used consistently
throughout — switching between synonyms for the same idea reads as imprecision, not elegance.

## Machine-sounding prose pass

Do this after the content is settled. Return `location | quoted text | problem | suggested wording` and let the author
decide; do not rewrite the section in one go.

- **Empty importance:** "plays a crucial role", "the implications are significant". Name the effect or cut it.
- **Inflated words:** delve, leverage, pivotal, comprehensive, seamless, underscore, landscape. Use the plain word.
- **Throat-clearing:** "it is worth noting that", "in this section, we will". Start with the point.
- **Staged contrast:** "not X, but Y" when nobody claimed X. State Y.
- **Reflex rhythm:** lists of three by habit, a one-line punch at the end of every paragraph, runs of em dashes.

**Never cut to sound human:** scope ("on 7 of 8 datasets"), hedges that carry real uncertainty, "all" or "every" when it
was checked, technical adverbs ("randomly", "jointly"), and the passive where the actor does not matter. General
anti-slop rules ban all of these, and in a paper that turns a true sentence into an overclaim.

A tool that promises to beat AI or plagiarism detectors is not an edit. Disclose AI use as the venue asks.

Adapted from [hardikpandya/stop-slop](https://github.com/hardikpandya/stop-slop) (MIT).

## Paper structure checklist

```
- [ ] One-sentence contribution, stated and re-checked at every major draft pass
- [ ] Figure 1 drafted early — it's what most readers actually look at first
- [ ] Abstract: 5-sentence formula (Sebastian Farquhar) — what you did, why it's hard/important,
      how (with searchable keywords), what evidence, your single most remarkable number
- [ ] Introduction ≤ 1.5 pages: 2-4 contribution bullets, methods starting by page 2-3
- [ ] Methods: enough for reimplementation (pseudocode, all hyperparameters) — ablations
      belong in experiments, not methods
- [ ] Experiments: each one states the claim it supports before the numbers; error bars with
      methodology named (std dev vs. std error), seeds, compute (GPU type + hours)
- [ ] Related work organized by idea/approach, not "X et al. did A, Y et al. did B"
- [ ] Limitations section (REQUIRED at every major venue) — honest limitations are read as
      rigor, not weakness; reviewers are explicitly told not to penalize this
- [ ] Venue paper checklist completed (NeurIPS: 16 items, see below)
```

## NeurIPS paper checklist (use the chosen venue's own checklist)

Missing this is **automatic desk rejection**. Condensed from the upstream skill's full 16-item
walkthrough — the headline items to plan for now, before drafting:

1. **Claims alignment** — abstract/intro claims must match what the results actually show.
2. **Limitations** — a dedicated section; keep them in the experiment log as they appear.
3. **Theory & proofs** — full assumptions stated; proofs in-text or appendix with sketches.
4. **Reproducibility** — a clear statement of what's released (code, configs, seeds).
5. **Data & code access** — exact commands + environment, not just "available on request."
6. Statistical significance: error bars (named methodology), number of runs, seeds.

## What reviewers actually read

Rough figures from the upstream guide, not measurements of ours.

| Section | % who read it | Implication |
|---|---|---|
| Abstract | 100% | Must be perfect — it's doing the most work per word in the paper |
| Introduction | 90%+, skimmed | Front-load the contribution, don't bury it |
| Figures | Examined before methods | Figure 1 quality has outsized leverage |
| Methods | Only if already interested | Don't put the hook here |
| Appendix | Rarely | Supplementary detail only, never the load-bearing argument |

**Scoring reality (NeurIPS 6-point scale)**: 6 = groundbreaking & flawless, 5 = technically solid
& high impact, 4 = solid but limited evaluation, 3 = solid but weaknesses outweigh, 2 = technical
flaws, 1 = known results or ethics issues. A 4 is a real outcome to plan against, not just a 5/6.

## Tables and figures

- `booktabs` for tables; bold the best value per metric; include direction arrows (↑/↓); right-align numbers; consistent decimal precision.
- Vector graphics (PDF) for all plots/diagrams, not raster, except real photographs.
- Colorblind-safe palettes (Okabe-Ito or Paul Tol) — ~8% of men have color vision deficiency; check grayscale readability too.
- No title inside a figure — the caption does that job. Captions should stand alone without the main text.

## Full upstream reference

- [`ml-paper-writing/SKILL.md`](https://github.com/Orchestra-Research/AI-Research-SKILLs/blob/HEAD/20-ml-paper-writing/ml-paper-writing/SKILL.md) — the complete 983-line skill (citation-fetch API code, template-copying workflow, venue-conversion guide, systems-venue variant).
- Primary sources cited above: [Nanda](https://www.alignmentforum.org/posts/eJGptPbbFPZGLpjsp/highly-opinionated-advice-on-how-to-write-ml-papers), [Farquhar](https://sebastianfarquhar.com/on-research/2024/11/04/how_to_write_ml_papers/), [Gopen & Swan](https://cseweb.ucsd.edu/~swanson/papers/science-of-writing.pdf), [Lipton](https://www.approximatelycorrect.com/2018/01/29/heuristics-technical-scientific-writing-machine-learning-perspective/), [Perez](https://ethanperez.net/easy-paper-writing-tips/).

## Section checklist
- **Title** answers: what problem, what is specific, what approach.
- **Introduction:** problem, why current methods fall short, our approach, checked results; 3-5 contributions.
- **Background and method:** reproducible; define every symbol at first use; end definitions and proofs with a box.
- **Experiments:** explain why results happen, not only the numbers.
- **References:** cite the published version over arXiv; check every entry.
- **Before submission:** internal review by experienced researchers.
