---
title: "Requirement: REQ-004 - Workflow text bans"
summary: "The workflow job cause greps the tests for each name that a workflow edit adds."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-004 - Workflow text bans

**Skill:** [plan](../../skills/ravintio-plan/SKILL.md)
**Feature:** 0000890-plan-rules-for-guards-and-p3-runs
**Source:** US-004 (backlog 0000816)
**Priority:** must-have

## User Story

As a plan author, I grep the tests for each name that a workflow edit adds. The scan then finds a suite that bans that text.

## Functional Requirements
- `piv-cause-workflow-job` keeps its grep for `ravintio.yml`.
- The cause also says to list each file name, script name, and variable name that the edit adds.
- The cause says to grep `ravintio-zero/tests/` for each added name, because a suite can ban text in every workflow and never name `ravintio.yml`.
- The cause sits in `references/test-impact-causes.md`.

## Acceptance Criteria
- [ ] AC-1: Added names
  - Given the reference file in both trees
  - When `rule_text piv-cause-workflow-job` runs
  - Then the text holds `file name`, `script name`, and `variable name`
- [ ] AC-2: Grep of the tests
  - Given the same rule text
  - When the suite reads it
  - Then the text holds `ravintio-zero/tests/` and `each added name`
- [ ] AC-3: Existing pins hold
  - Given the edited reference file
  - When `test-0000355-req-003-workflow-marker.sh` and `test-0000562-req-001-003-pack-file-edit-cause.sh` run
  - Then every assertion passes

## Dependencies
- None.
