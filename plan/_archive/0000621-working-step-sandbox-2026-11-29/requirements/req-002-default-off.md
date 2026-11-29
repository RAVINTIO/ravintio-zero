---
title: "Requirement: REQ-002 - The sandbox is off by default"
summary: "With the setting unset or not 1, the driver passes no --settings."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-002 - The sandbox is off by default

**Skill:** [plan](../../../ravintio-zero/skills/ravintio-plan/SKILL.md)
**Feature:** 0000621-working-step-sandbox
**Source:** US-002
**Priority:** must-have

## User Story

As a maintainer, I leave the setting unset, so that the driver passes no `--settings` and steps behave as they do today.

## Functional Requirements
- Only the exact value `1` turns the sandbox on.
- An unset, empty, or other value gives the same argument list that the driver passes today.
- The driver adds no sandbox sentence to the step prompt when the sandbox is off.

## Acceptance Criteria
- [ ] AC-1: Unset passes no settings
  - Given `RAVINTIO_STEP_SANDBOX` is unset
  - When the driver starts a step
  - Then the stub `claude` receives no `--settings` argument
- [ ] AC-2: Other values pass no settings
  - Given `RAVINTIO_STEP_SANDBOX` holds `0`, `true`, or an empty string
  - When the driver starts a step
  - Then the stub `claude` receives no `--settings` argument

## Dependencies
- REQ-001
