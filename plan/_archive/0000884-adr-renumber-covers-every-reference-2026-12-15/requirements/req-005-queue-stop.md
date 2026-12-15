---
title: "Requirement: REQ-005 - Queue stop"
summary: "The merge queue prints each warning and stops on an unresolved collision."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-005 - Queue stop

**Skill:** [plan](../../skills/ravintio-plan/SKILL.md)
**Feature:** 0000884-adr-renumber-covers-every-reference
**Source:** US-005 (backlog 0000810, 0000800)
**Priority:** must-have

## User Story

As the merge queue, I print each warning and stop on an unresolved collision. No PR then merges with an old id in it.

## Functional Requirements
- `renumberIds` in `merge-queue.mjs` prints each `warning:` line after the `renumbered:` lines.
- If the result holds an `unresolved` item, `renumberIds` throws a `Stop` that names the kind and the old id.
- The stop comes before the queue commits the renumber.

## Acceptance Criteria
- [ ] AC-1: Warning printed
  - Given a base merge with a collision and a missed line
  - When the queue renumbers
  - Then the queue prints the `renumbered:` line and the `warning:` line
- [ ] AC-2: Stop on unresolved
  - Given a base merge with a collision that `git mv` cannot fix
  - When the queue renumbers
  - Then the queue stops with a reason that names the old id and makes no commit

## Dependencies
- REQ-002
- REQ-004
