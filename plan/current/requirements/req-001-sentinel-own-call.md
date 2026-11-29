---
title: "Requirement: REQ-001 - Sentinel in its own call"
summary: "The sentinel start action says to write the sentinel in a call of its own, before any plan artifact."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-001 - Sentinel in its own call

**Skill:** [plan](../../../ravintio-zero/skills/ravintio-plan/SKILL.md)
**Feature:** 0000631-sentinel-own-call
**Source:** US-001
**Priority:** must-have

## User Story

As a maintainer, I want a call of its own for the sentinel, so that `gate-write` blocks no call.

## Functional Requirements
- Rule `p0-start-sentinel` in `orchestrator-p0-start-actions.md` holds one sentence. It says to write the sentinel in a call of its own, before any `plan/` artifact.
- The sentence gives the reason: `gate-write` checks the sentinel before a command runs and blocks the whole command.
- Both trees hold the same text, and no existing line of the rule changes.

## Acceptance Criteria
- [ ] AC-1: Own call named
  - Given the P0 start actions reference in either tree
  - When a reader looks up rule `p0-start-sentinel`
  - Then it says to write the sentinel in a call of its own, before any `plan/` artifact
- [ ] AC-2: Existing text kept
  - Given the same rule
  - When a reader looks for the base text
  - Then it still holds "Write the sentinel" and "Include in the discovery commit."

## Dependencies
- None
