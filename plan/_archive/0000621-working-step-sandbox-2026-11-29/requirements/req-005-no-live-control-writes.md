---
title: "Requirement: REQ-005 - Suites never write to the live control folder"
summary: "The runner and the 0000621 suites clear the three initiative variables, so a fixture stub never writes into the live control folder."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-005 - Suites never write to the live control folder

**Skill:** [plan](../../../ravintio-zero/skills/ravintio-plan/SKILL.md)
**Feature:** 0000621-working-step-sandbox
**Source:** US-005 (queue item `step-8-control-leak`, coordinator, 2026-11-29)
**Priority:** must-have

## User Story

As a coordinator, I need the step suites to leave the live control folder alone, so that no suite run writes a false `ready` file.

## Functional Requirements
- `run-tests.sh` in both trees unsets `RAVINTIO_INITIATIVE_ROOT`, `RAVINTIO_INITIATIVE_CONTROL`, and `RAVINTIO_INITIATIVE_QUEUE` before any suite runs.
- `helpers/sandbox-serial.sh` and each `test-0000621` suite clear the same three variables.
- One suite runs fixture drivers with a live-looking control folder. It checks that the folder stays empty.

## Acceptance Criteria
- [ ] AC-1: The runner clears the variables
  - Given `run-tests.sh` in either tree
  - When a reader opens it
  - Then it unsets the three variables before the suite loop
- [ ] AC-2: A live-looking folder stays empty
  - Given the three variables point at a scratch control folder
  - When the 0000621 driver suites run
  - Then the scratch folder holds no file

## Dependencies
- REQ-001, REQ-002, REQ-004
