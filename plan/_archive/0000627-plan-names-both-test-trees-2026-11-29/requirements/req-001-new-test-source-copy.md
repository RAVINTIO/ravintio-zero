---
title: "Requirement: REQ-001 - new test source copy"
summary: "The new test file cause tells the plan to list the src/ravintio-zero/tests/ copy."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-001 - new test source copy

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000627-plan-names-both-test-trees
**Source:** US-001
**Priority:** must-have

## User Story

As a pack maintainer, I want the plan to list the `src/ravintio-zero/tests/` copy of each new test, so that CI passes the sync check.

## Functional Requirements
- The `piv-cause-new-test-file` line in `ravintio-plan/references/test-impact-causes.md` names `src/ravintio-zero/tests/` as a second write target for each new test file.
- The line keeps its labels `New test file` and `Non-suite file`, and its existing greps.
- The edit adds no line to the scan, so the 22-line cap holds.
- Both pack trees hold the same file.

## Acceptance Criteria
- [ ] AC-1: the cause names the source copy
  - Given the plan reads `test-impact-causes.md`
  - When the run adds a test file
  - Then the `piv-cause-new-test-file` rule names `src/ravintio-zero/tests/` and `sync-installed.mjs`
- [ ] AC-2: the scan keeps its size and the trees match
  - Given the edit is in both trees
  - When the new test runs in either tree
  - Then the scan holds 22 lines or fewer and the two copies of the reference are identical

## Dependencies
- None
