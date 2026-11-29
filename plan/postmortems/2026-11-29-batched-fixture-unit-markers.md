---
title: "Postmortem: 2026-11-29 - Batched fixture unit markers"
summary: "The plan split one fixture task into three units, and the step logged them together, so check 11 blocked ship."
status: "closed"
---
# Postmortem: 2026-11-29 - Batched fixture unit markers

> Path: `plan/postmortems/2026-11-29-batched-fixture-unit-markers.md`. Written by `ravintio-postmortem`.
> Blameless: a cause names a gap in a process, check, standard, or tool. Never name a person or an agent.
> Copy no credential from a log. Name the file and the line instead.

**Trigger:** Blocked stop
**Feature:** 0000615-queue-refuses-unarchived-plan
**Date:** 2026-11-29

## Summary

Check 11 of `build-log-check.mjs` blocked ship. Units U3a, U3b, and U3c shared the `RED:` and `GREEN:` time 2026-11-29T09:10:58Z. The human approved merging them into one unit, U3 fixtures.

## Timeline

| Time | Event | Evidence |
|------|-------|----------|
| 2026-11-29T09:10:58Z | The step built the three fixture sets together and logged nine marker lines at one time | `plan/current/build-log.md`, U3a to U3c marker lines |
| 2026-11-29T09:43:30Z | P4 started with the units unchanged | build log, P4 block |
| 2026-11-29 | Check 11 reported three units sharing one time and blocked ship | `ravintio-zero/scripts/build-log-check.mjs`, check 11 |
| 2026-11-29 | The human approved the merge and queued the fix | queue item step-2-merge-fixture-units |
| 2026-11-29 | The units merged into U3 fixtures with the real times kept | commit 0f564714 |

First missed chance to catch it: the plan phase, which split one fixture task into three units. The check also first ran at ship.

## 5 whys

1. Ship stopped because three units shared one marker time.
2. The step built all three fixture sets in one pass, so one time was true for all of them.
3. The plan split the work into units by test group, not by build step.
4. Nothing in the plan check compares unit boundaries with how the step will build them.
5. `build-log-check.mjs` first ran at ship, so the mismatch surfaced after the step finished the work.

**Gap:** Unit boundaries have no check against the planned batches, and the marker check runs only at ship.

## Actions

| Type | Action | Status | Owner | Lives in | Verified by | Ref |
|------|--------|--------|-------|----------|-------------|-----|
| corrective | Merge U3a, U3b, and U3c into U3 fixtures in the plan and the log | done | step 2 | `plan/current/execution-plan.md` | `build-log-check.mjs` check 11 | 0f564714 |
| preventive | none, because the plan already has a Batch column and splitting units is a planning judgment | none | step 2 | `plan/current/execution-plan.md` | none | none |
| detective | none, because check 11 already detects the case and the ship step runs it before archive | none | step 2 | `ravintio-zero/scripts/build-log-check.mjs` | none | none |
