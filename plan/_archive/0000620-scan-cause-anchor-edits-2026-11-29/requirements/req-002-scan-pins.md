---
title: "Requirement: REQ-002 - Scan pins"
summary: "A test checks that the plan skill names the cause, and the scan size caps allow the new line."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-002 - Scan pins

**Skill:** [plan](../../../ravintio-zero/skills/ravintio-plan/SKILL.md)
**Feature:** 0000620-scan-cause-anchor-edits
**Source:** US-002
**Priority:** must-have

## User Story

As a pack maintainer, I want a test that checks the plan skill names the cause. A later edit then cannot drop it.

## Functional Requirements
- A new suite `test-0000620-req-001-002-anchor-edit-cause.sh` exists in both test trees.
- The suite checks the cause text, the plan skill pointer to the reference, and that both trees match.
- The scan holds 22 non-empty lines with the new bullet. Each of the seven suites that cap the scan at 21 lines caps it at 22.
- The ledger `helpers/anchor-conversions.txt` holds a `converted:` line for the new suite in both trees.

## Acceptance Criteria
- [ ] AC-1: Plan skill names the cause
  - Given the plan skill and its reference
  - When the new suite reads the scan text
  - Then the scan names the `Anchor edit` cause through the pointer in `SKILL.md`
- [ ] AC-2: Caps allow the new line
  - Given the seven suites that cap the scan size
  - When each suite counts the scan lines
  - Then each reports 22 lines against a cap of 22 and passes
- [ ] AC-3: Trees match
  - Given the new suite and the ledger line
  - When a script compares the two test trees
  - Then the files are identical

## Dependencies
- REQ-001
