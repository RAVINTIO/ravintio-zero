---
title: "Requirement: REQ-004 - Suites that read a section"
summary: "The reference file edit cause greps for suites that read a section by heading and suites that count rows."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-004 - Suites that read a section

**Skill:** [plan](../../skills/ravintio-plan/SKILL.md)
**Feature:** 0000887-plan-scan-causes-for-anchors-and-living-docs
**Source:** US-004 (backlog 0000768)
**Priority:** must-have

## User Story

As a plan author, I grep for `orch_section` and for suites that count rows, so that I list every reader.

## Functional Requirements
- `piv-cause-reference-edit` says to grep the tests for `orch_section` with each edited section heading.
- It also says to grep for suites that count an added table row or list item.
- The bullet keeps its key terms `test-0000151-req-011-orchestrator-references-split.sh`, `every base line`, `boot template`, and `read the cap from the suite`.

## Acceptance Criteria
- [ ] AC-1: Section grep
  - Given the reference file in both trees
  - When `rule_text piv-cause-reference-edit` runs
  - Then the text holds `orch_section`, `heading`, and `count`
- [ ] AC-2: Existing pins hold
  - Given the edited bullet
  - When `test-0000567-req-001-002-size-cap-frozen-lines.sh` runs
  - Then every assertion passes

## Dependencies
- none
