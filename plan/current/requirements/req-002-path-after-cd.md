---
title: "Requirement: REQ-002 - path after cd"
summary: "gate-write resolves a write target after a cd in the same command."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-002 - path after cd

**Feature:** 0000661-gate-write-bare-root-filename
**Source:** US-002
**Priority:** must-have

## User Story

As a step agent, I run `cd plan/current && cat > story-map.md`, so that the hook checks the real path.

## Functional Requirements
- `shellTargets` tracks the folder of each `cd` with a plain word argument.
- A later target in the same command resolves against that folder.
- A `cd` with an expansion, no argument, or `-` makes later targets unchecked, like an unknown target.

## Acceptance Criteria
- [ ] AC-1: target resolves after cd
  - Given a design that lists `src/comp`
  - When the hook checks `cd src/comp && cat > a.txt`
  - Then the hook exits 0
- [ ] AC-2: cd outside the design blocks
  - Given a design that lists `src/comp`
  - When the hook checks `cd src && cat > a.txt`
  - Then the hook exits 2
- [ ] AC-3: unknown cd argument passes
  - Given a design that lists `src/comp`
  - When the hook checks `cd "$D" && cat > a.txt`
  - Then the hook exits 0
- [ ] AC-4: no cd keeps today's result
  - Given a design that lists `src/comp`
  - When the hook checks `cat > a.txt` with no `cd`
  - Then the hook exits 2

## Dependencies
- REQ-001 edits the same file, so REQ-002 runs after it.
