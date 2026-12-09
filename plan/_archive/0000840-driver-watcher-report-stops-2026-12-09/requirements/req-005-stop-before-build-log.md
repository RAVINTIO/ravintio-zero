---
title: "Requirement: REQ-005 - Stop before the build log"
summary: "The driver records a Question: or Blocked: line from a session result with no build log."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-005 - Stop before the build log

**Skill:** [plan](../../../ravintio-zero/skills/ravintio-plan/SKILL.md)
**Feature:** 0000840-driver-watcher-report-stops
**Source:** US-003
**Priority:** must-have

## User Story

As a coordinator, I see a stop that a step asked before it wrote a build log, so that the driver reports it at once. (0000837)

## Functional Requirements
- When a session ends with no build log, the driver reads the last line of the session result. If it holds `Question:` or `Blocked:`, the driver writes the stop record and stops the step.
- The watcher relays a new stop record as an event line `I-C Run: stop: step {n}: {line}`.
- The orchestrator skill tells a step that stops at P0 to write the build log first, with the stop line in it.

## Acceptance Criteria
- [ ] AC-1: The driver records the stop
  - Given a stub session that ends on a `Question:` line and holds no build log
  - When the driver reads the session result
  - Then `step-{n}.stop.json` holds that line and the driver stops the step
- [ ] AC-2: The watcher relays it
  - Given a new stop record
  - When the watcher runs a pass
  - Then it prints one `stop: step {n}` event and prints it again only if the line changes
- [ ] AC-3: The skill orders the build log first
  - Given the orchestrator skill and its P0 reference
  - When a suite reads them
  - Then a rule says a P0 stop writes the build log before the stop line

## Dependencies
- REQ-007 hardens the record that this writes.
