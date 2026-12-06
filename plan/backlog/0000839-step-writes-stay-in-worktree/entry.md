---
title: "Backlog Entry: 0000839 - A step writes only inside its own worktree"
summary: "Step 7 wrote a build report to the main working tree through an absolute path, and gate-write let it through."
status: "open"
priority: "high"
theme: "guards"
---
# Backlog Entry: 0000839 - A step writes only inside its own worktree

**Source feature:** 0000740-restart-merges-initiative-tip

**Source phase:** P4

**Deferral source:** coordinator finding on 2026-12-06, initiative 0000733

---

## Problem

At 06:26 on 2026-12-06, step 7 wrote `plan/_archive/0000740-restart-merges-initiative-tip-2026-12-06/build-report.md` with the Write tool. It used the absolute path of the main working tree, not its worktree under `plan/.initiative-worktrees/step-7`. `gate-write` let the write through. The untracked file then blocked the coordinator's pull at 06:44.

A step that writes into the main tree can change files the coordinator or another step owns.

## Guard check

This entry narrows `gate-write`. It refuses more writes and allows none that it refuses today.

## Wanted outcome

- In a step session, `gate-write` refuses a write whose resolved path lies outside the step's worktree, apart from the step's temp folder.
- The refusal names the worktree and the path.
- The plan lists each write route the rule covers: the Write and Edit tools, a redirect, `tee`, and a heredoc.

## Tests

- A suite runs `gate-write` from a step worktree on a main-tree path and checks the refusal.
- A suite checks that a path inside the worktree still passes.

## Why Deferred

The coordinator found it after step 7 merged. The change touches a guard and needs its own step.
