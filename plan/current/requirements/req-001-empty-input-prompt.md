---
title: "Requirement: REQ-001 - Empty-input prompt"
summary: "The requirement template asks for one acceptance criterion on the empty input of each list output."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-001 - Empty-input prompt

**Skill:** [plan](../../../ravintio-zero/skills/ravintio-plan/SKILL.md)
**Feature:** 0000637-empty-input-criterion
**Source:** US-001
**Priority:** must-have

## User Story

As a requirement author, I see a prompt for the empty-input case, so that each list output gets a criterion for it.

## Functional Requirements
- `ravintio-zero/templates/requirement.template.md` holds a prompt under `## Acceptance Criteria` that asks for one criterion on the empty input of each list output.
- The prompt sits in a comment with the rule anchor `piv-template-empty-input`.
- `src/ravintio-zero/templates/requirement.template.md` holds the same text.

## Acceptance Criteria
- [ ] AC-1: Template holds the empty-input prompt
  - Given the requirement template
  - When the author reads the Acceptance Criteria section
  - Then the section holds a rule `piv-template-empty-input` that names the empty list, a list output, and one criterion

## Dependencies
- None.
