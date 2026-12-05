---
title: "Backlog Entry: 0000790 - P0 can log the run mode and write no run file"
summary: "No check at P0 finds a missing plan/.run-mode or plan/.run-speed file."
status: "open"
priority: "low"
theme: "pipeline"
---
# Backlog Entry: 0000790 - P0 can log the run mode and write no run file

**Source feature:** 0000744-runner-named-suites

**Source phase:** P4

**Deferral source:** discovered mid-flight

**Date filed:** 2026-12-05

---

## Problem

The P0 block of step 11 held `Run mode:` and `Run speed:` lines, but `plan/.run-mode` and `plan/.run-speed` did not exist. Only resume detection found the gap, during P2. Retrospective `plan/retrospectives/0000744-runner-named-suites-2026-12-05.md` records it.

## Suggested Action

Make `build-log-check.mjs`, or a P0 close check, fail a `Run mode:` line with no matching run file.

## Why Deferred

Step 11 changes the test runner.
