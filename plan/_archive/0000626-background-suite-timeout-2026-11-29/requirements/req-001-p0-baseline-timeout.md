---
title: "Requirement: REQ-001 - P0 baseline timeout"
summary: "Step 4 of Discovery Start Actions names a background timeout of 7200000."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-001 - P0 baseline timeout

**Skill:** [plan](../../../ravintio-zero/skills/ravintio-plan/SKILL.md)
**Feature:** 0000626-background-suite-timeout
**Source:** US-001
**Priority:** must-have

## User Story

As a maintainer, I want step 4 to name a `timeout` of 7200000, so that a 25-minute run ends with its own result.

## Functional Requirements
- Step 4 of `orchestrator-p0-start-actions.md` holds a sub-bullet that names a background `timeout` of 7200000 for the baseline suite run.
- The sub-bullet gives the reason: a background command stops at 10 minutes and the suite needs about 25.
- Both trees hold the same text, and no existing line of step 4 changes.

## Acceptance Criteria
- [ ] AC-1: Timeout named
  - Given the P0 start actions reference in either tree
  - When a reader looks up rule `p0-start-baseline`
  - Then it names a background `timeout` of 7200000
- [ ] AC-2: Existing wait text kept
  - Given the same rule
  - When a reader looks for the wait text
  - Then it still names the end marker and the process id, and it still bans `pgrep -f`

## Dependencies
- None
