---
title: "Requirement: REQ-005 - failed-mktemp"
summary: "As a suite, I stop with a failure when `mktemp` returns nothing, so that I never run in the current folder or "
status: "active"
version: "0.153.0"
---
# Requirement: REQ-005 - failed-mktemp

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000614-step-temp-variable
**Source:** US-005
**Priority:** must-have

## User Story

As a suite, I stop with a failure when `mktemp` returns nothing, so that I never run in the current folder or in `/`.

## Functional Requirements
- `commit_workspace_pack` and each `make_workspace` helper stop the suite when the workspace path is empty or is not a folder.
- `test-0000034-req-001` does the same before its `git init` and its `grep -rl`.

## Acceptance Criteria
- [ ] AC-1: an empty workspace stops the suite
  - Given `mktemp` returns nothing
  - When a workspace helper runs
  - Then the suite exits non-zero and prints a line that names the failed call
- [ ] AC-2: nothing runs outside the workspace
  - Given `mktemp` returns nothing
  - When the suite stops
  - Then it made no commit and ran no `grep` outside a workspace

## Dependencies
- ADR-0352 and its driver and runner code.
