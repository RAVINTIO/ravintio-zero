---
title: "Requirement: REQ-005 - Unit marker form"
summary: "The implement skill states the exact RED and GREEN form and runs the check at the end of P2."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-005 - Unit marker form

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000891-build-log-mark-script-and-template
**Source:** US-005 (backlog 0000712)
**Priority:** should-have

## User Story

As a step session, I read the exact `RED:` and `GREEN:` form in the implement skill, so that detail never breaks the match.

## Functional Requirements
- The inline unit rule shows `- RED: {unit} ({ISO-8601 timestamp})` and `- GREEN: {unit} ({ISO-8601 timestamp})`.
- The rule says detail goes on a separate indented line.
- The skill says to run `build-log-check.mjs` over the whole log at the end of P2.
- The edit keeps every rule anchor and adds at most 3 lines to the skill.

## Acceptance Criteria
- [ ] AC-1: the rule shows the form
  - Given the implement skill
  - When a test reads the `implement-inline-unit` rule
  - Then it holds both exact forms and the words `indented line`
- [ ] AC-2: the end of P2 check
  - Given the implement skill
  - When a test reads the skill
  - Then it names a full `build-log-check.mjs` run at the end of P2
- [ ] AC-3: the skill size
  - Given the pack skills
  - When `cat skills/*/SKILL.md | wc -l` runs
  - Then the total stays under 1720

## Dependencies
- None.
