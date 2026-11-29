---
title: "Backlog Entry: 0000677 - A step reserves ids from a counter that parallel steps have passed"
summary: "A step worktree reads plan/backlog/.next-id from its own branch, so its ids collide with ids that other steps spent."
status: "open"
priority: "medium"
theme: "initiative"
---
# Backlog Entry: 0000677 - A step reserves ids from a counter that parallel steps have passed

**Source feature:** 0000622-restart-refreshes-stale-worktree

**Source phase:** P4 Ship

**Deferral source:** discovered mid-flight, named in `plan/retrospectives/0000622-restart-refreshes-stale-worktree-2026-11-29.md`

**Date filed:** 2026-11-29

---

## Problem

Step 9 reserved the ids 0000671 and 0000672 for two queue items at the start of P0. Other steps had spent both ids, and ADR 0361 too, because the step worktree held an old `.next-id`. The step found the clash only at the base merge. It then renumbered its entries and ADR by hand in the files it had written.

## Suggested Action

Before a step reserves an id, `reserve-id.mjs` merges the higher value of `origin/{initiative branch}` into the local counter. Or the driver fast-forwards the worktree before the step starts, which step 9 now does for a restarted step only.

## Why Deferred

The step fixed its own ids. A change to `reserve-id.mjs` is a separate step.
