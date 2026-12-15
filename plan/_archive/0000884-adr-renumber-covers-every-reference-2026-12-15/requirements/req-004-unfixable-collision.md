---
title: "Requirement: REQ-004 - Unfixable collision"
summary: "The command names a collision that it cannot fix and exits 1."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-004 - Unfixable collision

**Skill:** [plan](../../skills/ravintio-plan/SKILL.md)
**Feature:** 0000884-adr-renumber-covers-every-reference
**Source:** US-004 (backlog 0000810)
**Priority:** must-have

## User Story

As a step, I see a collision that the command cannot fix named in a line, so that I never read silence as success.

## Functional Requirements
- If `git mv` fails for a collision, the renumber records it and goes on with the next collision.
- The result array carries each failure as an `unresolved` item with the kind, the old id, and the reason.
- The command prints `unresolved: {kind} {id}: {reason}` as its last line and exits 1.
- The function never throws for a failed rename.

## Acceptance Criteria
- [ ] AC-1: Failed rename
  - Given an untracked file at the path that the renumber picks as the new name
  - When the command runs
  - Then it prints `unresolved: adr 0301` and a reason, and exits 1
- [ ] AC-2: Last line
  - Given an unresolved collision and a successful renumber in one run
  - When the command ends
  - Then the last line printed is the `unresolved:` line
- [ ] AC-3: Function result
  - Given the same failed rename
  - When a caller runs `renumberCollisions`
  - Then the call returns and the array carries one `unresolved` item

## Dependencies
- None.
