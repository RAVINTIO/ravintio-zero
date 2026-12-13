---
title: "Requirement: REQ-001 - Open block placement"
summary: "The mark script writes each marker at the end of the open phase block."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-001 - Open block placement

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000891-build-log-mark-script-and-template
**Source:** US-001 (backlog 0000664)
**Priority:** must-have

## User Story

As a step session, I write each marker under the open phase block, so that a P2 unit never lands under P4.

## Functional Requirements
- The open block is the last `### P{n}:` block with no `Complete: P{n}` line.
- The script writes each marker line at the end of the open block, before the next `---`, `###`, or `##` heading.
- If no block is open, the script keeps its current rule and writes above the Summary divider.

## Acceptance Criteria
- [ ] AC-1: open block wins
  - Given a log with a closed P1 block, an open P2 block, and a P3 block with a `Complete: P3` line
  - When the script writes a `RED:` line
  - Then the line sits inside the P2 block
- [ ] AC-2: no open block
  - Given a log in which every block has a `Complete:` line
  - When the script writes a `RED:` line
  - Then the line lands above the Summary divider, as before
- [ ] AC-3: a log with no Summary heading
  - Given a log with an open P2 block and no Summary heading
  - When the script writes a `GREEN:` line
  - Then the line ends the P2 block

## Dependencies
- None.
