---
title: "Requirement: REQ-006 - Skill and template rules"
summary: "Skill and template rules."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-006 - Skill and template rules

**Skill:** [plan](../../../../ravintio-zero/skills/ravintio-plan/SKILL.md)
**Feature:** 0000644-governed-living-docs
**Source:** US-006
**Priority:** must-have

## User Story

As an agent, I read the manifest before a doc edit, as the implement and ship skills tell me.

## Functional Requirements
- The implement skill tells the agent to read the manifest before each doc edit and to refuse an edit outside its scope.
- The ship skill runs `docs-check.mjs check` and `ship`.
- No living doc template or skill asks for a `Last updated:` line.
- The plan skill adds a `## Revision` section to a superseded ADR.

## Acceptance Criteria
- [ ] AC-1: Implement rule
  - Given the implement skill
  - When a test reads its rules
  - Then it holds the manifest rule by rule id
- [ ] AC-2: Ship rule
  - Given the ship skill
  - When a test reads its rules
  - Then it holds the check commands by rule id
- [ ] AC-3: No stamp
  - Given the pack templates and skills
  - When a test searches them
  - Then no living doc text asks for `Last updated:`

## Dependencies
- `ravintio-zero` component.
