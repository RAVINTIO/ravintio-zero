---
title: "Backlog Entry: 0000685 - Log the start and end of each background suite run"
summary: "A step logs the baseline start but no end, so a slow suite run shows only as a long P3 wall clock."
status: "open"
priority: "low"
theme: "pipeline"
---
# Backlog Entry: 0000685 - Log the start and end of each background suite run

**Source feature:** 0000653-rule-7-done-field-order

**Source phase:** P3

**Deferral source:** discovered mid-flight

**Date filed:** 2026-11-30

---

## Problem

Step 33 ran the full suite twice. The baseline run took about 28 minutes. The P3 run took about 99 minutes on the same machine. The build log holds the baseline start time and no end time for either run. The P3 wall clock of 121 minutes hides the cause, which could be machine load from parallel steps.

## Suggested Action

- P0 and P3 log `Suite run: {baseline | P3} ended ({ISO-8601 timestamp}, {minutes} minutes)` when the background command exits.
- A step compares the two durations in the build report.

One observable condition: a build log from a run with a suite has a `Suite run:` line for each suite run.

## Why Deferred

Found in the retrospective `plan/retrospectives/0000653-rule-7-done-field-order-2026-11-30.md`. The fix is outside the scope of step 33.
