---
title: "Requirement: REQ-002 - guard change lists bypass forms"
summary: "A guard or hook requirement lists its bypass forms."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-002 - guard change lists bypass forms

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000742-plan-batch-guard-pin-rules
**Source:** US-002
**Priority:** must-have

## User Story

As a pack maintainer, I want a guard requirement to list its bypass forms, so that P3 finds no unlisted form.

## Functional Requirements

- `plan-rules.md` asks for a `## Bypass forms` list with one criterion for each form.
- A requirement with more than three forms splits into more requirements.
- `requirement.template.md` holds a conditional `## Bypass forms` section.

## Acceptance Criteria

- [ ] AC-1: the plan asks for the list
  - Given the plan rules
  - When a requirement changes a guard or a hook
  - Then the rules ask for its bypass forms with one acceptance criterion each
  - And the rules split a requirement that passes three criteria
- [ ] AC-2: the template names the forms
  - Given the requirement template
  - When a reader reads the rule `piv-template-bypass-forms`
  - Then the section names parentheses, `case` patterns, redirects, and brace groups
  - And it tells the writer to delete the section for any other requirement

## Dependencies

- none
