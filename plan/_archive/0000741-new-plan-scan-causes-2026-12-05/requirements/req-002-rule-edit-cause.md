---
title: "Requirement: REQ-002 - rule edit cause"
summary: "The scan lists suites that pin an edited rule by id."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-002 - rule edit cause

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000741-new-plan-scan-causes
**Source:** US-002
**Priority:** must-have

## User Story

As a pack maintainer, I want the scan to list suites that pin edited rules by id, so that CI passes.

## Functional Requirements

- `test-impact-causes.md` holds a `Rule edit` cause with the anchor `piv-cause-rule-edit`.

## Acceptance Criteria

- [ ] AC-1: the cause names its grep and target section
  - Given the cause list in either pack tree
  - When a reader reads the rule `piv-cause-rule-edit`
  - Then it tells the plan to grep for `assert_rule {id}` for each edited rule anchor
  - And it tells the plan to list each match under `## Test impact`

## Dependencies

- none
