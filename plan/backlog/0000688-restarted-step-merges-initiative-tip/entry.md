---
title: "Backlog Entry: 0000688 - A restarted step with its own commit starts behind the initiative tip"
summary: "Step 34 restarted with one commit of its own, so the driver left it behind the initiative tip and the baseline script was missing."
status: "open"
priority: "medium"
theme: "initiative"
---
# Backlog Entry: 0000688 - A restarted step with its own commit starts behind the initiative tip

**Source feature:** 0000655-route-approval-to-stopped-step

**Source phase:** P0

**Deferral source:** discovered mid-flight

**Date filed:** 2026-11-30

---

## Problem

The driver fast-forwards a restarted worktree only if the step holds no commit of its own (`driver-refresh-worktree`, 0000599). Step 34 held one commit, the queue-filed backlog entry. The worktree stayed 6 initiative merges behind. `ravintio-zero/scripts/baseline-command.mjs` was missing, so P0 could not start the baseline run until the agent merged the initiative branch by hand. That merge hit conflicts on `plan/backlog/.next-id` and `plan/backlog/index.md`, and an id collision on backlog entry 0000682.

## Wanted outcome

- A restart merges the initiative tip into a step worktree that holds its own commits.
- The merge resolves shared files with `shared-files.mjs` and renumbers ids with `id-collisions.mjs`.
- A merge conflict in any other file stops the step with a `Blocked:` line.

## Tests

- A fixture worktree with one own commit and a newer initiative tip ends at the tip with its own commit kept.

## Suggested Action

Extend the refresh in `ravintio-zero/scripts/initiative-run.mjs` from a fast-forward to a merge when the step holds commits. Keep the stop on a conflict outside the shared files.

## Why Deferred

Found at P0 of step 34. The driver lane owns the change, and step 34 edits only standards and skill text.
