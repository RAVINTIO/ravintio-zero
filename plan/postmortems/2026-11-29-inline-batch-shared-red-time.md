---
title: "Postmortem: 2026-11-29 - inline batch shared red time"
summary: "Three units built in one inline batch logged one RED time, and build-log-check.mjs check 11 blocked ship."
status: "closed"
---
# Postmortem: 2026-11-29 - inline batch shared red time

> Path: `plan/postmortems/2026-11-29-inline-batch-shared-red-time.md`. Written by `ravintio-postmortem`.
> Blameless: a cause names a gap in a process, check, standard, or tool. Never name a person or an agent.
> Copy no credential from a log. Name the file and the line instead.

**Trigger:** Blocked stop
**Feature:** 0000625-clean-clone-suite-gaps
**Date:** 2026-11-29

## Summary

Check 11 of `build-log-check.mjs` blocked P4 because the `RED:` lines of U-001, U-002, and U-003 share one time. The plan split one batch of work into three units. A queue item merged them into one unit and no phase reran.

## Timeline

| Time | Event | Evidence |
|------|-------|----------|
| 2026-11-29T20:27:17Z | The step logged three `RED:` lines with one time | `plan/current/build-log.md`, P2 block |
| 2026-11-29T20:29:27Z | The step logged the `GREEN:` and `Done:` lines for U-002 and U-003 within one second | `plan/current/build-log.md`, P2 block |
| 2026-11-29T20:58:31Z | Check 11 blocked P4 | commit 10cad518 |
| 2026-11-29T21:37:44Z | A queue item merged the three units into `U-001 suite fixes` | commit 4050b46c |

First missed chance to catch it: P1 planning. The concurrency plan listed three units for work that runs as one inline batch.

## 5 whys

1. Check 11 blocked P4.
2. Three `RED:` lines carry one time, which check 11 reads as units that did not run in order.
3. The three units ran in one inline batch, so one time stamped all three.
4. The plan split the batch into one unit for each suite, and no rule ties unit count to batch shape.
5. The plan skill and the plan check do not flag inline units that share a batch and a kind of file.

**Gap:** No plan rule or check keeps inline batch work in one unit, so the first signal comes at ship.

## Actions

| Type | Action | Status | Owner | Lives in | Verified by | Ref |
|------|--------|--------|-------|----------|-------------|-----|
| corrective | Merge U-001 to U-003 into `U-001 suite fixes` in the plan and the build log | done | step 12 | `plan/current/execution-plan.md` and `plan/current/build-log.md` | `build-log-check.mjs` passes check 11 | 4050b46c |
| preventive | Add a plan rule that lists inline units in one batch as one unit | filed | backlog | `.claude/skills/ravintio-plan/` | A plan test for the rule | 0000671 |
| detective | none, because check 11 already finds the fault before ship ends | none | none | none | none | none |
