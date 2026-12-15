---
title: "Backlog Entry: 0000923 - Baseline output folder resolves inside the worktree"
summary: "Rule p0-start-baseline names a folder from mktemp -d in TMPDIR, but a step TMPDIR sits in the worktree where gate-write blocks it before the design exists."
status: "open"
priority: "medium"
theme: "pipeline"
---
# Backlog Entry: 0000923 - Baseline output folder resolves inside the worktree

**Source feature:** 0000895-p0-start-order-and-baseline-timing

**Source phase:** P0

**Deferral source:** discovered mid-flight

**Date filed:** 2026-12-15

**Source retrospective:** `plan/retrospectives/0000895-p0-start-order-and-baseline-timing-2026-12-15.md`

---

## Problem

Rule `p0-start-baseline` tells the step to save the baseline output in a folder from `mktemp -d` in `$TMPDIR`. In a step session the driver sets `TMPDIR` to `{worktree}/.t`. The redirect then writes inside the worktree, and `gate-write` blocks it with "No confirmed design" because P0 has not written the design yet. Step 19 lost one command and moved the output to a `/tmp` folder. The implement skill says never to write to a hard-coded `/tmp` path, so the two rules conflict.

## Suggested Action

Name one sanctioned folder for the baseline output that `gate-write` allows before the design exists. Say so in rule `p0-start-baseline`, and add a suite case that pins the folder name.

## Why Deferred

The step's scope was the P0 write order, the run file check, the suite run lines, and the CI baseline. The fix needs a choice between a `gate-write` allowance and a different folder.
