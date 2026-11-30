---
title: "Requirement: REQ-004 - Dispatch standard states the early check"
summary: "The dispatch standard tells the agent that the Done command refuses an unproven unit."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-004 - Dispatch standard states the early check

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000653-rule-7-done-field-order
**Source:** US-003
**Priority:** should-have

## User Story

As a step agent, I want the dispatch standard to state the early check, so that I log RED and GREEN before Done.

## Functional Requirements
- Rule `dispatch-done-line` of `agent-dispatch-standards.md` states that `Done` refuses an inline or docs unit with no RED and GREEN line.
- The same rule states the field order: class first, tier second.
- Both pack trees carry the text.

## Acceptance Criteria
- [ ] AC-1: Text present
  - Given the dispatch standard in both trees
  - When a test reads rule `dispatch-done-line`
  - Then the rule names the refusal and the field order

## Dependencies
- REQ-003
