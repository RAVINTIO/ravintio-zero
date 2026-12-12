---
title: "Requirement: REQ-003 - Heartbeat quotes the last event"
summary: "The watcher heartbeat quotes the last event line, not a template row."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-003 - Heartbeat quotes the last event

**Skill:** [plan](../../../ravintio-zero/skills/ravintio-plan/SKILL.md)
**Feature:** 0000840-driver-watcher-report-stops
**Source:** US-002
**Priority:** must-have

## User Story

As a coordinator, I see the last event in the heartbeat, so that I can read a step's progress. (0000825)

## Functional Requirements
- The heartbeat quotes the last line that starts with `- ` above the `## Summary` heading.
- With no `## Summary` heading, the last such line of the file counts.
- The age comes from the later of that event's timestamp and the file's change time.
- Both the serial and the concurrent heartbeat use the rule.

## Acceptance Criteria
- [ ] AC-1: A filled log with an unfilled summary
  - Given a build log whose last event is `- Lint: living-docs ... (08:45)` and whose summary table holds template rows
  - When the watcher prints a heartbeat
  - Then `last "..."` quotes the `Lint:` line
- [ ] AC-2: A log with no summary
  - Given a build log with no `## Summary` heading
  - When the watcher prints a heartbeat
  - Then `last "..."` quotes the last `- ` line
- [ ] AC-3: A log with no event line
  - Given a build log that holds no line starting with `- `
  - When the watcher prints a heartbeat
  - Then it quotes the last non-empty line, as it does today

## Dependencies
- None.
