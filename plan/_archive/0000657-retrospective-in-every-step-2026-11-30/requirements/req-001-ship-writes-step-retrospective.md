---
title: "Requirement: REQ-001 - Ship writes a step retrospective"
summary: "Ship in an initiative step writes a retrospective and stops if it writes none."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-001 - Ship writes a step retrospective

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000657-retrospective-in-every-step
**Source:** US-001
**Priority:** must-have

## User Story

As a maintainer, I want ship to write a retrospective in every step, so that each step has a record.

## Functional Requirements
- Rule `rm-ship-retro` requires a record in `plan/retrospectives/` when `RAVINTIO_INITIATIVE_STEP=1`.
- If the skill writes none in an initiative step, ship stops with `Blocked:`.
- Outside an initiative, `Retrospective: none` needs `({reason})`.

## Acceptance Criteria
- [ ] AC-1: Initiative step needs a record
  - Given the ship skill text
  - When a reader looks up rule `rm-ship-retro`
  - Then it requires a record in an initiative step and a `Blocked:` stop if none exists
- [ ] AC-2: Reason for none
  - Given the ship skill text
  - When a reader looks up the `Retrospective: none` line
  - Then it requires a reason in parentheses and allows none only outside an initiative

## Dependencies
- none
