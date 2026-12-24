---
name: hostile-review
description: "Use before calling a paper or plan ready, and whenever the user pastes a review from a person or another AI."
---

# Hostile review

## Simulate reviewers
Read as a reviewer who wants to reject. Separate passes: novelty, experiments, theory, numbers, citations.
Give: verdict on a 6-point scale, top 3 rejection reasons with locations, and for each whether editing fixes it
or a new experiment is needed. Never present unrun work as an answer.

## Kill argument (before calling a paper ready)
With a fresh context that has seen no earlier review or fix list, write the **single** strongest rejection in
about 200 words: one argument, not a list. A second fresh pass marks each point answered / partly / unresolved
from the current text only. Unresolved points block.
(Adapted from `kill-argument` in wanshuiyin/Auto-claude-code-research-in-sleep, MIT.)

## Check an external review
Treat each claim as a hypothesis.
1. Find the line or file it refers to; reproduce it.
2. Label CONFIRMED / NOT REPRODUCED / PARTLY.
3. If confirmed, trace the cause; it may sit upstream of what was reported.
4. After editing, grep the file to prove the change is there; reread the surrounding passage for contradictions.
5. Diff the output of any bulk fix script.
