---
title: "Requirement: REQ-003 - repo-root-by-git"
summary: "Requirement REQ-003 of 0000901-suite-fixes."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-003 - repo-root-by-git

**Feature:** 0000901-suite-fixes
**Source:** US-003
**Priority:** should-have

## User Story

As a maintainer, I run either test tree, so that each suite reads the real repo root.

## Functional Requirements

- The change meets each criterion below in both pack trees.

## Acceptance Criteria

- [ ] AC-1: no depth-based path
  - Given the top-level suites of both trees, because `regression/` suites use depth to find the pack folder
  - When the guard suite searches them
  - Then none builds a path from `$ZERO_DIR/..` or `$SCRIPT_DIR/../..`
- [ ] AC-2: guard names the file
  - Given a suite line that sets a root from `$ZERO_DIR/..`
  - When the guard search runs
  - Then it names that file

## Dependencies

- none
