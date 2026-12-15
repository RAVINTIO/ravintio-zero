---
title: "Requirement: REQ-004 - Doc glob lane rule"
summary: "Chart-time lanes holds the rule `rm-lanes-doc-globs`."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-004 - Doc glob lane rule

**Skill:** [plan](../../skills/ravintio-plan/SKILL.md)
**Feature:** 0000898-chart-checks
**Source:** US-004 (backlog 0000792)
**Priority:** must-have

## User Story

As the human, I see Chart put steps that force one doc edit in one lane, so that no PR conflicts.

## Functional Requirements
- Chart-time lanes holds the rule `rm-lanes-doc-globs`.
- The rule says that Chart reads the `update_when` globs in `docs/manifest/`.
- The rule says that Chart puts steps that force the same doc edit in one lane.

## Acceptance Criteria
- [ ] AC-1: Rule text
  - Given the standards file in both trees
  - When `rule_text rm-lanes-doc-globs` runs
  - Then the text holds `update_when` and `one lane`
- [ ] AC-2: Existing pins hold
  - Given the edited standards file
  - When the suites that read it run
  - Then every assertion passes

## Dependencies
- None.
