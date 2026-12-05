---
title: "Requirement: REQ-001 - relay inserted events"
summary: "The watcher prints each new event line once, wherever the step writes it."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-001 - relay inserted events

**Feature:** 0000735-watcher-relays-every-event
**Source:** US-001
**Priority:** must-have

## User Story

As the coordinator, I read one event line for each phase event, so that no stop sits unreported.

## Functional Requirements
- The watcher prints one `event:` line for each new `Complete:`, `Blocked:`, `Question:`, or `Resolved:` line, at any position in the build log.
- A list bullet makes no difference.
- Both the concurrent path and the serial path follow this rule.

## Acceptance Criteria
- [ ] AC-1: an inserted line prints once
  - Given a running watcher and a build log that ends with `## Summary`
  - When the step inserts an event line above that heading
  - Then the watcher prints that event once and no older event
- [ ] AC-2: four running steps
  - Given four running steps, two of which write bulleted phase lines
  - When each step inserts phase lines
  - Then the watcher prints every event once
- [ ] AC-3: a bulleted stop
  - Given a running step
  - When it adds `- P4 Ship: Blocked: no remote`
  - Then the watcher prints one event line for it

## Dependencies
- None
