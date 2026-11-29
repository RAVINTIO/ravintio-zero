---
title: "Requirement: REQ-002 - runner-step-tmp"
summary: "As the test runner, I make my run folder under `$RAVINTIO_STEP_TMP` if it names an existing folder, so that su"
status: "active"
version: "0.153.0"
---
# Requirement: REQ-002 - runner-step-tmp

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000614-step-temp-variable
**Source:** US-002
**Priority:** must-have

## User Story

As the test runner, I make my run folder under `$RAVINTIO_STEP_TMP` if it names an existing folder, so that suite scratch stays in the worktree.

## Functional Requirements
- `run-tests.sh` makes its run folder with `mktemp -d` under `$RAVINTIO_STEP_TMP` when that variable names an existing folder.
- Otherwise the runner keeps its current behaviour.

## Acceptance Criteria
- [ ] AC-1: suites get a TMPDIR under the step folder
  - Given `RAVINTIO_STEP_TMP` names an existing folder and `TMPDIR` names another
  - When the runner starts a suite
  - Then the suite sees a `TMPDIR` below `RAVINTIO_STEP_TMP`
- [ ] AC-2: no variable keeps today's behaviour
  - Given `RAVINTIO_STEP_TMP` is unset, or names a missing folder
  - When the runner starts a suite
  - Then the suite sees a `TMPDIR` below the caller's `TMPDIR`

## Dependencies
- ADR-0352 and its driver and runner code.
