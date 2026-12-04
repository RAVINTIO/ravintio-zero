---
title: "Backlog Entry: 0000722 - The eval runner scores a brief run that built nothing"
summary: "Every brief run in two live evaluations stopped at P0 on denied permissions, and the runner scored the run folder that the clone already held."
status: "open"
priority: "high"
theme: "eval"
---
# Backlog Entry: 0000722 - The eval runner scores a brief run that built nothing

**Source feature:** 0000643-langfuse-skill-evaluation

**Source phase:** P3

**Deferral source:** discovered mid-flight

**Date filed:** 2026-12-04

---

## Problem

Two live evaluations on 2026-12-04 ran three briefs each. All six `claude -p` sessions reported a `Blocked:` stop at P0, because the session denied file writes and script runs. No clone held a change. The runs cost 3.19 USD and 3.14 USD.

The runner still gave each brief a score. `findRunFolder` in `ravintio-zero/scripts/eval-run.mjs` falls back to `plan/current` when the run makes no new archive folder. It doesn't check that the brief run wrote that folder. Both evaluations cloned a branch with an open run, so the scores, the criteria counts, and the 100 to 80 change all describe that run.

The fallback arrived with 0000642. The runner header says that a run fails when no run folder exists.

Two related risks:

- The runner passes no permission setting to `claude`, so a brief can't build anything by default.
- The `origin` of each clone is the source repo. A brief run with write and push permission could push into that repo.

## Suggested Action

Score a run folder only if the brief run created or changed its `build-log.md`, and fail the brief otherwise. Decide how a brief gets the permissions it needs inside a clone with no route back to the source repo. Start each clone with no inherited `plan/current` and no active initiative.

## Why Deferred

The permission and isolation choice needs its own design and a human decision. Step 30 adds reporting to the runner, and the fault is in the run and score path of 0000642.
