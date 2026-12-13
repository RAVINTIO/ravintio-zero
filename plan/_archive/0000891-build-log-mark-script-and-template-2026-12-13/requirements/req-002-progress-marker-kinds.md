---
title: "Requirement: REQ-002 - Progress marker kinds"
summary: "The mark script writes In progress, Tests run, and Rework lines."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-002 - Progress marker kinds

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000891-build-log-mark-script-and-template
**Source:** US-002 (backlog 0000671, 0000780)
**Priority:** must-have

## User Story

As a step session, I write `In progress:`, `Tests run:`, and `Rework:` lines with the script, so that the script keeps the order.

## Functional Requirements
- `In progress {unit}` writes `- In progress: {unit} ({time})`.
- `Tests run {text}` writes `- Tests run: {text} ({time})`.
- `Rework {text}` writes `- Rework: {text} ({time})`.
- The script reads the clock for each line and places it in the open block, as REQ-001 states.
- The script refuses a missing text or a line break, with exit 2 and no file change.

## Acceptance Criteria
- [ ] AC-1: each kind writes its line
  - Given a log with an open P2 block
  - When the script writes one line of each new kind
  - Then each line has the form above and sits in the P2 block in call order
- [ ] AC-2: missing text refuses
  - Given a log with an open P2 block
  - When the script runs `Tests run` with no text
  - Then it exits 2 and the log keeps its content
- [ ] AC-3: the check accepts the lines
  - Given a log that holds a `RED:` line, a `GREEN:` line, and an `In progress:` line for one unit
  - When the script adds a `Done:` line
  - Then `build-log-check.mjs --unit` reports no finding for the unit

## Dependencies
- REQ-001.
