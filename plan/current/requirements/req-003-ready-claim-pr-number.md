---
title: "Requirement: REQ-003 - Ready claim names the confirmed PR"
summary: "The reply hook blocks a Ready claim with another PR number."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-003 - Ready claim names the confirmed PR

**Feature:** 0000900-doc-trigger-guards
**Source:** US-003
**Priority:** must-have

## User Story

As the coordinator, I read only the confirmed PR number in a Ready reply, so that the hand-off is correct.

## Functional Requirements
- For a Ready claim, every PR number after the status on its line equals the confirmed number.
- `PR {n}`, `PR #{n}`, and a bare `#{n}` count as PR numbers.

## Acceptance Criteria
- [ ] AC-1: wrong number
  - Given a ready file that holds 5
  - When a step reply claims `I-D Advance: Ready: PR #9`
  - Then the hook blocks the stop
- [ ] AC-2: second number
  - Given a ready file that holds 5
  - When the claim line names `PR #5` and then `#9`
  - Then the hook blocks the stop
- [ ] AC-3: correct number
  - Given a ready file that holds 5
  - When the claim line names only `PR #5`, and a later line names `PR #9`
  - Then the hook passes the reply

## Bypass forms

| Form | Acceptance criterion |
|------|----------------------|
| Wrong number | AC-1 |
| Right number first, wrong number second | AC-2 |
| Text forms of the claim | REQ-004 |

## Dependencies
- none
