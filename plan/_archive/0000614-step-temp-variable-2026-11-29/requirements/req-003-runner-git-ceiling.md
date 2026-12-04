---
title: "Requirement: REQ-003 - runner-git-ceiling"
summary: "As the test runner, I set `GIT_CEILING_DIRECTORIES` to the run folder, so that a suite that expects no git rep"
status: "active"
version: "0.153.0"
---
# Requirement: REQ-003 - runner-git-ceiling

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000614-step-temp-variable
**Source:** US-003
**Priority:** must-have

## User Story

As the test runner, I set `GIT_CEILING_DIRECTORIES` to the run folder, so that a suite that expects no git repo sees none.

## Functional Requirements
- `run-tests.sh` exports `GIT_CEILING_DIRECTORIES` with the run folder when it makes one.
- A suite in the run folder finds no git repo above it, even when the run folder sits inside a worktree.

## Acceptance Criteria
- [ ] AC-1: the ceiling names the run folder
  - Given the runner made a run folder
  - When a suite reads `GIT_CEILING_DIRECTORIES`
  - Then it equals the run folder
- [ ] AC-2: no repo above the run folder
  - Given the run folder sits inside a git worktree
  - When a suite runs `git rev-parse` in a new folder under it
  - Then git reports no repository

## Dependencies
- ADR-0352 and its driver and runner code.
