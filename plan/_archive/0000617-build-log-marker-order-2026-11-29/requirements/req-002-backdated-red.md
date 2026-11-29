---
title: "Requirement: REQ-002 - Backdated RED"
summary: "build-log-check.mjs fails a RED line timed before its unit's In progress line."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-002 - Backdated RED

**Skill:** [plan](../../../ravintio-zero/skills/ravintio-plan/SKILL.md)
**Feature:** 0000617-build-log-marker-order
**Source:** US-002
**Priority:** must-have

## User Story

As the ship gate, I fail a `RED:` line timed before its unit's `In progress:` line, so that a RED cannot predate its unit.

## Functional Requirements
- The check reads the `In progress: {unit}` line of each unit outside a code fence.
- A `RED:` line for the same unit with a time before that `In progress:` time is a finding.
- The finding names the unit and the line number of the `RED:` line.
- A unit with no `In progress:` line has no finding.
- A `RED:` time equal to the `In progress:` time is valid.

## Acceptance Criteria
- [ ] AC-1: A RED before its start fails
  - Given a log where `RED: U-1` carries an earlier time than `In progress: U-1`
  - When the check runs
  - Then it exits 1 and prints a finding that names U-1 and the line of the `RED:` line
- [ ] AC-2: A RED after its start passes
  - Given a log where `RED: U-1` carries a later time than `In progress: U-1`
  - When the check runs
  - Then it prints no backdate finding
- [ ] AC-3: A unit with no start line passes
  - Given a log with `RED: U-1` and no `In progress: U-1` line
  - When the check runs
  - Then it prints no backdate finding

## Dependencies
- None
