---
title: "Requirement: REQ-002 - Key clash check"
summary: "I-A Chart holds the rule `rm-chart-binding-check`."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-002 - Key clash check

**Skill:** [plan](../../skills/ravintio-plan/SKILL.md)
**Feature:** 0000898-chart-checks
**Source:** US-002 (backlog 0000853)
**Priority:** must-have

## User Story

As the human, I see each key clash at Chart, so that I pick a new name there.

## Functional Requirements
- I-A Chart holds the rule `rm-chart-binding-check`.
- The rule says that Chart greps the product for the bindings of an added key, shortcut, flag, or command name.
- The rule says that Chart lists each clash and asks the human to pick a name before the confirmation.

## Acceptance Criteria
- [ ] AC-1: Rule text
  - Given the standards file in both trees
  - When `rule_text rm-chart-binding-check` runs
  - Then the text holds `greps the product` and `pick a name`
- [ ] AC-2: Existing pins hold
  - Given the edited standards file
  - When the suites that read it run
  - Then every assertion passes

## Dependencies
- None.
