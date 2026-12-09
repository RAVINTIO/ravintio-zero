---
title: "Requirement: REQ-002 - Check one unit at its Done line"
summary: "A unit mode runs check 7 for one unit, and the implement skill runs it after each Done line."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-002 - Check one unit at its Done line

**Feature:** 0000746-build-log-check-fixes
**Source:** US-002
**Priority:** must-have

## User Story

As a step agent, I check one unit at its `Done:` line, so that a missing `RED:` stops P2 at once.

## Functional Requirements
- `build-log-check.mjs --unit {unit} [buildLogPath]` runs check 7 only and prints the findings for that unit.
- The command exits 0 when the unit has no finding, 1 on a finding, and 2 when the unit name is missing.
- A unit with no `Done:` line outside a code fence is a finding.
- The implement skill runs the command after each `Done:` line and before the next unit.

## Acceptance Criteria
- [ ] AC-1: a bad unit fails
  - Given an inline unit with a `Done:` line and no `RED:` line, or a unit name with no `Done:` line
  - When the unit mode runs for it
  - Then it exits 1 and names the unit and the missing line
- [ ] AC-2: a good unit passes during P2
  - Given a log with no P3 or P4 block, one good unit, and one bad unit
  - When the unit mode runs for the good unit
  - Then it exits 0 and prints `build-log-check: unit clean`
- [ ] AC-3: the implement skill runs the unit check
  - Given the implement skill
  - When an agent reads the rule `implement-unit-check`
  - Then the rule names the command, the `Done:` line, and the stop before the next unit

## Dependencies
- Step 10 of initiative 0000733, which last changed the implement skill.
