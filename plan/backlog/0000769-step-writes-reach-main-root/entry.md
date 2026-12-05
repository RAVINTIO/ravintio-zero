---
title: "Backlog Entry: 0000769 - A step session can write into the main working tree"
summary: "gate-write passes a target outside the step worktree, so a mistyped path lands in the main root."
status: "open"
priority: "medium"
theme: "guards"
---
# Backlog Entry: 0000769 - A step session can write into the main working tree

**Source feature:** 0000736-never-reword-past-a-guard

**Source phase:** P4

**Deferral source:** discovered mid-flight

**Date filed:** 2026-12-05

**Source retrospective:** `plan/retrospectives/0000736-never-reword-past-a-guard-2026-12-05.md`

---

## Problem

Step 3 of initiative 0000733 ran in `plan/.initiative-worktrees/step-3/`. Two Write calls used a path under the main root and dropped the worktree part. `gate-write` passed both, because targets outside the project pass. The calls created an empty `plan/current/.unused` and an empty `plan/.ci-wait-0000736.sh` in the main root. The step removed both files at once.

A non-empty file there could change the coordinator's tree or block the driver.

## Suggested Action

When `RAVINTIO_INITIATIVE_STEP` is `1`, make `gate-write` block a write under `RAVINTIO_INITIATIVE_ROOT` that falls outside the step worktree. This tightens the guard.

## Why Deferred

The fix edits a hook, outside the scope of the hook block rule.
