---
title: "Requirement: REQ-001 - driver-step-tmp"
summary: "As the driver, I set `RAVINTIO_STEP_TMP={worktree}/.t` for each step session, so that the session has a folder"
status: "active"
version: "0.153.0"
---
# Requirement: REQ-001 - driver-step-tmp

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000614-step-temp-variable
**Source:** US-001
**Priority:** must-have

## User Story

As the driver, I set `RAVINTIO_STEP_TMP={worktree}/.t` for each step session, so that the session has a folder name that Claude Code does not replace.

## Functional Requirements
- The driver adds `RAVINTIO_STEP_TMP` to the session environment, next to `TMPDIR` and `GIT_CEILING_DIRECTORIES`.
- The value is the `.t` folder that `privateTemp` makes.

## Acceptance Criteria
- [ ] AC-1: the session sees the variable
  - Given a step session that starts under the driver with a stub claude
  - When the stub records its environment
  - Then `RAVINTIO_STEP_TMP` equals `{worktree}/.t`
- [ ] AC-2: the other variables stay
  - Given the same session
  - When the stub records its environment
  - Then `TMPDIR` and `GIT_CEILING_DIRECTORIES` still equal `{worktree}/.t`

## Dependencies
- ADR-0352 and its driver and runner code.
