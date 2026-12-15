---
title: "Requirement: REQ-001 - Path check"
summary: "Chart-time decisions holds the rule `rm-decisions-path-check`."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-001 - Path check

**Skill:** [plan](../../skills/ravintio-plan/SKILL.md)
**Feature:** 0000898-chart-checks
**Source:** US-001 (backlog 0000819)
**Priority:** must-have

## User Story

As the human, I see Chart open each path in a decision, so that no wrong link target reaches a step.

## Functional Requirements
- Chart-time decisions holds the rule `rm-decisions-path-check`.
- The rule says that Chart opens each file path in an answer and confirms the cited content.
- The rule says that Chart records the match in the row.

## Acceptance Criteria
- [ ] AC-1: Rule text
  - Given the standards file in both trees
  - When `rule_text rm-decisions-path-check` runs
  - Then the text holds `opens the file` and `records the match`
- [ ] AC-2: Existing pins hold
  - Given the edited standards file
  - When the suites that read it run
  - Then every assertion passes

## Dependencies
- None.
