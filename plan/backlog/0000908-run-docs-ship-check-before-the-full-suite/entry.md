---
title: "Backlog Entry: 0000908 - Run the docs ship check before the full suite"
summary: "A docs edit that the ship check demands lands after the full suite and can break a pinned suite."
status: "open"
priority: "medium"
theme: "pipeline-order"
---
# Backlog Entry: 0000908 - Run the docs ship check before the full suite

**Source feature:** 0000878-stop-lines-and-the-step-lifecycle

**Source phase:** P4

**Deferral source:** discovered mid-flight

**Date filed:** 2026-12-13

---

## Problem

`docs-check.mjs ship` first runs at ship Step 3. It can demand a living doc edit after the P2 full suite has passed. In step 0000878 it demanded an edit to `docs/how-zero-works.md`. The edit changed a step that `test-0000753-req-001-trace-process-reference.sh` pins. The suite failed in CI on the first push.

## Suggested Action

Run `docs-check.mjs ship --base {base}` in P2 before the full suite. Fix each `NOT updated` line there, so the suite run covers the doc edit.

## Why Deferred

The change edits the implement skill and the ship order. It needs its own design decision.
