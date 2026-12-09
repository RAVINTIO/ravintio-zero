---
title: "Requirement: REQ-002 - resolve shared files and renumber ids"
summary: "The restart merge resolves conflicts on shared files and renumbers ids that the step and the tip both took."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-002 - resolve shared files and renumber ids

**Feature:** 0000740-restart-merges-initiative-tip
**Source:** US-001
**Priority:** must-have

## User Story

As the human on the loop, I see the restart merge clear shared-file conflicts and id collisions, so that the step skips a hand merge.

## Functional Requirements

- The merge runs `coordinator-merge.mjs`, which resolves conflicts on the shared files and rebuilds the backlog index and counters.
- After the merge, the driver runs `id-collisions.mjs` on the merge commit and commits any renumber.

## Acceptance Criteria

- [ ] AC-1: shared file conflict
  - Given an own commit and a tip commit that both change `plan/backlog/.next-id`
  - When the driver restarts the step
  - Then the counter holds the higher value and the worktree holds no merge in progress
- [ ] AC-2: id collision
  - Given an own commit and a tip commit that add a backlog entry under one id
  - When the driver restarts the step
  - Then the step entry holds a new id and a commit records the renumber

## Dependencies

- REQ-001.
