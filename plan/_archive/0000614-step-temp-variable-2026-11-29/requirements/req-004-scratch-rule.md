---
title: "Requirement: REQ-004 - scratch-rule"
summary: "As the agent, I put my scratch under `$RAVINTIO_STEP_TMP` if the driver sets it, so that I never write to th"
status: "active"
version: "0.153.0"
---
# Requirement: REQ-004 - scratch-rule

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000614-step-temp-variable
**Source:** US-004
**Priority:** must-have

## User Story

As the agent, I put my scratch under `$RAVINTIO_STEP_TMP` if the driver sets it, so that I never write to the shared folder.

## Functional Requirements
- The implement skill and the testing standards tell the agent to put scratch under `$RAVINTIO_STEP_TMP` if it has a value.
- The roadmap standards rule `driver-private-step-temp` names the variable and says why `TMPDIR` is not enough.
- ADR-0352 has a revision that names `RAVINTIO_STEP_TMP`.

## Acceptance Criteria
- [ ] AC-1: the skill and the standard name the variable
  - Given the implement skill and the testing standards
  - When a test reads the rule text
  - Then each names `$RAVINTIO_STEP_TMP`
- [ ] AC-2: the driver rule and the ADR name the variable
  - Given the roadmap standards and ADR-0352
  - When a test reads them
  - Then each names `RAVINTIO_STEP_TMP`

## Dependencies
- ADR-0352 and its driver and runner code.
