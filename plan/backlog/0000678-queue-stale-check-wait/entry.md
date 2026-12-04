---
title: "Backlog Entry: 0000678 - The merge queue waits on a check that GitHub lists as in progress"
summary: "The queue waited 15 minutes on a check that stayed in progress after its run had completed. A rerun cleared it."
status: "open"
priority: "low"
theme: "initiative"
---
# Backlog Entry: 0000678 - The merge queue waits on a check that GitHub lists as in progress

**Source feature:** 0000622-restart-refreshes-stale-worktree

**Source phase:** P0 Discovery

**Deferral source:** backlog entry 0000599, split out by step 9 of initiative 0000613

**Date filed:** 2026-11-29

---

## Problem

In the consumer `claude-code-launcher` (pack 0.114.0), the merge queue waited 15 minutes on a check that GitHub still listed as in progress. The workflow run had already completed. A rerun cleared the check.

## Suggested Action

When a check stays pending past a time limit, the queue reads the conclusion of the workflow run. It treats a completed run with a passing conclusion as passed.

## Why Deferred

Step 9 builds the other gaps of entry 0000599. This gap needs a change to `merge-queue.mjs`, which is outside that step.
