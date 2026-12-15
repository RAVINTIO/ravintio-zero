---
title: "Requirement: REQ-001 - CI marker order"
summary: "An initiative step commits the CI duration marker before the archive."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-001 - CI marker order

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000897-ship-template-and-test-writer-text
**Source:** US-001 (0000820)
**Priority:** should-have

## User Story

As a step session, I commit the CI duration marker before the archive, so that the removal succeeds.

## Functional Requirements

- The CI duration rule tells an initiative step to append the marker to `plan/current/build-log.md`.
- The same rule tells the step to commit the log before Step 4.

## Acceptance Criteria

- [ ] AC-1: Step order
  - Given `ship-steps.md`
  - When a suite reads the CI duration rule
  - Then it names `plan/current/build-log.md` for an initiative step and a commit before Step 4

## Dependencies

- None.
