---
title: "Requirement: REQ-002 - queue green archived pr"
summary: "The driver queues an open, green, archived step PR when the session wrote no ready file."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-002 - queue green archived pr

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000622-restart-refreshes-stale-worktree
**Source:** US-002
**Priority:** must-have

## User Story

As the coordinator, I want the driver to queue a green archived PR, so that nobody writes `ready` by hand.

## Functional Requirements
- When a step session ends with no `ready` file, the driver looks up the open PR of `feat/{feature-id}` before it resumes the step.
- The driver writes `ready` with that PR number if all of these hold:
  - Exactly one open PR exists, and its base is the initiative branch.
  - The PR lists at least one check, and every check passed.
  - The PR files hold no path under `plan/current/`.
- The driver prints one line that names the step, the PR, and the reason.
- In every other case the resume rule stays as it is.

## Acceptance Criteria
- [ ] AC-1: a green archived PR reaches the queue
  - Given a step that ends with no `ready` file and an open, green PR with no `plan/current/` file
  - When the driver reads the step result
  - Then the driver writes `ready`, prints one line with the step, the PR, and the reason, and starts no resume
- [ ] AC-2: a check that is not green still resumes
  - Given an open PR with a failing, pending, or missing check, or a base other than the initiative branch
  - When the step ends with no `ready` file
  - Then the driver resumes the step as before
- [ ] AC-3: an unarchived PR still resumes
  - Given an open, green PR whose files hold a path under `plan/current/`
  - When the step ends with no `ready` file
  - Then the driver resumes the step as before

## Dependencies
- REQ-001 edits the same script, so the units run in order
