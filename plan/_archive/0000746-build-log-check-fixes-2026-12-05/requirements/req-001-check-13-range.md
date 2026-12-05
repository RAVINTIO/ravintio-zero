---
title: "Requirement: REQ-001 - Check 13 reads the step's own commits"
summary: "Check 13 ignores merge commits and commits that arrive through a merge."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-001 - Check 13 reads the step's own commits

**Feature:** 0000746-build-log-check-fixes
**Source:** US-001
**Priority:** must-have

## User Story

As a step agent, I merge the base branch, so that its commits never trip check 13.

## Functional Requirements
- Check 13 of `build-log-check.mjs` reads its commit range with `--first-parent --no-merges`.
- The finding text and the one-minute margin of check 13 do not change.

## Acceptance Criteria
- [ ] AC-1: a merged base commit gives no finding
  - Given a step with no own artefact commit and a merged base commit dated after its `Complete: P2` time
  - When the check runs
  - Then the output holds no `Early Complete` finding
- [ ] AC-2: a merged base commit does not hide an early line
  - Given an older merged base commit and an own artefact commit dated after the `Complete: P2` time
  - When the check runs
  - Then the output holds an `Early Complete: P2` finding

## Dependencies
- none
