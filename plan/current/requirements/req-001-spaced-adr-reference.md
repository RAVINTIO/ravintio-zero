---
title: "Requirement: REQ-001 - Spaced ADR reference"
summary: "The renumber rewrites ADR {id} as well as ADR-{id} on the lines the PR added."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-001 - Spaced ADR reference

**Skill:** [plan](../../skills/ravintio-plan/SKILL.md)
**Feature:** 0000884-adr-renumber-covers-every-reference
**Source:** US-001 (backlog 0000800)
**Priority:** must-have

## User Story

As a step, I see `ADR {id}` rewritten on the lines the PR added, so that no comment keeps the old number.

## Functional Requirements
- `renumberCollisions` rewrites `ADR {id}` to `ADR {new}` on each Markdown line that the PR added.
- It keeps rewriting `ADR-{id}`.
- It leaves a line that the PR did not add unchanged.

## Acceptance Criteria
- [ ] AC-1: Spaced form
  - Given a PR that adds an ADR and a Markdown line `see ADR 0301`
  - When the renumber moves the ADR to 0302
  - Then the line reads `see ADR 0302`
- [ ] AC-2: Hyphen form
  - Given a PR line `see ADR-0301`
  - When the renumber runs
  - Then the line reads `see ADR-0302`
- [ ] AC-3: Base line
  - Given a line that the base branch holds with `ADR 0301`
  - When the renumber runs
  - Then the line stays `ADR 0301`

## Dependencies
- None.
