---
title: "Backlog Entry: 0000803 - The merge queue and the driver wait for the pipeline run"
summary: "Both judge only the listed checks, so a partial check list can pass."
status: "open"
priority: "medium"
theme: "initiative-driver"
---
# Backlog Entry: 0000803 - The merge queue and the driver wait for the pipeline run

**Source feature:** 0000748-advance-waits-for-pipeline

**Source phase:** P1

**Deferral source:** deliberate scope decision

**Date filed:** 2026-12-06

---

## Problem

`waitForChecks` in `ravintio-zero/scripts/merge-queue.mjs` returns when every listed check passed. After the version push, GitHub can list the early checks before the pipeline run lists a job. The driver check of rule `driver-queue-green-archived` has the same gap.

## Suggested Action

Call `ravintio-zero/scripts/pipeline-wait.mjs` from both places after their check wait.

## Why Deferred

The scope of step 15 holds the step and activation waits only. See `plan/_archive/` for its scope file.
