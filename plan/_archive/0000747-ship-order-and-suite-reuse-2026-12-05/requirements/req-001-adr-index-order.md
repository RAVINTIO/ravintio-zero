---
title: "Requirement: REQ-001 - ADR index order"
summary: "Ship indexes the run ADRs before its docs check."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-001 - ADR index order

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000747-ship-order-and-suite-reuse
**Source:** US-001
**Priority:** should-have

## User Story

As a step agent, I index ADRs before the ship docs check, so that it passes.

## Functional Requirements

- Ship Step 3 holds the rule `shp-archive-adrs` before the rule `docs-ship-check`.
- The rule tells the agent to commit the ADR status and index rows before the check.
- Ship Step 4 holds no ADR rule.

## Acceptance Criteria

- [ ] AC-1: the index comes first
  - Given the ship skill in either pack tree
  - When a reader compares the two rule positions
  - Then `shp-archive-adrs` sits inside Step 3, before `docs-ship-check`
  - And the rule says to commit before the check

## Dependencies

- none
