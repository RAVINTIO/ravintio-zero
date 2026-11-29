---
title: "Requirement: REQ-001 - keep uncommitted worktrees"
summary: "Cleanup removes a worktree without --force and keeps one that holds uncommitted or untracked files."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-001 - keep uncommitted worktrees

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000618-cleanup-keeps-dirty-worktrees
**Source:** US-001
**Priority:** must-have

## User Story

As a maintainer, I want delivery cleanup to keep a worktree with uncommitted files, so that no step loses unsaved work.

## Functional Requirements
- `removeWorktrees` runs `git worktree remove` without `--force`.
- Before removal, the script runs `git status --porcelain` in the worktree. Output means the worktree holds uncommitted or untracked files.
- Ignored files, such as `.t/`, give no output, so they do not keep a worktree.
- A kept worktree prints `I-E Delivery: Kept: {path} has uncommitted files`, where `{path}` is `plan/.initiative-worktrees/{name}`.
- If `git status` fails, the script keeps the worktree and prints `I-E Delivery: Kept: {path}: {error}`.

## Acceptance Criteria
- [ ] AC-1: an uncommitted file keeps the worktree
  - Given a step worktree holds an untracked or modified file
  - When the cleanup runs
  - Then the worktree stays and the script prints the `has uncommitted files` line
- [ ] AC-2: an ignored file does not keep the worktree
  - Given a step worktree holds only a file that `.gitignore` lists
  - When the cleanup runs
  - Then the script removes the worktree
- [ ] AC-3: a failed git check keeps the worktree
  - Given `git status` or `git rev-list` fails in a folder under `plan/.initiative-worktrees/`
  - When the cleanup runs
  - Then the folder stays and the script prints a `Kept:` line with the error

## Dependencies
- None
