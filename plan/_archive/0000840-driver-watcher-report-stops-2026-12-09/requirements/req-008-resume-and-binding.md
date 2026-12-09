---
title: "Requirement: REQ-008 - Resumes need a recorded stop"
summary: "An uncounted resume needs a recorded stop, and a record binds to its own attempt."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-008 - Resumes need a recorded stop

**Skill:** [plan](../../../ravintio-zero/skills/ravintio-plan/SKILL.md)
**Feature:** 0000840-driver-watcher-report-stops
**Source:** US-005
**Priority:** must-have

## User Story

As a maintainer, I close findings S-002 and S-004, so that a step gets 3 sessions and an old log never clears a stop. (0000798)

## Functional Requirements
- S-002: A final `Resolved:` line earns an uncounted resume only if a stop record held a stop at the start of that session. Without a record, the session counts.
- S-004: A record stores the creation time of the build log it came from. An archived log of an older attempt never clears the record.
- The record keeps its current fields. The new field is optional, so an old record still loads.

## Acceptance Criteria
- [ ] AC-1: No record, no free resume
  - Given a session that ends on a new `Resolved:` line with no stop record at its start
  - When the driver counts resumes
  - Then the session counts, and a step cannot run more than 3 sessions
- [ ] AC-2: A record earns the free resume
  - Given a record that held a stop at session start and a session that ends on `Resolved:`
  - When the driver counts resumes
  - Then the session does not count
- [ ] AC-3: An older attempt does not clear
  - Given a record bound to a newer log and an archived log of an older attempt with a `Resolved:` line
  - When `observe` reads the archive
  - Then the record stays

## Dependencies
- REQ-007 sets the save path that holds the new field.
