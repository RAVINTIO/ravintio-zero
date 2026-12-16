---
title: "Requirement: REQ-003 - doctor ignores the instruction block"
summary: "The doctor compares skills without the repo instruction block that setup adds."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-003 - doctor ignores the instruction block

**Source:** US-002
**Priority:** must-have

## User Story

As a user, I run the doctor, so that it reports only real differences.

## Functional Requirements
- The doctor removes each `ravintio-overrides:instructions` block from a `SKILL.md` before it compares.
- It removes the block the same way that setup does. It compares every other byte.
- It also accepts the exact bytes that `setup.ps1` adds, which hold one more line break.
- So it does not report one blank line that a user adds directly before a `setup.sh` block.
- A start marker with no end marker stays in the text, so it counts as a difference.

## Acceptance Criteria
- [ ] AC-1: added block
  - Given an installed skill with a repo instruction
  - When the doctor runs
  - Then it exits 0
- [ ] AC-2: edit outside the block
  - Given the same skill with one edited line outside the block
  - When the doctor runs
  - Then it exits 1 and names the skill
- [ ] AC-3: unclosed marker
  - Given an installed skill with a start marker and no end marker
  - When the doctor runs
  - Then it exits 1 and names the skill

## Dependencies
- None
