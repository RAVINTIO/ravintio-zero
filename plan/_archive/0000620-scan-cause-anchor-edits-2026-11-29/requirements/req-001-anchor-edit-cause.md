---
title: "Requirement: REQ-001 - Anchor edit cause"
summary: "The test impact scan has an Anchor edit cause that names three greps."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-001 - Anchor edit cause

**Skill:** [plan](../../../ravintio-zero/skills/ravintio-plan/SKILL.md)
**Feature:** 0000620-scan-cause-anchor-edits
**Source:** US-001
**Priority:** must-have

## User Story

As a pack maintainer, I want the plan scan to have an `Anchor edit` cause with three greps. The plan then lists each consumer of an edited file before P2.

## Functional Requirements
- `test-impact-causes.md` holds one new bullet with the rule anchor `piv-cause-anchor-edit`. It starts with the bold label `Anchor edit:`.
- The first grep finds `wc -c` on the edited file, which finds the byte cap suites.
- The second grep finds the files that setup renders into installs.
- The third grep finds ratchet suites that count `assert_` lines.
- Both trees hold the same text, and no existing line of the file changes.

## Acceptance Criteria
- [ ] AC-1: Cause and greps named
  - Given the reference file in either tree
  - When a reader looks up rule `piv-cause-anchor-edit`
  - Then it names `Anchor edit`, `wc -c`, `setup`, and `assert_`
- [ ] AC-2: Trees match
  - Given the reference file in both trees
  - When a script compares the two copies
  - Then they are identical

## Dependencies
- None
