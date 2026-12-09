---
title: "Requirement: REQ-001 - inline batch plans one unit"
summary: "Units that share a batch and run inline are one unit."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-001 - inline batch plans one unit

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000742-plan-batch-guard-pin-rules
**Source:** US-001
**Priority:** must-have

## User Story

As a pack maintainer, I want inline units that share a batch planned as one unit, so that ship does not block.

## Functional Requirements

- `ravintio-plan/references/plan-rules.md` holds the rule `plan-inline-batch-one-unit`.
- The Pack Index of the plan skill names `references/plan-rules.md`.

## Acceptance Criteria

- [ ] AC-1: the rule merges inline units
  - Given the plan rules in either pack tree
  - When a reader reads the rule `plan-inline-batch-one-unit`
  - Then it tells the plan to list units that share a batch and run inline as one unit
  - And it names check 11 of `build-log-check.mjs`
- [ ] AC-2: the plan skill points to the rules
  - Given the plan skill
  - When a reader reads its Pack Index
  - Then a row names `references/plan-rules.md`
  - And the row names the concurrency plan, a guard or hook change, and a dependency pin

## Dependencies

- none
