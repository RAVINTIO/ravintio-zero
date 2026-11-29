---
title: "Requirement: REQ-003 - Report format suite finds the repo root"
summary: "The report format suite builds the repo root from its own path so it reads docs in a clean clone."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-003 - Report format suite finds the repo root

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000625-clean-clone-suite-gaps
**Source:** US-001
**Priority:** must-have

## User Story

As a maintainer, I want three suites to pass or skip in a clean clone, so that P3 shows no `new:` failure.

## Functional Requirements
- `test-0000450-req-004-report-format.sh` sets `REPO_DIR` to `$ZERO_DIR/..`, the folder that holds `ravintio-zero/` and `docs/`.
- The suite reads `docs/decisions-index.md` and `docs/architecture-overview.md` from that folder.
- The suite makes no other change to its assertions.

## Acceptance Criteria
- [ ] AC-1: Docs read in a copied tree
  - Given a throwaway folder that holds copies of `ravintio-zero/` and `docs/`
  - When the suite runs from that folder
  - Then it exits 0 and prints no `FAIL:` line
- [ ] AC-2: A missing doc still fails
  - Given the same folder with `docs/architecture-overview.md` removed
  - When the suite runs from that folder
  - Then it prints a `FAIL:` line for AC-4

## Dependencies
- `ravintio-zero/tests/helpers/assert.sh`
