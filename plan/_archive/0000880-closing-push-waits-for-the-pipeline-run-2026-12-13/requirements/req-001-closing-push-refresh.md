---
title: "Requirement: REQ-001 - Closing push refresh"
summary: "The step merges the initiative branch and rebuilds shared files before the closing push."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-001 - Closing push refresh

**Skill:** [plan](../../../ravintio-zero/skills/ravintio-plan/SKILL.md)
**Feature:** 0000880-closing-push-waits-for-the-pipeline-run
**Source:** US-001
**Priority:** must-have

## User Story

As a step, I merge the base and rebuild shared files first, so that the backlog index is never stale. (0000822)

## Functional Requirements
- Item 6 of I-D Advance gains rule `rm-advance-closing-refresh`. Before the closing push, the step runs `git fetch origin`. If `origin/initiative/{id}-{slug}` is not an ancestor of `HEAD`, the step merges it.
- After that merge, the step runs `id-collisions.mjs` and `backlog-index.mjs` and commits what they change. It then pushes once.
- Item 7 keeps "push nothing" after a failed check.
- The ship step text in `ship-steps.md` repeats the refresh.

## Acceptance Criteria
- [ ] AC-1: The rule names the refresh
  - Given the roadmap standards
  - When a suite reads rule `rm-advance-closing-refresh`
  - Then it names `git fetch origin`, the merge of the initiative branch, `id-collisions.mjs`, and `backlog-index.mjs`
- [ ] AC-2: Item 7 keeps push nothing
  - Given the roadmap standards
  - When a suite reads item 7 of I-D Advance
  - Then it still says to push nothing after a failed check
- [ ] AC-3: The ship step mirrors the rule
  - Given `ship-steps.md`
  - When a suite reads the closing push step
  - Then it names the refresh before the closing push

## Dependencies
- None.
