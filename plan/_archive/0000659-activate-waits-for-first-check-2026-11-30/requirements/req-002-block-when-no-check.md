---
title: "Requirement: REQ-002 - Block when no check appears"
summary: "The activate script stops with Blocked and completes nothing when no check shows before the limit."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-002 - Block when no check appears

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000659-activate-waits-for-first-check
**Source:** US-002
**Priority:** must-have

## User Story

As a coordinator, I read a `Blocked:` line when no check appears in time, so that I see the cause and nothing merges.

## Functional Requirements
- If no check shows within the wait limit, the script prints `I-B Activate: Blocked: PR #{n} shows no check after {s} seconds. CI may have failed to start. Nothing merged.` and exits 1.
- The script makes no merge call after that line.
- A limit of 0 polls once and blocks if the PR shows no check.
- A `gh` poll that fails counts as no check.

## Acceptance Criteria
- [ ] AC-1: No check blocks
  - Given a fake `gh` that never lists a check
  - When the script runs with a wait limit of 2 seconds and a poll gap of 1 second
  - Then the script exits 1, prints `I-B Activate: Blocked:`, and logs no merge call
- [ ] AC-2: Zero limit
  - Given a fake `gh` that never lists a check
  - When the script runs with a wait limit of 0
  - Then the script polls once, exits 1, and prints `Blocked:`
- [ ] AC-3: Failed poll
  - Given a fake `gh` whose `--json` call exits 1
  - When the script runs with a wait limit of 0
  - Then the script exits 1 and logs no merge call

## Dependencies
- REQ-001
