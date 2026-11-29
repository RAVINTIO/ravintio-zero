---
title: "Requirement: REQ-001 - Batched markers"
summary: "build-log-check.mjs fails a log where three or more units share one RED and GREEN timestamp."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-001 - Batched markers

**Skill:** [plan](../../../ravintio-zero/skills/ravintio-plan/SKILL.md)
**Feature:** 0000617-build-log-marker-order
**Source:** US-001
**Priority:** must-have

## User Story

As the ship gate, I fail a log that batches three units at one time, so that batched markers do not pass.

## Functional Requirements
- The check reads each `RED:` and `GREEN:` line outside a code fence and takes the unit name and the first ISO time in the parentheses.
- The check groups the units by that time.
- A time that three or more distinct units share is one finding.
- The finding names each unit and its line number.
- A unit with one `RED:` and one `GREEN:` at the same time counts once. Two units at one time have no finding.

## Acceptance Criteria
- [ ] AC-1: Three units at one time fail
  - Given a log where units U-1, U-2, and U-3 carry `RED:` and `GREEN:` lines at one time
  - When the check runs
  - Then it exits 1 and prints a finding that names U-1, U-2, U-3, and a line number for each
- [ ] AC-2: Two units at one time pass
  - Given a log where two units share one time and a third unit uses another time
  - When the check runs
  - Then it prints no batch finding
- [ ] AC-3: A fenced example has no finding
  - Given a log with three `RED:` lines at one time inside a code fence
  - When the check runs
  - Then it prints no batch finding

## Dependencies
- None
