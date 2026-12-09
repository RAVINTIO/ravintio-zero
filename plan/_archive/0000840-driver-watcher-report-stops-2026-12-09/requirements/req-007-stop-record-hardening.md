---
title: "Requirement: REQ-007 - Stop record cannot lose a stop"
summary: "The save path cannot throw, and the record reader and log reader have limits."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-007 - Stop record cannot lose a stop

**Skill:** [plan](../../../ravintio-zero/skills/ravintio-plan/SKILL.md)
**Feature:** 0000840-driver-watcher-report-stops
**Source:** US-005
**Priority:** must-have

## User Story

As a maintainer, I close findings S-001, S-003, S-005, and S-006, so that the driver keeps a stop it holds. (0000798)

## Functional Requirements
- S-001: `saveRecord` cannot throw from its cleanup. A failed save prints one `I-C Run: warning: could not save the stop record for step {n}` line, and the stop stays in memory.
- S-003: A folder at the record path, or a deleted or malformed record, keeps the stop from the build log. The driver also warns once.
- S-005: The comment pattern runs in time that grows in a straight line with the log size.
- S-006: The driver reads at most 2 MB of a build log. A larger log reads from its last 2 MB.

## Acceptance Criteria
- [ ] AC-1: A failed save warns and continues
  - Given a record path that holds a folder
  - When `observe` saves a stop
  - Then it throws nothing, keeps the stop in memory, and reports one warning
- [ ] AC-2: Many unclosed comments read fast
  - Given a log of 20,000 `<!--` lines with no close
  - When `logLines` strips template text
  - Then it finishes in under one second
- [ ] AC-3: A large log reads from its tail
  - Given a 5 MB build log with an open stop in its last line
  - When the driver reads the log
  - Then it holds the stop and reads at most 2 MB

## Dependencies
- REQ-008 binds the record to its log.
