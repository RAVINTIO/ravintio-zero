---
title: "Requirement: REQ-001 - merge the tip into a restarted worktree"
summary: "A restart merges the initiative tip into a step worktree that holds commits of its own."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-001 - merge the tip into a restarted worktree

**Feature:** 0000740-restart-merges-initiative-tip
**Source:** US-001
**Priority:** must-have

## User Story

As the human on the loop, I see a restarted step start on the initiative tip, so that it never runs against missing scripts.

## Functional Requirements

- If the step head lacks the tip and holds a commit of its own, the driver merges the tip into the worktree and prints `I-C Run: Merged: step {n} worktree merged the initiative branch`.
- If the step head has no commit of its own, the driver fast-forwards as before.
- If the head already holds the tip, the driver prints nothing.

## Acceptance Criteria

- [ ] AC-1: own commit and newer tip
  - Given a worktree with one own commit and an initiative tip that moved
  - When the driver restarts the step
  - Then the tip is an ancestor of the head, the own commit stays, and the session starts there
- [ ] AC-2: no own commit
  - Given a worktree with no own commit and a moved tip
  - When the driver restarts the step
  - Then the head equals the tip and the driver prints the `Refreshed:` line
- [ ] AC-3: head already current
  - Given a worktree whose head holds the tip
  - When the driver restarts the step
  - Then the driver prints no `Refreshed:` or `Merged:` line

## Dependencies

- None.
