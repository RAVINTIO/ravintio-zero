---
title: "Requirement: REQ-001 - Hooks path suite skips in a clone"
summary: "The remove-old-folder suite skips its hooks path check with a named reason when the clone sets none."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-001 - Hooks path suite skips in a clone

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000625-clean-clone-suite-gaps
**Source:** US-001
**Priority:** must-have

## User Story

As a maintainer, I want three suites to pass or skip in a clean clone, so that P3 shows no `new:` failure.

## Functional Requirements
- `test-0000037-req-004-remove-old-folder.sh` reads `core.hooksPath` once.
- If the value is empty, the suite prints a `SKIP:` line that names the reason and runs no assertion for check (b) on the path.
- If the value is not empty, the suite still asserts that it reads `ravintio-zero/hooks`.
- The `CI` skip stays as it is.
- The check that `ravintio-zero/hooks/commit-msg` exists runs in every case.

## Acceptance Criteria
- [ ] AC-1: Clone with no hooks path
  - Given a git repo whose config sets no `core.hooksPath`
  - When the suite runs with `CI` unset
  - Then it exits 0, prints no `FAIL:` line, and prints a `SKIP:` line that names the missing `core.hooksPath`
- [ ] AC-2: Wrong hooks path still fails
  - Given a git repo whose config sets `core.hooksPath` to `other/hooks`
  - When the suite runs with `CI` unset
  - Then it prints a `FAIL:` line for check (b)

## Dependencies
- `ravintio-zero/tests/helpers/assert.sh`
