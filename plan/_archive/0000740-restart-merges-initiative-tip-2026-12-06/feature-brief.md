---
title: "Feature Brief - A restart merges the initiative tip"
summary: "The driver merges the initiative tip into a restarted step worktree that holds commits of its own."
status: "approved"
version: "0.1.0"
---
# Feature Brief - A restart merges the initiative tip

**Feature ID:** 0000740-restart-merges-initiative-tip

## Business Goal

The driver fast-forwards a restarted step worktree only when the step holds no commit of its own. A step with one commit stays behind the initiative tip, so scripts that later steps added are missing. The driver merges the tip instead, so the step starts current.

## Features

| Feature | User Stories | Priority | Wave |
|---------|-------------|----------|------|
| Restart merge | As the human on the loop, I see a restarted step start on the initiative tip with its own commits kept, so that no step runs against stale scripts | must-have | 1 |

## Source

Backlog entry 0000688, source feature 0000655. Step 34 of initiative 0000613 restarted with one commit, stayed 6 merges behind, and then hit conflicts in `plan/backlog/.next-id` and `plan/backlog/index.md`.

## Stack

| Concern | Decision |
|---------|----------|
| Language | Node ESM driver, Bash tests |
| CI | GitHub Actions |
| Build target | local |

## Scope Boundaries

### In Scope

- `refreshWorktree` in `initiative-run.mjs`, in both pack trees
- Tests for the restart merge, and the pin in the 0000622 suite
- The `driver-refresh-worktree` rule and the docs that describe it
- Filing the nine queue items that name step 7

### Out of Scope

- The merge queue, `coordinator-merge.mjs`, `shared-files.mjs`, and `id-collisions.mjs`
- A first start of a step worktree
- A restart that needs no change

### Deferred

- Nothing deferred

## Scenario Paths

**Happy path:** A restarted worktree holds one own commit and the tip has moved. The driver merges the tip, keeps the commit, and prints a `Merged:` line.

**First-run path:** The driver cuts a new worktree from the tip, so no merge runs.

**Error / sad path:** The merge conflicts outside the shared files. The driver aborts the merge, leaves the worktree as it was, and stops with a `Blocked:` line that names the files.

**Cross-session continuity:** The merge commit stays on the step branch. A second restart finds the head current and prints nothing.

## Acceptance Criteria

- [ ] A fixture worktree with one own commit and a newer tip ends with the tip as an ancestor and the own commit kept
- [ ] A conflict on a shared file resolves, and the run goes on
- [ ] The driver renumbers an id that the step and the tip both took
- [ ] A conflict outside the shared files stops the step with a `Blocked:` line, and the worktree holds no merge in progress
- [ ] A worktree with no own commit still fast-forwards with the `Refreshed:` line
- [ ] A worktree already on the tip prints nothing
