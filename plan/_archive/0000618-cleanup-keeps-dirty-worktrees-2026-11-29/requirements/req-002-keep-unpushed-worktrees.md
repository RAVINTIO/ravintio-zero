---
title: "Requirement: REQ-002 - keep unpushed worktrees"
summary: "Cleanup keeps a worktree whose branch has commits that are not on origin, and removes a clean, pushed one."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-002 - keep unpushed worktrees

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000618-cleanup-keeps-dirty-worktrees
**Source:** US-001
**Priority:** must-have

## User Story

As a maintainer, I want delivery cleanup to keep a worktree with unpushed commits, so that no step loses committed work.

## Functional Requirements
- If `git rev-list` fails, the script keeps the worktree and prints `I-E Delivery: Kept: {path}: {error}`. REQ-001 AC-3 covers this path.
- If the worktree branch has an upstream, the script counts commits with `git rev-list --count @{upstream}..HEAD`.
- If the branch has no upstream, the script counts commits that no `origin` ref holds, with `git rev-list --count HEAD --not --remotes=origin`.
- A count above zero keeps the worktree and prints `I-E Delivery: Kept: {path} has unpushed commits`.
- If the repo has no `origin` remote, no push target exists. The script skips the unpushed check and removes a clean worktree.
- A worktree that fails both checks prints the uncommitted line only.
- A clean, pushed worktree goes, and `git worktree list` no longer shows it.

## Acceptance Criteria
- [ ] AC-1: an unpushed commit keeps the worktree
  - Given a clean worktree whose branch holds a commit that `origin` lacks
  - When the cleanup runs
  - Then the worktree stays and the script prints the `has unpushed commits` line
- [ ] AC-2: a clean, pushed worktree goes
  - Given a clean worktree whose branch tip is on `origin`
  - When the cleanup runs
  - Then the folder is gone and `git worktree list` shows only the main tree
- [ ] AC-3: a repo with no origin skips the check
  - Given a repo has no `origin` remote and a clean worktree
  - When the cleanup runs
  - Then the script removes the worktree

## Dependencies
- REQ-001
