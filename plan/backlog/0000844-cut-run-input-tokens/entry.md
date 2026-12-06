---
title: "Backlog Entry: 0000844 - A Zero run reads far fewer input tokens"
summary: "A pipeline run reads 19 to 33 million input tokens, even for a 10-line feature. The human wants that cut sharply."
status: "open"
priority: "high"
theme: "pipeline"
---
# Backlog Entry: 0000844 - A Zero run reads far fewer input tokens

**Source feature:** 0000733-high-and-medium-backlog

**Source phase:** I-C Run

**Deferral source:** human request

**Date filed:** 2026-12-06

---

## Problem

On 2026-12-06 a Codex trial took a 10-line `hello` script from P0 to P4. It used 95% of the 5-hour ChatGPT plan limit and then stopped. Claude steps cost as much or more.

| Run | Sessions | Input tokens | Output tokens |
|-----|----------|--------------|---------------|
| Codex trial, `hello` script | 16 | 19.7M, 95% cached | 63,000 |
| Step 18, 0000751 | 7 | 26.2M cached | 88,000 |
| Step 13 | 6 | 25.7M cached | 144,000 |
| Step 17 | 6 | 33.1M cached | 175,000 |

The sources are the `result` lines in `plan/.initiative-logs/step-{n}.log` and the Codex session files for 2026-12-06.

Output is under 1% of the total. Almost all of the cost comes from context that each tool call sends again:

- The Codex main session averaged about 95,000 tokens per call over 117 calls.
- Each subagent reloads the skills, the standards, and the plan. In the trial, 15 subagents read 130,000 to 3.5 million tokens each.
- Each artifact gets its own commit, so the trial made 45 commits, each with its own calls.
- The pipeline cost stays the same whatever the size of the feature.

Cached tokens are cheaper, but plan limits still count them. A Codex user cannot fit one small feature into a 5-hour window.

## Wanted outcome

- A full run of a small feature reads at most a fifth of today's input tokens. The baseline is the `hello` trial at 19.7 million.
- Each run records its input, cached, and output tokens in the build log, so a later run can compare.
- A light route covers a trivial feature with fewer phases, artifacts, and subagents.
- Phase skills load only the reference files the phase needs. Long standards split into parts that a session reads on demand.
- A subagent receives a short brief, not the whole skill set.

## Tests

- A suite measures the always-loaded context of a session: `CLAUDE.md`, `AGENTS.md`, the skill, and each reference it loads. The suite fails when the total rises above a ratchet baseline.
- A live run of the `hello` plan, with the token totals in the build log, shows the cut.

## Why Deferred

The human asked for it during step 19 of initiative 0000733. It changes how every phase loads context, so it needs its own feature or initiative.
