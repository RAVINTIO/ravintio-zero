---
title: "Backlog Entry: 0000907 - Suites that read a changed file"
summary: "A step edits a doc, fixture, or test and cannot see which suites read it, so CI finds the break."
status: "open"
priority: "medium"
theme: "tooling"
---
# Backlog Entry: 0000907 - Suites that read a changed file

**Source feature:** 0000891-build-log-mark-script-and-template

**Source phase:** P4

**Deferral source:** discovered mid-flight

**Date filed:** 2026-12-13

---

## Problem

Step 0000891 edited `docs/how-zero-works.md` and added a suite. CI then failed `test-0000646-req-001-how-zero-works.sh`, `test-0000753-req-001-trace-process-reference.sh`, and `test-0000639-req-001-grep-q-pipefail-style.sh`. The chart leaves the full run to CI, so no local run named those suites. See `plan/retrospectives/0000891-build-log-mark-script-and-template-2026-12-13.md`.

## Suggested Action

Add a script that takes a changed path and lists the suites that read it. P2 and P4 then run that list before the closing push.

## Why Deferred

The script needs its own design. It is outside the mark script scope of step 0000891.
