---
title: "Backlog Entry: 0000668 - P0 baseline run lengthens every step"
summary: "The P0 baseline suite takes about 28 minutes and sets the P3 wall clock, although the chart leaves the full run to CI."
status: "open"
priority: "low"
theme: "pipeline-speed"
---
# Backlog Entry: 0000668 - P0 baseline run lengthens every step

**Source feature:** 0000624-setup-ignores-initiative-ack

**Source phase:** P4

**Deferral source:** discovered mid-flight

**Date filed:** 2026-11-29

**Source retrospective:** `plan/retrospectives/0000624-setup-ignores-initiative-ack-2026-11-29.md`

---

## Problem

Step 11 started the P0 baseline suite at 12:50 and it ended after 13:15. P3 waited for it, so P3 took 24 minutes for a change that has 11 assertions. The chart decision row for a full local suite run already leaves the full run to CI. The P0 baseline still runs the same suite in every step.

## Suggested Action

Let a step read the baseline from the initiative branch's last CI run instead of a local clean-clone run. A test can check that `baseline-failures.mjs` accepts a CI log.

## Why Deferred

The step's scope was the setup ignore lines. The baseline rule lives in the P0 start actions and the chart.
