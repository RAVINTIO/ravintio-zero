---
title: "Requirement: REQ-001 - refresh stale worktree"
summary: "A restarted step with no commits of its own moves to the current initiative ref."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-001 - refresh stale worktree

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000622-restart-refreshes-stale-worktree
**Source:** US-001
**Priority:** must-have

## User Story

As the coordinator, I want a restarted step to start from the current chart, so that a late chart edit reaches it.

## Functional Requirements
- When the driver reuses a step worktree, it fast-forwards the worktree head to the initiative ref if the head is an ancestor of that ref.
- If the head already equals the ref, or the step holds commits of its own, the driver changes nothing and prints nothing.
- After a fast-forward the driver prints `I-C Run: Refreshed: step {n} worktree moved to the initiative branch`.
- If the fast-forward fails, the driver prints `I-C Run: Blocked:` with the step and the git error, then stops.

## Acceptance Criteria
- [ ] AC-1: a stale worktree moves to the ref
  - Given a step worktree with no commits of its own and a head behind the initiative ref
  - When the driver restarts the step
  - Then the session starts on the initiative ref and the driver prints one `Refreshed:` line
- [ ] AC-2: own commits stay
  - Given a step worktree that holds a commit the initiative ref lacks
  - When the driver restarts the step
  - Then the head stays and the driver prints no `Refreshed:` line
- [ ] AC-3: a failed fast-forward stops the run
  - Given a fast-forward that git refuses
  - When the driver restarts the step
  - Then the driver prints `I-C Run: Blocked:` with the step and the git error and starts no session

## Dependencies
- None
