---
title: "Requirement: REQ-001 - test pre-flight"
summary: "P2 runs the test pre-flight after a new test file."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-001 - test pre-flight

**Feature:** 0000743-implement-preflight-and-linters
**Source:** US-001
**Priority:** must-have

## User Story

As the human on the loop, I see P2 check each new test file, so that CI does not fail on an undiscovered file.

## Functional Requirements

- The implement skill holds the rule under the anchor `implement-test-preflight`.
- The rule applies after P2 adds a file under a `tests/` folder.
- The rule names the pack command with `RAVINTIO_TEST_QUIET=1` and `RAVINTIO_PREFLIGHT_ONLY=1`.
- The rule fixes each `Undiscovered file` line before the commit.

## Acceptance Criteria

- [ ] AC-1: the skill holds the pre-flight rule
  - Given the implement skill
  - When a suite reads the `implement-test-preflight` anchor
  - Then the rule names the `tests/` folder, the pack command, and the commit
- [ ] AC-2: the named command works
  - Given a copy of the pack test runner with a stray file under its folder
  - When the suite runs the command the rule names
  - Then it exits non-zero and prints `Undiscovered file`

## Dependencies

- None.
