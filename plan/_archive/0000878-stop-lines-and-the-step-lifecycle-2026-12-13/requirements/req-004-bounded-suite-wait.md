---
title: "Requirement: REQ-004 - A detached suite has a bounded wait"
summary: "The validate skill names a wait loop with a limit for a detached suite."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-004 - A detached suite has a bounded wait

**Skill:** [validate-and-accept](../../../ravintio-zero/skills/ravintio-validate-and-accept/SKILL.md)
**Feature:** 0000878-stop-lines-and-the-step-lifecycle
**Source:** US-004
**Priority:** must-have

## User Story

As a step agent, I want the validate skill to name a bounded wait for a detached suite, so that no loop runs unbounded. (0000866)

## Functional Requirements
- `ravintio-validate-and-accept/SKILL.md` holds one rule `p3-bounded-wait` after `p3-clean-clone`.
- The rule says that a wait loop for a detached suite names its limit and ends when the limit passes. It says to log the stop as a `Blocked:` line if the suite has not ended by then.
- The skill gains one line and stays under the 1720-line cap.

## Acceptance Criteria
- [ ] AC-1: The rule holds its key terms
  - Given the anchor `p3-bounded-wait`
  - When `rule_text` reads it
  - Then it holds `limit`, `detached suite`, and `Blocked:`
- [ ] AC-2: The cap holds
  - Given the skill files
  - When a suite counts `skills/*/SKILL.md` lines
  - Then the total is at most 1720

## Dependencies
- None.
