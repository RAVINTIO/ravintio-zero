---
title: "Postmortem: 2026-12-06 - Parallel units shared one RED time"
summary: "Three units in one parallel batch got one RED time, and check 11 of the build log check flagged it."
status: "open"
---
# Postmortem: 2026-12-06 - Parallel units shared one RED time

> Path: `plan/postmortems/2026-12-06-parallel-units-shared-one-red-time.md`. Written by `ravintio-postmortem`.

**Trigger:** P2 self-correction
**Feature:** 0000753-trace-process-reference
**Date:** 2026-12-06

## Summary

The three units of batch 1 ran as parallel subagents with one RED time each in name only. The check at P4 found a shared time. The step merged the three units into one in the build log.

## Timeline

| Time | Event | Evidence |
|------|-------|----------|
| 2026-12-06T13:42:35Z | The dispatcher marks RED for the three batch units in one call | build-log lines `RED: batch-one` |
| 2026-12-06T13:48:51Z | The dispatcher marks GREEN for the three units in one call | build-log line `GREEN: batch-one` |
| 2026-12-06T15:23:00Z | The build log check reports three units with one time | `node ravintio-zero/scripts/build-log-check.mjs` output, check 11 |

First missed chance to catch it: P2. `build-log-check.mjs --unit` checks one unit at a time, so it never sees the shared time.

## 5 whys

1. The build log check failed at P4 on a shared marker time.
2. The dispatcher logged RED and GREEN for all batch units in one call.
3. The units finished in parallel, so no unit had its own time.
4. The unit check at each `Done:` line reads one unit and cannot compare units.
5. The implement skill has no rule for logging a parallel batch of subagent units, and the plan rule covers inline units only.

**Gap:** no rule says how to log a parallel batch of subagent units.

## Actions

| Type | Action | Status | Owner | Lives in | Verified by | Ref |
|------|--------|--------|-------|----------|-------------|-----|
| corrective | Merge the three units into one unit in the build log | done | step 20 | `plan/current/build-log.md` | `build-log-check.mjs` | 0000850 |
| preventive | Add a rule for logging a parallel batch of subagent units | filed | pack maintainer | `ravintio-zero/skills/ravintio-implement/SKILL.md` | an implement skill text suite | 0000850 |
| detective | none, because check 11 at ship found the failure | none | step 20 | none | none | none |
