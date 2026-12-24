---
name: proof-check
description: "Use when a paper's proofs need checking: before submission, after a theorem or its assumptions change, or when a reviewer doubts a result."
---

# Proof check

A careful read finds false steps. It misses assumptions that a step **uses but the statement never makes**, because the
proof reads smoothly without them. So fill in the table for every result before giving any verdict.

`theory-check` asks whether a statement is worth making. This skill asks whether it is proved.

## 1. One table per result, one row per step

| Step (line) | Rule used | What the rule needs | Where the statement grants it | Holds? |
|---|---|---|---|---|

- **What the rule needs** is every condition, including the routine ones: finite moments for a variance, second moment or
  "square integrability"; a dominating function; independence; measurability; a nonzero denominator; compactness;
  attained versus supremum.
- **Where the statement grants it** is a line in the theorem or a named assumption. "The proof says so" does not count.
  If no line grants it, look for a legal object that violates it, then write MISSING ASSUMPTION.
- Every quantity in a statement must be finite and defined under its own assumptions. Check that first.
- Compare each statement with its proof's last line: same constant, same factors, same direction, same quantifiers.
- For "attained", "sharp" and "every", plug the example back in and compute both sides.

## 2. Try to break it with numbers

Write and run a script. For each inequality, identity, constant and extremal example: random small discrete laws, plus the
edges (size 1, zero mass, boundary parameters, heavy tails, equality cases). Report the number of cases and the worst
margin. A counterexample counts only after exact arithmetic or algebra confirms it. Passing is evidence, not proof.

## 3. Verdict per result

| Result | Verdict | Assumptions missing | Numeric check (cases, worst margin) | Not checked |
|---|---|---|---|---|

- **FALSE:** a verified counterexample exists.
- **GAP:** a step is unproved, or an assumption is missing. Say whether the statement survives and give the smallest fix.
- **NO ERROR FOUND:** table complete, script run. Never write "correct" or "verified".

List issues by damage: breaks the main result, breaks a side result, wording only. Separate real errors from taste.

## Running it

- Checkers get the statements, the proofs and this skill: no earlier reviews, no summary, no hint that it is probably fine.
  Agents need the user's go-ahead.
- For a paper's main theorems use two independent checkers, then re-derive each reported issue yourself before editing.
- Fix by adding the assumption or weakening the claim before trying a longer proof. Then check the changed result and
  everything that cites it again.
- AI checkers share blind spots. Tell the user that a human expert still has to read the main theorems.

Adapted from `proof-checker` in wanshuiyin/Auto-claude-code-research-in-sleep (MIT).
