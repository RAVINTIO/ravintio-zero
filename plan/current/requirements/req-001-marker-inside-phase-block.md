---
title: "Requirement: REQ-001 - Marker inside the phase block"
summary: "build-log-mark.mjs writes each marker line above the divider that precedes the Summary heading."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-001 - Marker inside the phase block

**Skill:** [plan](../../../ravintio-zero/skills/ravintio-plan/SKILL.md)
**Feature:** 0000630-marker-insert-position
**Source:** US-001
**Priority:** must-have

## User Story

As a step session, I append a marker with `build-log-mark.mjs`, so that the line stays inside the newest phase block.

## Functional Requirements
- If the log has a `## Summary` heading and a `---` line directly before it, the script inserts the marker above that `---` line.
- Blank lines between the `---` line and the heading do not stop the match.
- If the heading has no `---` line before it, the script inserts the line before the heading, as it does now.
- If the log has no heading, the script appends the line at the end, as it does now.
- Both trees hold the same script.

## Acceptance Criteria
- [ ] AC-1: Above the divider
  - Given a log with a phase block, a `---` line, and `## Summary`
  - When the script appends a RED, GREEN, or Done line
  - Then the line sits above the `---` line that precedes `## Summary`
- [ ] AC-2: No divider
  - Given a log with `## Summary` and no `---` line before it
  - When the script appends a line
  - Then the line sits before `## Summary`
- [ ] AC-3: Existing behaviour kept
  - Given a log with no `## Summary` heading, and the refusal cases of ADR-0348
  - When the script runs
  - Then it appends at the end, and each refusal exits 2 with no change

## Dependencies
- None
