---
title: "Backlog Entry: 0000663 - Suites find the repo root by git"
summary: "A suite that finds the repo root by a fixed depth fails when CI runs its copy from src/ravintio-zero/tests."
status: "open"
priority: "low"
theme: "tests"
---
# Backlog Entry: 0000663 - Suites find the repo root by git

**Source feature:** 0000617-build-log-marker-order

**Source phase:** P3

**Deferral source:** discovered mid-flight

**Date filed:** 2026-11-29

---

## Problem

The pack keeps each suite in `src/ravintio-zero/tests/` and in `ravintio-zero/tests/`. A suite that finds the repo root with `cd "$ZERO_DIR/.." && pwd` gets the repo root from one tree and `src/` from the other. CI ran the `src/` copy of `test-0000617-req-004-clean-log-passes.sh`. The suite found no archived log, and its first check passed with nothing to check.

`test-0000034-req-005-006-housekeeping.sh` uses the same depth rule. Other suites use `git -C "$SCRIPT_DIR" rev-parse --show-toplevel`.

## Suggested Action

Add a test that fails when a suite sets its repo root with `$ZERO_DIR/..`, and change each match to the `git rev-parse` form. The plan skill's `Path move` cause in the test impact scan could name the rule.

## Why Deferred

The fix touches suites that step 4 does not edit.
