---
title: "Requirement: REQ-003 - new pack folder cause"
summary: "The scan names what a new top-level pack folder needs, and keeps a size cap of 25 lines."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-003 - new pack folder cause

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000741-new-plan-scan-causes
**Source:** US-003
**Priority:** must-have

## User Story

As a pack maintainer, I want the scan to name what a new pack folder needs, so that P2 needs no second full run.

## Functional Requirements

- `test-impact-causes.md` holds a `New pack folder` cause with the anchor `piv-cause-pack-folder`.
- The Test impact scan holds 25 non-blank lines or fewer, and each cap suite allows 25.

## Acceptance Criteria

- [ ] AC-1: the cause names the suites
  - Given the cause list in either pack tree
  - When a reader reads the rule `piv-cause-pack-folder`
  - Then it names a new top-level folder under `ravintio-zero/`
  - And it names `test-0000019-req-005-self-description-check.sh` and `test-0000042-req-009-pack-identifiers.sh`
- [ ] AC-2: the cause names the README work
  - Given the same rule
  - When a reader reads it
  - Then it names a README pack table row
  - And it names `README.md` in `## Component Paths`
- [ ] AC-3: the cap and the trees hold
  - Given the edited pack
  - When the new suite counts the scan lines and compares the two trees
  - Then the scan holds 25 lines or fewer
  - And the cause list and the new suite match in both trees

## Dependencies

- REQ-001 and REQ-002 edit the same file.
