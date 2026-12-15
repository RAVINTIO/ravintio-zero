---
title: "Requirement: REQ-005 - Step log guard in the new test file cause"
summary: "The new test file cause lists the suite that guards the step logs."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-005 - Step log guard in the new test file cause

**Skill:** [plan](../../skills/ravintio-plan/SKILL.md)
**Feature:** 0000887-plan-scan-causes-for-anchors-and-living-docs
**Source:** US-005 (backlog 0000783)
**Priority:** must-have

## User Story

As a plan author, I list the step log guard suite for a new test file, so that names do not clash.

## Functional Requirements
- `piv-cause-new-test-file` lists `test-0000314-req-003-suite-keeps-step-logs.sh`.
- The text says that the suite reads every suite for a command that removes `$LOGS`.
- The bullet keeps its key terms `Non-suite file`, `Source copy`, `run-tests.sh`, and `run-tests.ps1`.

## Acceptance Criteria
- [ ] AC-1: Guard suite named
  - Given the reference file in both trees
  - When `rule_text piv-cause-new-test-file` runs
  - Then the text holds `test-0000314-req-003-suite-keeps-step-logs.sh` and `$LOGS`
- [ ] AC-2: Existing pins hold
  - Given the edited bullet
  - When `test-0000627-req-001-new-test-source-copy.sh` runs
  - Then every assertion passes

## Dependencies
- The suite `test-0000314-req-003-suite-keeps-step-logs.sh` exists.
