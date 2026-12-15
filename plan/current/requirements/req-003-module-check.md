---
title: "Requirement: REQ-003 - Module check"
summary: "Chart-time dependency approval holds the rule `rm-dependency-module-check`."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-003 - Module check

**Skill:** [plan](../../skills/ravintio-plan/SKILL.md)
**Feature:** 0000898-chart-checks
**Source:** US-003 (backlog 0000713)
**Priority:** must-have

## User Story

As the human, I see each module that `go.sum` lacks for a listed Go package, so that I approve it at Chart.

## Functional Requirements
- Chart-time dependency approval holds the rule `rm-dependency-module-check`.
- The rule says that Chart runs `go list -deps` for each Go package that a row lists.
- The rule says that Chart records each module that `go.sum` lacks as its own row, or strikes the package.

## Acceptance Criteria
- [ ] AC-1: Rule text
  - Given the standards file in both trees
  - When `rule_text rm-dependency-module-check` runs
  - Then the text holds `go list -deps` and `strikes the package`
- [ ] AC-2: Existing pins hold
  - Given the edited standards file
  - When the suites that read it run
  - Then every assertion passes

## Dependencies
- None.
