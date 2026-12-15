---
title: "Requirement: req-003 - The security review runs before the P3 full suite"
summary: "The security review runs before the P3 full suite."
status: "active"
version: "0.1.0"
---
# Requirement: req-003 - The security review runs before the P3 full suite

**Skill:** [plan](../../../ravintio-zero/skills/ravintio-plan/SKILL.md)
**Feature:** 0000894-docs-pass-and-validate-order
**Source:** US-003
**Priority:** must-have

## User Story

As a step agent, I run the security review before the P3 suite, so that the suite runs on the final commit.

## Functional Requirements

- The validate skill finishes the security review and its fixes before it starts or reuses a full run.
- The fast batch starts the full suite after the security review ends.

## Acceptance Criteria

- [ ] AC-1: Standard order
  - Given the validate skill at standard speed
  - When a reader checks the Test step
  - Then it says the security review and its fixes end before a full run or a reuse check
- [ ] AC-2: Fast batch order
  - Given the validate skill at fast speed
  - When the skill lists batch 1
  - Then batch 1 holds execution verification and the security review, and the full suite starts after them
- [ ] AC-3: Wait rule kept
  - Given the rule `orc-p3-fast-suite-wait`
  - When a reader checks it
  - Then it still names the end marker, the process id, and the ban on `pgrep -f`

## Dependencies

- Backlog entry 0000773.
