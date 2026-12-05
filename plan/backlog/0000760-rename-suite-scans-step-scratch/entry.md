---
title: "Backlog Entry: 0000760 - The rename suite scans the step scratch folder"
summary: "A full suite run in a step worktree fails the rename suite, because its search reads the scratch copies under .t."
status: "open"
priority: "medium"
theme: "testing"
---
# Backlog Entry: 0000760 - The rename suite scans the step scratch folder

**Source feature:** 0000738-reserve-ids-against-base

**Source phase:** P2

**Deferral source:** discovered mid-flight

**Date filed:** 2026-12-05

---

## Problem

`ravintio-zero/tests/test-0000031-req-001-rename.sh` searches the whole repo for the old pack name. It doesn't exclude the step scratch folder `.t/`. The test runner puts its run folder under `RAVINTIO_STEP_TMP`, which a step worktree places at `.t/`. A full suite run in the worktree failed the check with 171 files. The suite passed alone after the run. A trace file under `.t/` also raised the count to 1.

## Suggested Action

Exclude `.t/` from the search, or search tracked files only with `git grep`. Check other suites that search the whole repo.

## Why Deferred

The suite is outside the scope of the id change. CI runs in a clean checkout and doesn't see the fault.
