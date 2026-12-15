---
title: "Requirement: REQ-003 - Git in a caller's repo"
summary: "The diff reader cause names a test with an embedded bare repository."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-003 - Git in a caller's repo

**Skill:** [plan](../../skills/ravintio-plan/SKILL.md)
**Feature:** 0000887-plan-scan-causes-for-anchors-and-living-docs
**Source:** US-003 (backlog 0000762)
**Priority:** must-have

## User Story

As a plan author, I add a test with an embedded bare repository, so that repo config stays untrusted.

## Functional Requirements
- `piv-cause-diff-reader` gets a sub-label `Git in a caller's repo`.
- It applies if a unit runs git in a folder that a caller names. The plan then adds a test with an embedded bare repository.
- The bullet keeps its key terms `Diff reader`, `add, rename, and delete`, and `three worlds`.

## Acceptance Criteria
- [ ] AC-1: Sub-label text
  - Given the reference file in both trees
  - When `rule_text piv-cause-diff-reader` runs
  - Then the text holds `Git in a caller's repo` and `embedded bare repository`
- [ ] AC-2: Existing pins hold
  - Given the edited bullet
  - When `test-0000577-req-001-diff-reader-cause.sh` runs
  - Then every assertion passes

## Dependencies
- none
