---
title: "Requirement: REQ-003 - Runner discovery check"
summary: "The scan compares a new test file with the discovery rule of run-tests.sh."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-003 - Runner discovery check

**Skill:** [plan](../../skills/ravintio-plan/SKILL.md)
**Feature:** 0000888-plan-scan-causes-for-doc-readers-and-pins
**Source:** US-005 (backlog 0000700)
**Priority:** must-have

## User Story

As a plan author, I compare each new test file with the discovery rule of `run-tests.sh`. The runner then flags no file as undiscovered.

## Functional Requirements
- The `New test file` text of `piv-cause-new-test-file` also holds a `Discovery rule` cause. It compares the file name and folder with `is_known_file` in `ravintio-zero/tests/run-tests.sh` and lists each mismatch.
- Every existing term of the bullet stays.

## Acceptance Criteria
- [ ] AC-1: Discovery rule
  - Given the causes file in both trees
  - When `rule_text piv-cause-new-test-file` runs
  - Then the text holds `Discovery rule`, `is_known_file`, `run-tests.sh`, and `suite-shaped file in a subfolder`
- [ ] AC-2: Existing terms stay
  - Given the edited causes file
  - When `test-0000383`, `test-0000562`, `test-0000577`, `test-0000627`, and `test-0000887` run
  - Then every assertion passes
- [ ] AC-3: Two trees match
  - Given the edited files and the new suite
  - When `cmp` compares each file in `src/ravintio-zero/` with `ravintio-zero/`
  - Then no file differs

## Dependencies
- REQ-001 and REQ-002 edit files in the same skill.
