---
title: "Backlog Entry: 0000783 - The new test file cause lists the step log guard"
summary: "A new suite broke the step log guard, and the plan scan did not name that guard."
status: "open"
priority: "medium"
theme: "planning"
---
# Backlog Entry: 0000783 - The new test file cause lists the step log guard

**Source feature:** 0000747-ship-order-and-suite-reuse

**Source phase:** P4

**Deferral source:** discovered mid-flight

**Date filed:** 2026-12-05

Source retrospective: `plan/retrospectives/0000747-ship-order-and-suite-reuse-2026-12-05.md`.

---

## Problem

`test-0000314-req-003-suite-keeps-step-logs.sh` reads every suite for a command that removes `$LOGS`. The new suite of step 14 used that name for a scratch folder. The `New test file` cause of the plan scan does not list the guard, so only the full suite found the clash.

## Suggested Action

Add the guard to the `New test file` cause in `test-impact-causes.md`. Check the line cap of that file first.

## Why Deferred

The change edits a plan reference, which is outside the scope of step 14.
