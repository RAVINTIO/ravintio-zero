---
title: "Requirement: REQ-003 - Phase close command"
summary: "The mark script closes a phase block with a clock-read End, a Wall clock, and a Complete line."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-003 - Phase close command

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000891-build-log-mark-script-and-template
**Source:** US-003 (backlog 0000759)
**Priority:** must-have

## User Story

As a step session, I close a phase block with one command, so that `End`, `Wall clock`, and `Complete:` agree.

## Functional Requirements
- `Close P{n}` reads the clock and sets the `End` field of the `### P{n}:` block.
- It sets `Wall clock` to the whole minutes from `Start` to `End`, rounded to the nearest minute.
- It adds `- Complete: P{n} ({time})` at the end of the block.
- It refuses with exit 2 and no file change if the block is missing, has a `Complete:` line, or has an unreadable `Start`.

## Acceptance Criteria
- [ ] AC-1: close fills the fields
  - Given an open P2 block with a `Start` time 11 minutes and 40 seconds before now
  - When the script runs `Close P2`
  - Then `End` holds the clock time, `Wall clock` holds 12, and the block ends with a `Complete: P2` line
- [ ] AC-2: the check accepts the closed block
  - Given the closed block from AC-1 in a full log
  - When `build-log-check.mjs` runs
  - Then it reports no finding for the P2 block
- [ ] AC-3: refusals
  - Given a log with no P4 block and a P1 block that has a `Complete:` line
  - When the script runs `Close P4` and `Close P1`
  - Then each call exits 2 and the log keeps its content

## Dependencies
- REQ-001.
