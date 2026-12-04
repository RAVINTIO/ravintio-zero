---
title: "Requirement: REQ-001 - Wait for the first check"
summary: "The activate script polls until the activation PR shows a check, then watches."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-001 - Wait for the first check

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000659-activate-waits-for-first-check
**Source:** US-001
**Priority:** must-have

## User Story

As a coordinator, I wait for the PR to show a check, so that a CI start failure never ends in a silent merge.

## Functional Requirements
- After the PR opens, the script polls `gh pr checks {n} --json name --jq length` until the count is at least 1.
- The poll gap is `RAVINTIO_ACTIVATE_CHECK_POLL` seconds, default 5.
- The wait limit is `RAVINTIO_ACTIVATE_CHECK_WAIT` seconds, default 120.
- Once a check shows, the script runs `gh pr checks {n} --watch` as before.

## Acceptance Criteria
- [ ] AC-1: Late check
  - Given a fake `gh` that lists no check for the first two polls and one check after
  - When the script runs with a poll gap of 1 second
  - Then the script polls three times, then runs `pr checks 7 --watch`, then completes the activation
- [ ] AC-2: Check at once
  - Given a fake `gh` that lists one check on the first poll
  - When the script runs
  - Then the script polls once and then completes the activation
- [ ] AC-3: Resume
  - Given a stopped run that left the PR open
  - When the script runs again
  - Then the script polls for a check on the reused PR before it watches

## Dependencies
- none
