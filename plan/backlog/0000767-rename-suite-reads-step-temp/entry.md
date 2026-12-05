---
title: "Backlog Entry: 0000767 - The rename suite reads the step temp folder"
summary: "test-0000031-req-001-rename.sh counts old names under .t in a step worktree."
status: "open"
priority: "medium"
theme: "tests"
---
# Backlog Entry: 0000767 - The rename suite reads the step temp folder

**Source feature:** 0000736-never-reword-past-a-guard

**Source phase:** P2

**Deferral source:** discovered mid-flight

**Date filed:** 2026-12-05

---

## Problem

In the P2 full suite run of step 3 of initiative 0000733, `test-0000031-req-001-rename.sh` failed. It counted 171 files that name the old product. The same suite passed when it ran alone, and the baseline run in a clean clone passed.

The suite searches the whole repo and skips `.git`, `.claude`, `_temp`, and `node_modules`. It does not skip `.t`, the step temp folder inside the worktree. Other suites in the same run likely wrote pack copies there. The agent did not capture the 171 paths, so this cause is an inference.

## Suggested Action

Skip `.t` in the search, or search only the files that git tracks. Check other repo-wide searches for the same gap.

## Why Deferred

The fault sits in a suite that step 3 does not change.
