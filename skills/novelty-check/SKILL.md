---
name: novelty-check
description: "Use before claiming anything is new or unscooped, after the claim changes, and monthly while a direction is active."
---

# Novelty check

Search as if to prove the idea is **not** new, then judge fairly. Two errors cost equally: claiming what a paper
already has, and dropping a good idea because it has neighbors.

1. Split the claim into components: threat, mechanism, mitigation, theorem, setting, measurement.
2. Search each component alone, in other fields' vocabulary too, including pre-LLM precedents (classical
   security, IDS, databases, statistics).
3. Check venue proceedings first, then arXiv, then forward citations of the nearest papers.
4. Read the 5 closest papers **in full**. Title or abstract labels do not count. Mark unread ones UNVERIFIED.
5. Verdict per component: NEW / KNOWN / PARTIAL, with the paper ID and the quoted overlap.
6. State the difference from each neighbor in one sentence with no more than one qualifier.

## Verdict
- **ABANDON:** only when a named published paper already contains the result. No paper named, no ABANDON.
- **CAUTION:** name the specific thing that makes the difference thin and what would make it carry. The user
  decides; record it as OVERRIDE or FAIL.
- **PROCEED:** otherwise. Judge the whole idea too: known parts can reveal something new.

Concurrent work is a race to report, not a veto. Verify every listed paper exists (arXiv ID or DOI), else tag it
UNVERIFIED. Have a second model judge from the claim and the paper list, without your opinion.
Write the result to `docs/related_work/` with the date, the queries run and what was **not** covered.

Verdict limits adapted from `novelty-check` in wanshuiyin/Auto-claude-code-research-in-sleep (MIT).
