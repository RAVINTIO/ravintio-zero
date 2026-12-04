---
title: "Backlog Entry: 0000694 - size a step with the check's own scan"
summary: "A hit count from a loose search understated the work in 0000639, so the plan counted the wrong files."
status: "open"
priority: "low"
theme: "pipeline"
---
# Backlog Entry: 0000694 - size a step with the check's own scan

**Source feature:** 0000639-grep-q-pipefail-check
**Source phase:** P4
**Deferral source:** retrospective plan/retrospectives/0000639-grep-q-pipefail-check-2026-11-30.md
**Date filed:** 2026-11-30

---

## Problem

The entry for 0000597 said 58 suites hold the pattern. The P0 search found 110 lines in 61 suites. The style test scan found 122 pipes in 64 files, including 3 regression copies. The plan and the discovery record named the smaller counts, so the execution plan listed the wrong set of files.

## Suggested Action

When a step adds a check that scans files, write the check first and size the step from its output. The plan scan can run the check's own scanner on the base commit and list each file.

## Why Deferred

The fix changes the plan skill, which is outside a test-only step.

## Source retrospective

`plan/retrospectives/0000639-grep-q-pipefail-check-2026-11-30.md`
