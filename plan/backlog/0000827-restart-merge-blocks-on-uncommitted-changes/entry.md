---
title: "Backlog Entry: 0000827 - A restart merge stops a step that holds uncommitted tracked changes"
summary: "The restart merge runs coordinator-merge.mjs, which refuses a worktree with uncommitted tracked changes, so such a step stops at restart."
status: "open"
priority: "low"
theme: "initiative"
---
# Backlog Entry: 0000827 - A restart merge stops a step that holds uncommitted tracked changes

**Source feature:** 0000740-restart-merges-initiative-tip

**Source phase:** P3

**Deferral source:** discovered mid-flight

---

## Problem

Step 7 made a restart merge the initiative tip into a step worktree that holds commits of its own. The merge runs `coordinator-merge.mjs`, which exits 1 when the worktree holds uncommitted changes to tracked files. A step that stopped with such changes now ends the restart with `I-C Run: Blocked: step {n} worktree could not merge the initiative branch`. Before the change, the step resumed with the changes in place.

## Wanted outcome

- A restart with uncommitted tracked changes commits them before the merge. Or it skips the merge and prints a line that says so.
- The choice keeps the changes and never discards them.

## Tests

- A fixture worktree with one own commit, one uncommitted tracked edit, and a newer tip ends with the edit kept and a printed outcome.

## Why Deferred

The initiative chart fixes the stop for a conflict outside the shared files. It names no rule for a dirty worktree, so the stop stays until a human picks the outcome.
