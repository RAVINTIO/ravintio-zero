---
title: "Backlog Entry: 0000682 - Baseline run blocked before the design exists"
summary: "Discovery Start Actions put the baseline run before any artifact, but gate-write blocks its output file until the design lists the scratch folder."
status: "open"
priority: "low"
theme: "pack-orchestrator"
---
# Backlog Entry: 0000682 - Baseline run blocked before the design exists

**Source feature:** 0000637-empty-input-criterion

**Source phase:** P0

**Deferral source:** discovered mid-flight

**Date filed:** 2026-11-29

---

## Problem

Step 24 started the baseline run before `design.md` existed, as Discovery Start Actions step 4 says. `gate-write` blocked the write to `.t/baseline.out`. The step wrote the design first, added `.t/` to its component paths, and started the run 2 minutes later. A bare file name after `cd` also failed the same hook.

## Suggested Action

Either let `gate-write` allow `$RAVINTIO_STEP_TMP` before a design exists, or move the baseline start after the design write in step 4 of the start actions.

## Observable condition

A step session starts the baseline run with its output in the scratch folder before `design.md` exists, and the hook allows the write.

## Why Deferred

The fix changes a fail-closed hook or the start-action order. It needs its own design decision.

Source retrospective: `plan/retrospectives/0000637-empty-input-criterion-2026-11-29.md`.
