---
title: "Postmortem: 2026-12-09 - The shared doc list stopped the step for a human approval"
summary: "The step stopped at P3 on 2026-12-06 so the human could approve three files for `SHARED_DOCS`."
status: "open"
---
# Postmortem: 2026-12-09 - The shared doc list stopped the step for a human approval

> Path: `plan/postmortems/2026-12-09-shared-docs-list-stop-needed-approval.md`. Written by `ravintio-postmortem`.

**Trigger:** Blocked stop
**Feature:** 0000840-driver-watcher-report-stops
**Date:** 2026-12-09

## Summary

The step stopped at P3 on 2026-12-06 so the human could approve three files for `SHARED_DOCS`. The human approved all three on 2026-12-09. The step waited about three days.

## Timeline

| Time | Event | Evidence |
|------|-------|----------|
| 2026-12-06T17:28:12Z | The full suite passes with the list empty | build-log line `Tests run: full suite: 630 passed, 0 failed` |
| 2026-12-06 | The step stops with a `Question:` line | build-log line `Question: P3 Validate: Question: Approve each file` |
| 2026-12-09T03:41:09Z | The human approves all three files | build-log line `Resolved: the human approves all three files` |

First missed chance to catch it: Chart. The Decisions row for step 21 chose a human stop, so the approval waited for the human instead of arriving at Chart.

## 5 whys

1. The step could not finish while the list had no approved file.
2. Each file that joins a fail-closed list needs its own human approval.
3. The chart row planned a human stop, since the human is absent during a step.
4. The chart did not ask for each file approval at Chart time. The files came from entry 0000823, and the resolver did not exist yet.
5. No chart step offers a conditional approval, such as approve if the resolver keeps only both-side additions.

**Gap:** The chart has no conditional approval for a guard widening that depends on code the step has not yet built.

## Actions

| Type | Action | Status | Owner | Lives in | Verified by | Ref |
|------|--------|--------|-------|----------|-------------|-----|
| corrective | Add the three approved files to `SHARED_DOCS` and widen the suite | done | step 21 | `ravintio-zero/scripts/shared-files.mjs` | `test-0000840-req-013-resolver-list-empty.sh` | 78667991 |
| preventive | none, because the chart row chose the human stop on purpose | none | none | none | none | none |
| detective | none, because the `Question:` line reached the human through the watcher | none | none | none | none | none |
