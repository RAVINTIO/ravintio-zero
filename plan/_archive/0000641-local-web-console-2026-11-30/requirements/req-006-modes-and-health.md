---
title: "Requirement: REQ-006 - Console supports read-only mode, the gated run view, and health"
summary: "Console supports read-only mode, the gated run view, and health."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-006 - Console supports read-only mode, the gated run view, and health

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000641-local-web-console
**Source:** US-003
**Priority:** should-have

## User Story

As a human on the loop, I choose read-only mode and see a gated run, so that I can watch safely in any repo.

## Functional Requirements
- `--read-only` turns off every control and each POST gets 403.
- With no initiative, the console shows the run in `plan/current/` from its build log, or says no run is active.
- Health holds the free disk space and the size of each worktree and its temp folder.

## Acceptance Criteria
- [ ] AC-1: read-only
  - Given a console started with `--read-only`
  - When the test POSTs a pause
  - Then it gets 403 and no file changes
- [ ] AC-2: gated run view
  - Given a repo with no initiative and a `plan/current/build-log.md` in P2
  - When the console reads the status
  - Then it returns the gated run with phase P2, and with no `plan/current/` it returns `{"run":null}`
- [ ] AC-3: health
  - Given a fixture with two worktrees
  - When the console reads health
  - Then it lists each worktree with a byte size, and the free disk space is a number

## Dependencies
- Depends on REQ-001 and REQ-003.
