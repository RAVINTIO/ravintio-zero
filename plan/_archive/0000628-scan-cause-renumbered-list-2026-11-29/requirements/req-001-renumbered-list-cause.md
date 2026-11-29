---
title: "Requirement: REQ-001 - renumbered list cause"
summary: "The Test impact scan has a Renumbered list cause that tells the plan what to grep."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-001 - renumbered list cause

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000628-scan-cause-renumbered-list
**Source:** US-001
**Priority:** must-have

## User Story

As a pack maintainer, I want the plan to grep for pinned list numbers, so that P2 finds no late surprise.

## Functional Requirements
- `ravintio-plan/references/test-impact-causes.md` holds a `Renumbered list` cause under the anchor `piv-cause-renumbered-list`.
- The cause tells the plan to grep `ravintio-zero/tests/` for `step {n}`, `^{n}\.`, and fixtures that hold the list.
- The pointer sentence of `ravintio-plan/SKILL.md` joins the scan paragraph, so the scan keeps 22 lines.
- Both pack trees hold the same files.

## Acceptance Criteria
- [ ] AC-1: the cause names its greps
  - Given the plan reads `test-impact-causes.md`
  - When a run reorders a numbered list
  - Then the `piv-cause-renumbered-list` rule names `Renumbered list`, `step {n}`, `^{n}\.`, and fixtures
- [ ] AC-2: the scan keeps its size and the trees match
  - Given the edit is in both trees
  - When the new test runs in either tree
  - Then the scan holds 22 lines or fewer and the changed files are identical in both trees

## Dependencies
- None
