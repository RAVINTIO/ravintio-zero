---
title: "Requirement: REQ-003 - Docs for the wait"
summary: "The roadmap standards describe the wait and the block."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-003 - Docs for the wait

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000659-activate-waits-for-first-check
**Source:** US-002
**Priority:** must-have

## User Story

As a coordinator, I read how activation waits for a check, so that I know what a no-check block means.

## Functional Requirements
- The `coord-activate-command` rule names the wait, both variables, and the `Blocked:` stop.
- Both pack trees carry the same text.

## Acceptance Criteria
- [ ] AC-1: Rule text
  - Given the roadmap standards in both trees
  - When a test reads the `coord-activate-command` rule
  - Then it names `RAVINTIO_ACTIVATE_CHECK_WAIT`, `RAVINTIO_ACTIVATE_CHECK_POLL`, and the no-check stop

## Dependencies
- REQ-001, REQ-002
