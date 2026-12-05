---
title: "Backlog Entry: 0000776 - Close the remaining suite reuse gaps"
summary: "Four low review findings stay open in the suite reuse check and its commands."
status: "open"
priority: "low"
theme: "validation"
---
# Backlog Entry: 0000776 - Close the remaining suite reuse gaps

**Source feature:** 0000747-ship-order-and-suite-reuse

**Source phase:** P3

**Deferral source:** discovered mid-flight

**Date filed:** 2026-12-05

---

## Problem

The security review of step 14 left these gaps in `suite-reuse.mjs` and its callers:

- A tree change or skill change in the runner hides behind an inherited failed suite. A fresh P3 run has the same gap.
- A summary that a nested runner printed can stand in for the final summary, if the outer runner stops with code 1.
- Local git settings, such as replace refs or `core.fsmonitor`, can hide a changed file.
- The implement and validate skills pass `sh -c "{command}"`. The outer shell expands a `$` in `baselineCommand`.

## Suggested Action

Read the runner's final summary block only. Fail on its other failure lines. Turn off the local git settings in the script. Pass the command with no outer expansion. Add a test for each case.

## Why Deferred

Each gap rates low, and CI runs the full suite on the pull request head.
