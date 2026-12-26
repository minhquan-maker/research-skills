<div align="center">

<img src="docs/images/banner.png" alt="Research skills. 14 skills that make Claude Code test an idea before you spend a month on it. Drawing: seventeen lines meet ten gates, and one line passes them all" width="100%">

<br>

[![Skills: 14](https://img.shields.io/badge/skills-14-1F3FC4)](#the-skills)
[![For: Claude Code](https://img.shields.io/badge/for-Claude%20Code-14257A)](https://code.claude.com/docs/en/skills)
[![License: MIT](https://img.shields.io/badge/license-MIT-FFC93C)](LICENSE)

[Install](#install) · [How it works](#how-it-works) · [The skills](#the-skills) · [Fit it to your field](#fit-it-to-your-field) · [Limits](#limits) · [Credits](#credits-and-license)

</div>

Ask an AI assistant for a paper and it will write one, even when the idea was published last year or one cheap test would have ended it. **These skills make Claude Code look for the reason to stop first**: prior work, a failed kill-test, a proof with a missing assumption, a number that does not match its file.

They are plain Markdown files, one folder per skill. Claude Code loads a skill when the task calls for it, or when you type its name.

## Install

For all your projects:

```bash
git clone https://github.com/minhquan-maker/research-skills.git
mkdir -p ~/.claude/skills
cp -R research-skills/skills/* ~/.claude/skills/
```

For one project, copy into `.claude/skills/` inside that project instead. A skill of yours with the same name will be overwritten.

To switch on the gates, give your project the two files they read. `-n` keeps any file you already have.

```bash
cp -Rn research-skills/templates/docs your-project/
```

Then open Claude Code in your project and type `/research-pipeline`. It says which stage you are in and what is missing to leave it.

## How it works

Research moves through ten stages, and each has a condition for going on.

<img src="docs/images/pipeline.png" alt="Ten stages with the condition for leaving each. Explore: literature, idea, novelty. Commit: kill-test, method and theory, experiment, code and spend, results, paper, review" width="100%">

**While you explore, creativity leads.** Several ideas can run side by side, wild ones are welcome, and every verdict is advice. **Once you pick an idea for the kill-test, the gates apply.** Each exit is written to `docs/STATUS.md` with its evidence file and one of three verdicts:

| Verdict | Meaning |
|:--|:--|
| **PASS** | The condition is met, and a file shows it |
| **FAIL** | Go back a stage or drop the idea. A gray zone counts as a fail. A dropped idea goes into `docs/LESSONS.md`, so nobody walks into it twice |
| **OVERRIDE** | You decide to go on anyway. Your own words are quoted in the record; Claude may not infer them |

## The skills

| Skill | What it does | What it refuses to accept |
|:--|:--|:--|
| [`research-pipeline`](skills/research-pipeline/SKILL.md) | Finds your stage and names the next skill | Starting a stage before the earlier ones are settled |
| **Explore** | | |
| [`litcrawl`](skills/litcrawl/SKILL.md) | Goes from a broad map to a table of gaps, top venues first | A title, venue or ID written from memory |
| [`idea-forge`](skills/idea-forge/SKILL.md) | Produces 10 or more rough ideas, then shapes and scores the best | Judging before there is something to judge |
| [`novelty-check`](skills/novelty-check/SKILL.md) | Splits a claim into parts and searches for each one | "Nobody has done this" without the 5 closest papers read in full |
| **Commit** | | |
| [`kill-test`](skills/kill-test/SKILL.md) | Designs the cheapest real experiment that can end the idea | Changing the rule after seeing the result |
| [`method-design`](skills/method-design/SKILL.md) | Compares at least two designs, simplest version first | A component without an ablation that could show it is useless |
| [`theory-check`](skills/theory-check/SKILL.md) | Asks what would make each statement false | A theorem that only restates its assumptions |
| [`proof-check`](skills/proof-check/SKILL.md) | Checks every proof step, then tries to break it with numbers | An assumption the proof uses and the theorem never makes |
| [`research-experiment-design`](skills/research-experiment-design/SKILL.md) | Fixes the contrast, sample size and gates before any result | Repeated runs of one model counted as replicates |
| [`code-audit`](skills/code-audit/SKILL.md) | Audits the code that is about to spend money | A paid run without a cost cap, two clean audits and your go |
| [`research-rigor-audit`](skills/research-rigor-audit/SKILL.md) | Recomputes each number and marks each claim yes, partial or no | A correct number described as the wrong quantity |
| [`research-paper-writing`](skills/research-paper-writing/SKILL.md) | Guides structure, style and the venue checklist | A citation nobody has opened |
| [`tikz-figures`](skills/tikz-figures/SKILL.md) | Draws LaTeX figures that do not overflow or drift | "It compiles" as proof that it looks right |
| [`hostile-review`](skills/hostile-review/SKILL.md) | Reads the paper as a reviewer who wants to reject it | An answer that points to work nobody has run |

### What to say

You do not need the names. Plain requests also work:

| You say | Skill |
|:--|:--|
| "What has been published on this since 2024?" | `litcrawl` |
| "Has anyone done this already?" | `novelty-check` |
| "What is the cheapest way to find out that this is wrong?" | `kill-test` |
| "Can I start the paid run?" | `code-audit` |
| "Review this draft as if you wanted to reject it" | `hostile-review` |

## Fit it to your field

The defaults come from machine learning and security. Three edits cover most other fields:

- **Venues:** change the list at the top of [`litcrawl`](skills/litcrawl/SKILL.md).
- **Replication:** "at least 2 model families" in [`kill-test`](skills/kill-test/SKILL.md) suits model experiments. In a study with people, the unit is the participant.
- **Local rules:** put them in your project's `CLAUDE.md`. They then apply to that project only.

## Limits

- **No benchmark.** We wrote these skills for our own research projects. We have not measured whether they lead to better papers.
- **AI checkers share blind spots.** A clean verdict means that no error was found. An expert still has to read the main theorems and claims.
- **Novelty is never proved.** The search covers what it covers, on the day it ran. The skill asks for a list of what was not searched.
- **Some steps need more than one model.** `novelty-check` and `code-audit` ask for a second, independent judge.
- **The citation checker is a separate download.** `research-rigor-audit` runs [refchecker](https://github.com/markrussinovich/refchecker) through `uvx`. It needs [uv](https://docs.astral.sh/uv/) and a network connection, and what it flags still has to be opened by hand.
- **Two optional helpers are not included:** the `scripts/litcrawl/` search scripts (the skill describes the manual route) and the `ralph-loop` plugin.

## Repository

| Folder | Content |
|:--|:--|
| [`skills/`](skills) | The 14 skills, one `SKILL.md` each |
| [`templates/docs/`](templates/docs) | Starter `STATUS.md` and `LESSONS.md` |
| [`docs/images/`](docs/images) | README images, with their source and `render.sh` |

## Credits and license

[MIT](LICENSE). Several skills adapt MIT-licensed work by [wanshuiyin](https://github.com/wanshuiyin/Auto-claude-code-research-in-sleep), [K-Dense](https://github.com/K-Dense-AI/scientific-agent-skills), [Orchestra Research](https://github.com/Orchestra-Research/AI-Research-SKILLs), [Wentor AI](https://github.com/wentorai/research-plugins) and [Hardik Pandya](https://github.com/hardikpandya/stop-slop). [`THIRD_PARTY_NOTICES.md`](THIRD_PARTY_NOTICES.md) lists what came from where.

The skills and this page were written with the help of Claude Code.
