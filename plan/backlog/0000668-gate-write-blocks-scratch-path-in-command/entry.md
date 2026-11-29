---
title: "Backlog Entry: 0000668 - gate-write blocks a command that names the scratch folder by its literal path"
summary: "A step command that names a path under the scratch folder fails the gate-write check, and the step must retype it with the environment variable."
status: "open"
priority: "low"
theme: "hooks"
---
# Backlog Entry: 0000668 - gate-write blocks a command that names the scratch folder by its literal path

**Source feature:** 0000627-plan-names-both-test-trees

**Source phase:** P3

**Deferral source:** discovered mid-flight

**Date filed:** 2026-11-29

---

## Problem

In step 14 of initiative 0000613, a P3 command wrote the suite output to `.t/p3.out`. The `gate-write` hook blocked the whole command with `Path '.t/p3.out' is not covered by the confirmed design`. The same command with `$RAVINTIO_STEP_TMP/p3.out` passed. The hook treats the scratch folder as a design path when a command spells it out. The P0 text names no rule for this.

## Suggested Action

Make `gate-write` allow the folder that `RAVINTIO_STEP_TMP` names. Or tell the P0 baseline and P3 clean-clone rules to write scratch output through `$RAVINTIO_STEP_TMP`.

## Why Deferred

The fix edits a hook or its guidance outside the scope of the plan cause change.

Source retrospective: `plan/retrospectives/0000627-plan-names-both-test-trees-2026-11-29.md`.
