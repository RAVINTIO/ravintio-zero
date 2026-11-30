---
title: "Requirement: REQ-004 - Console pauses the run and starts or stops the driver"
summary: "Console pauses the run and starts or stops the driver."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-004 - Console pauses the run and starts or stops the driver

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000641-local-web-console
**Source:** US-002
**Priority:** must-have

## User Story

As a human on the loop, I click pause or a driver control, so that the coordinator's own scripts run.

## Functional Requirements
- The pause control runs `initiative-pause.mjs request`. The cancel control removes `plan/.initiative-control/pause`.
- The start control runs `initiative-run.mjs` only when no lock exists.
- The stop control sends SIGTERM to the pid in the lock and to no other process. It needs `confirm: true`.

## Acceptance Criteria
- [ ] AC-1: pause and cancel
  - Given a fixture repo with no pause file
  - When the test POSTs pause, then cancel
  - Then the pause file equals the output of `initiative-pause.mjs request`, and cancel removes it
- [ ] AC-2: start refuses a lock
  - Given a fixture repo with a lock that holds a live pid
  - When the test POSTs driver start
  - Then the response is 409 and no process starts
- [ ] AC-3: stop signals the lock pid only
  - Given a lock that holds the pid of a test process and a step `running` file that holds another pid
  - When the test POSTs driver stop with `confirm: true`
  - Then only the lock pid gets the signal, and a POST without `confirm` gets 400

## Dependencies
- Depends on REQ-003.

## Input Validation

- [ ] Input source: HTTP request body and log text
- [ ] Allowed character pattern: names `[A-Za-z0-9._-]`, steps `[1-9][0-9]{0,2}`, destinations under `plan/` with no `..`
- [ ] maximum length: 64 KiB for a body, 200 characters for a log line
- [ ] Failure behaviour: answer 400 with one error line and run nothing
- [ ] Logging policy: sanitised value only in output
