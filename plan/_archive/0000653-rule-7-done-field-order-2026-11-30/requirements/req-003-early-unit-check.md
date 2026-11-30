---
title: "Requirement: REQ-003 - Marker script refuses an unproven unit"
summary: "build-log-mark.mjs Done refuses an inline or docs unit with no earlier RED and GREEN line."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-003 - Marker script refuses an unproven unit

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000653-rule-7-done-field-order
**Source:** US-003
**Priority:** should-have

## User Story

As a step agent, I want `build-log-mark.mjs Done` to refuse an unproven unit, so that a missing marker stops the run early.

## Functional Requirements
- `Done` for a unit with tier `inline` or class `docs` needs an earlier `RED:` and `GREEN:` line for that unit in the log.
- `Done` refuses a class outside `content`, `code`, `test`, `config`, and `docs`.
- A refusal exits 2 with one stderr line that names the missing marker, and it changes no file.

## Acceptance Criteria
- [ ] AC-1: Missing RED line
  - Given a log with no RED line for U1
  - When `Done U1 --class code --tier inline --effort none` runs
  - Then the script exits 2 and leaves the log as it was
- [ ] AC-2: Proven unit
  - Given a log with RED and GREEN lines for U1
  - When the same Done command runs
  - Then the script exits 0 and appends the line
- [ ] AC-3: Unknown class
  - Given any log
  - When `Done U1 --class thing --tier primary --effort low` runs
  - Then the script exits 2 and leaves the log as it was

## Dependencies
- none
