---
title: "Feature Brief - Cleanup keeps worktrees with unsaved work"
summary: "initiative-cleanup.mjs keeps a step worktree that holds uncommitted files or unpushed commits, and prints a Kept line."
status: "approved"
version: "0.1.0"
---
# Feature Brief - Cleanup keeps worktrees with unsaved work

**Feature ID:** 0000618-cleanup-keeps-dirty-worktrees

## Business Goal

`initiative-cleanup.mjs` removes each step worktree with `git worktree remove --force`. The flag drops uncommitted and untracked files. In initiative 0000544, steps 36 and 37 ended with committed but unpushed work. A step that ends with uncommitted work would lose it at delivery. This step makes the script keep such a worktree.

## Features

| Feature | User Stories | Priority | Wave |
|---------|-------------|----------|------|
| Keep worktrees with unsaved work | As a maintainer, I want delivery cleanup to keep a worktree with unsaved work, so that no step loses uncommitted or unpushed work. | must-have | 1 |

## Waves

One wave.

## Source

Backlog entry 0000610, pulled in from the step 5 row.

## Scope Boundaries

### In Scope
- The removal change in `initiative-cleanup.mjs` in both pack trees.
- One regression test in each test tree.
- The doc lines that say cleanup removes each worktree.

### Out of Scope
- Moving the logs and control folders, queue reporting, and the lock check.

### Deferred
- Nothing deferred.

## Scenario Paths

- Happy path: cleanup removes a clean, pushed worktree and keeps one with unsaved work.
- First-run path: a repo with no `origin` remote removes a clean worktree.
- Error path: a failed git check keeps the worktree and names the error.
- Cross-session continuity: a kept worktree stays on disk, so a later session finds the work.

## Acceptance Criteria

- [ ] The script runs `git worktree remove` without `--force`.
- [ ] A worktree with an uncommitted or untracked file stays, and the script prints `Kept: {path} has uncommitted files`.
- [ ] A worktree with unpushed commits stays, and the script prints `Kept: {path} has unpushed commits`.
- [ ] A clean, pushed worktree goes, and the final report lists each kept worktree.
