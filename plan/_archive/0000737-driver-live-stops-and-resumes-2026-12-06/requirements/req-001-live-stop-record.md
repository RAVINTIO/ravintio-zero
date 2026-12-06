---
title: "Requirement: req-001 - Live stop record"
summary: "The driver keeps a stop live until a Resolved line follows it."
status: "active"
version: "0.1.0"
---
# Requirement: req-001 - Live stop record

**Skill:** [plan](../../../ravintio-zero/skills/ravintio-plan/SKILL.md)
**Feature:** 0000737-driver-live-stops-and-resumes
**Source:** US-001
**Priority:** must-have

## User Story

As the human on the loop, I keep a stop live until a step resolves it.

## Functional Requirements

- While a session runs, the driver reads the step build log each second and on each new stream event.
- The driver records an open `Blocked:` or `Question:` line with the count of `Resolved:` lines.
- The record stays live until the log holds more `Resolved:` lines than the record.
- The record is a file in the log folder. It names the feature id.
- A new driver reads the record before it queues a ready step. A live record holds the step back.
- The serial path and the concurrent path follow the same rules.

## Acceptance Criteria

- [ ] AC-1: a rewritten line still stops the step
  - Given a session that writes a `Blocked:` line and then rewrites it
  - When the session ends
  - Then the driver stops the step and the stop line repeats the `Blocked:` line
- [ ] AC-2: a resolve clears the stop
  - Given a recorded stop
  - When a later `Resolved:` line follows
  - Then the driver adds no stop and removes the record
- [ ] AC-3: a new driver keeps the stop
  - Given a record on disk and a build log with no stop line
  - When a new driver runs the step
  - Then the driver stops the step with the recorded line
