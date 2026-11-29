---
title: "Requirement: REQ-001 - Design first and root paths"
summary: "The sentinel start action says to write design.md in a call of its own and to write each path from the repo root."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-001 - Design first and root paths

**Skill:** [plan](../../../ravintio-zero/skills/ravintio-plan/SKILL.md)
**Feature:** 0000632-design-first-root-paths
**Source:** US-001
**Priority:** must-have

## User Story

As a maintainer, I want P0 to write `design.md` first and use root paths, so that `gate-write` blocks no call.

## Functional Requirements
- Rule `p0-start-sentinel` in `orchestrator-p0-start-actions.md` gets one more sub-bullet. It says to write `design.md` in a call of its own before any write outside `plan/` and `docs/`.
- The sub-bullet says to write each path from the repo root and never a bare name after `cd`.
- The sub-bullet gives the reason for each part, so a reader can check it against `gate-write`.
- Both trees hold the same text, and no existing line of the rule changes.

## Acceptance Criteria
- [ ] AC-1: Design first
  - Given the P0 start actions reference in either tree
  - When a reader looks up rule `p0-start-sentinel`
  - Then it says to write `design.md` in a call of its own before any write outside `plan/` and `docs/`
- [ ] AC-2: Root paths
  - Given the same rule
  - When a reader looks for the path advice
  - Then it says to write each path from the repo root and never a bare name after `cd`
- [ ] AC-3: Existing text kept
  - Given the same rule
  - When a reader looks for the base text and the step 18 sentence
  - Then it still holds "Write the sentinel" and "call of its own, before any `plan/` artifact"

## Dependencies
- None
