---
title: "Requirement: REQ-002 - handoff-suite-alone"
summary: "Requirement REQ-002 of 0000901-suite-fixes."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-002 - handoff-suite-alone

**Feature:** 0000901-suite-fixes
**Source:** US-002
**Priority:** should-have

## User Story

As a step session, I run the handoff suite alone, so that it gives the same result as under the runner.

## Functional Requirements

- The change meets each criterion below in both pack trees.

## Acceptance Criteria

- [ ] AC-1: runs without the variable
  - Given `RAVINTIO_TEMP_PATH_LIMIT` unset and a temp path over 104 characters
  - When the handoff suite runs
  - Then it passes

## Dependencies

- none
