---
title: "Requirement: REQ-005 - guard-suite-under-temp"
summary: "Requirement REQ-005 of 0000901-suite-fixes."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-005 - guard-suite-under-temp

**Feature:** 0000901-suite-fixes
**Source:** US-005
**Priority:** should-have

## User Story

As a maintainer, I run a clean clone, so that the worktree guard suite passes under system temp.

## Functional Requirements

- The change meets each criterion below in both pack trees.

## Acceptance Criteria

- [ ] AC-1: passes under system temp
  - Given a copy of the pack under `/tmp`
  - When the worktree guard suite runs there
  - Then it passes
- [ ] AC-2: no leftover folder
  - Given that same run
  - When it ends
  - Then no `gw842-` folder from it stays in the home folder

## Dependencies

- none
