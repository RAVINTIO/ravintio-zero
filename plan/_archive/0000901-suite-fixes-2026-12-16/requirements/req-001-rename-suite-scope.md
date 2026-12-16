---
title: "Requirement: REQ-001 - rename-suite-scope"
summary: "Requirement REQ-001 of 0000901-suite-fixes."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-001 - rename-suite-scope

**Feature:** 0000901-suite-fixes
**Source:** US-001
**Priority:** should-have

## User Story

As a step session, I run the full suite in a worktree, so that scratch copies under `.t/` don't fail the rename suite.

## Functional Requirements

- The change meets each criterion below in both pack trees.

## Acceptance Criteria

- [ ] AC-1: scratch copy ignored
  - Given a file under `.t/` that holds the old name
  - When the rename suite runs
  - Then it passes
- [ ] AC-2: live file still found
  - Given a live file outside `.t/` that holds the old name
  - When the rename suite runs
  - Then it fails

## Dependencies

- none
