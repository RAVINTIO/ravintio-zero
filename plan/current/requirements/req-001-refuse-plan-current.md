---
title: "Requirement: REQ-001 - Refuse a head that holds plan/current"
summary: "The queue stops before the merge when the PR head holds a path under plan/current/."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-001 - Refuse a head that holds plan/current

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000615-queue-refuses-unarchived-plan
**Source:** US-001
**Priority:** must-have

## User Story

As the queue, I stop when the PR head holds `plan/current/`, so that an unarchived run never reaches the initiative branch.

## Functional Requirements
- After `merge-queue.mjs run` fetches the base and head, it lists the head tree with `git ls-tree -r --name-only`.
- If any path starts with `plan/current/`, the queue stops with `step {n} PR #{k} still holds plan/current/. Archive the run before the merge.` The driver adds `I-D Advance: Blocked: queue stopped on step {n}` in front of that text.
- A stop makes no commit, no push, and no `gh pr merge` call.
- The check runs before the queue checks the head out.

## Acceptance Criteria
- [ ] AC-1: Head holds plan/current
  - Given a PR head that holds `plan/current/design.md`
  - When the queue runs for that step and PR
  - Then the queue exits 1 and prints the message with the step and PR numbers
- [ ] AC-2: Stop changes nothing
  - Given the same head
  - When the queue stops
  - Then the fake `gh` log holds no `pr merge` call, and the remote branch heads match their values before the run

## Dependencies
- None.
