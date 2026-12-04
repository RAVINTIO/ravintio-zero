---
title: "Backlog Entry: 0000724 - The eval runner scores only the brief's own run"
summary: "eval-run.mjs falls back to the clone's plan/current, so a run from a branch with an open plan scores that plan instead of the brief."
status: "open"
priority: "high"
theme: "evaluation"
---
# Backlog Entry: 0000724 - The eval runner scores only the brief's own run

**Source feature:** 0000643-langfuse-skill-evaluation

**Source phase:** P3 Validate

**Deferral source:** coordinator finding on 2026-12-04, initiative 0000613

**Date filed:** 2026-12-04

---

## Problem

On 2026-12-04 the human's live eval ran from step 30's worktree. That branch held step 30's open `plan/current/`. `eval-run.mjs` clones the source repo for each brief, so each clone held step 30's plan too.

No brief run wrote a new `plan/_archive/{run}` folder. The runner then fell back to `plan/current/` and scored step 30's own build log. All three briefs scored 80 with the same breach: 3 rework loops on step 30's REQ-001. The 03:23 run scored 100 on the same fallback. Neither score measured a brief.

## Wanted outcome

- The runner scores only a run folder that the brief's session created.
- If the source repo holds `plan/current/`, the clone removes it before the brief starts, or the runner refuses with a clear message.
- A brief that creates no run folder scores 0 with the note `no run folder`, instead of a fallback score.

## Tests

- A stub clone with a stale `plan/current/build-log.md` and no new run folder scores 0.
- A stub clone where the brief writes a new run folder scores from that folder only.

## Why Deferred

Step 30 was at P4 when the coordinator found it. The fix belongs to the runner that step 29 shipped.
