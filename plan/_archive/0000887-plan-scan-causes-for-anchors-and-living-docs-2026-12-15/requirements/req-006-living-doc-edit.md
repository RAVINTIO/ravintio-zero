---
title: "Requirement: REQ-006 - Living doc edit"
summary: "The fixture-pinned cause greps the tests for each edited file under docs."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-006 - Living doc edit

**Skill:** [plan](../../skills/ravintio-plan/SKILL.md)
**Feature:** 0000887-plan-scan-causes-for-anchors-and-living-docs
**Source:** US-006 (backlog 0000784)
**Priority:** must-have

## User Story

As a plan author, I grep the tests for each edited file under `docs/`, so that shape suites show up early.

## Functional Requirements
- `piv-cause-fixture-pinned` gets a sub-label `Living doc edit`.
- It says to grep `ravintio-zero/tests/` for the name of each file under `docs/` that a unit edits.
- It says to list each match under `## Test impact`.
- The scan keeps 25 non-blank lines, and the two trees match.

## Acceptance Criteria
- [ ] AC-1: Sub-label text
  - Given the reference file in both trees
  - When `rule_text piv-cause-fixture-pinned` runs
  - Then the text holds `Living doc edit`, `docs/`, and `## Test impact`
- [ ] AC-2: Scan cap holds
  - Given the edited reference file and the plan scan section
  - When the suite counts their non-blank lines
  - Then the count is 25 or fewer
- [ ] AC-3: Trees match
  - Given both trees
  - When `cmp` compares the reference file and the new suite
  - Then each pair is identical

## Dependencies
- none
