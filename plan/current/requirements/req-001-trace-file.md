---
title: "Requirement: REQ-001 - Trace file"
summary: "Each doc step maps to one rule anchor."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-001 - Trace file

**Skill:** [plan](../../../ravintio-zero/skills/ravintio-plan/SKILL.md)
**Feature:** 0000753-trace-process-reference
**Source:** US-001
**Priority:** must-have

## User Story

As a maintainer, I map each doc step to one rule anchor, so that every step names its source.

## Functional Requirements
- `ravintio-zero/tests/fixtures/how-zero-works-trace.tsv` holds one row for each of the 59 steps.
- A row holds the list name, the step number, the anchor id, a step hash, and a rule hash.

## Acceptance Criteria
- [ ] AC-1: Every step has a row
  - Given `docs/how-zero-works.md` lists 30 run steps and 29 initiative steps
  - When `check` reads the trace
  - Then it holds 59 rows, one for each list and number
- [ ] AC-2: Every row names a live anchor
  - Given the trace
  - When `rule_text` reads each anchor id
  - Then each id resolves to one rule

## Dependencies
- REQ-003 adds the anchors that some rows name.
