---
name: research-rigor-audit
description: "Use when results arrive and before any claim, status verdict or paper section is called done."
---

# Results and claims audit

Adapted from `peer-review` in K-Dense-AI/scientific-agent-skills and `experiment-audit` / `result-to-claim` in
wanshuiyin/Auto-claude-code-research-in-sleep (both MIT).

## 1. Integrity of the evaluation (FAIL blocks every claim)
- Ground truth comes from the task or dataset, not from model output (else label it a proxy).
- No metric normalized by the model's own scores.
- Every reported file, key and number exists and matches.
- Every metric function is actually called.
- Scope words ("broad", "robust") fit the number of models, tasks and seeds.

## 2. Numbers
- Recompute every number, count and superlative from raw files; state estimator and denominator.
- Break down by family and stratum before pooling; report every combination tried, not the best one.
- Model and detector versions match between compared runs.
- Results are gitignored: `git add -f` the small result files behind each reported number.

## 3. Claim verdict, one per claim
`claim | evidence file | supported: yes / partial / no | what it does not show | revised wording`

`partial` means narrow the wording now. Two `partial` rounds on one claim: drop it or return to design.
Without a second-model check the verdict is **provisional**; say so. Give the checker file paths, not your
summary of them.

## 4. Fresh-reader audit, before submission
Whoever wrote the text knows what the numbers should be, so use readers who do not. Search agents need the user's
go-ahead.

- **Numbers.** Give a fresh agent only the paper source and the raw result files: no notes, summaries, logs or earlier
  audits. For each number, comparison and scope word it returns
  `location | quoted text | what quantity the sentence says it is | evidence file and key | stored value | verdict`.
  Verdicts: match / rounding / **wrong quantity** / mismatch / no evidence / overclaim. Matching digits are not enough:
  a correct number described as a different quantity (any-unit rate called per-turn, best seed called mean) is an error.
- **Citations, first pass by tool.** Run refchecker on the `.bib`, never on the unpublished PDF: with a `.bib` it only
  sends titles, authors and IDs to public indexes. The pin is the commit we scanned for risky
  calls; look at the diff before moving it.

  ```bash
  uvx --python 3.13 --from git+https://github.com/markrussinovich/refchecker@f82f71bcdb500ba8bda1879a595595108f58bab8 \
    academic-refchecker --paper refs.bib --report-file refcheck.json
  ```

  Do not pass `--llm-provider` or an AI-text detection key. The output is a list of leads, not verdicts: open every
  "could not verify" and "mismatch" by hand. Real papers get flagged (a proceedings site it cannot read, a dataset, one
  author under two names, arXiv year against venue year), and two entries with the same title are merged into one.
- **Citations, second pass by reading.** For each `\cite`, open the cited paper and return
  `key | exists (URL) | metadata correct | sentence it supports | SUPPORTS / WEAK / WRONG`. The dangerous ones are real
  papers that do not say what the sentence claims.

Adapted from `paper-claim-audit` and `citation-audit` in the same ARIS repo (MIT).

## 5. Before a section is done
Citations verified, limitations name the real ones found here, PDF rebuilt, and the paper grepped for file
paths, stage names, hashes and audit talk.

## Reference and claim checks
- Compare title, year and venue in each `.bib` entry with the DOI or arXiv record; a mismatch is a finding.
- List every index that could not be checked and mark the coverage as partial.
- Do not write "verified", "confirmed" or "reproduced" without naming the evidence file.
