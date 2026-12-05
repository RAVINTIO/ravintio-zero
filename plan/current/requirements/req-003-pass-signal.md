---
title: "Requirement: REQ-003 - pass-signal"
summary: "The time limit wrapper never turns a failed or stopped suite into a pass."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-003 - pass-signal

**Feature:** 0000744-runner-named-suites
**Source:** US-002
**Priority:** must-have

## User Story

As a step agent, I see a pass only for a suite that passed, so that the limit hides no failure.

## Functional Requirements

- A suite passes only if it exits 0 before its limit.
- A suite that reaches its limit fails, whatever it exits with afterwards.
- A suite that exits non-zero before its limit fails, and the runner does not call it timed out. This includes exit 2, which the runner counted as a skip before.
- If `perl` is missing, or `RAVINTIO_TIMEOUT_NO_PERL=1`, the runner prints one warning and runs each suite with no limit.

## Acceptance Criteria

- [ ] AC-1: a stopped suite that exits 0 still fails
  - Given a suite that traps `TERM` and exits 0
  - When it passes its limit
  - Then the runner counts it as failed and timed out
- [ ] AC-2: other failures are not timeouts
  - Given suites that exit 124 and 2, and one that a signal ends before the limit
  - When the runner runs them
  - Then all three fail, and no `Timed out suites:` list appears
- [ ] AC-3: the fallback keeps the exit code
  - Given `RAVINTIO_TIMEOUT_NO_PERL=1`, a passing suite, and a failing suite
  - When the runner runs them
  - Then it prints one warning, counts one pass and one failure, and exits 1

## Dependencies

- REQ-002
