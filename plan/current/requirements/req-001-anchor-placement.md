---
title: "Requirement: REQ-001 - Anchor placement"
summary: "The anchor edit cause says where a new anchor goes."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-001 - Anchor placement

**Skill:** [plan](../../skills/ravintio-plan/SKILL.md)
**Feature:** 0000887-plan-scan-causes-for-anchors-and-living-docs
**Source:** US-001 (backlog 0000757)
**Priority:** must-have

## User Story

As a plan author, I read where a new anchor goes, so that it does not split the rule above it.

## Functional Requirements
- `piv-cause-anchor-edit` states that a new anchor goes after the last bullet of the rule above it.
- The bullet keeps its existing key terms `Anchor edit`, `wc -c`, `setup`, and `assert_`.

## Acceptance Criteria
- [ ] AC-1: Placement sentence
  - Given the reference file in both trees
  - When `rule_text piv-cause-anchor-edit` runs
  - Then the text holds `after the last bullet of the rule above it`
- [ ] AC-2: Existing pins hold
  - Given the edited bullet
  - When `test-0000620-req-001-002-anchor-edit-cause.sh` runs
  - Then every assertion passes

## Dependencies
- REQ-002 edits the same bullet.
