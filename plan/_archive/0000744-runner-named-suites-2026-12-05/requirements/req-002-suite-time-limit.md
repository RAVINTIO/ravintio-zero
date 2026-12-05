---
title: "Requirement: REQ-002 - suite-time-limit"
summary: "run-tests.sh stops a suite at its time limit and names it."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-002 - suite-time-limit

**Feature:** 0000744-runner-named-suites
**Source:** US-002
**Priority:** must-have

## User Story

As a step agent, I get the name of a suite past its time limit, so that the step goes on.

## Functional Requirements

- Each suite in a full or named run has a time limit of 1800 seconds.
- `RAVINTIO_SUITE_TIMEOUT` sets another limit, as a whole number of seconds from 1.
- At the limit, the runner stops the suite and its child processes.
- The runner prints `Suite passed its time limit of {n} s: {name}`, and lists the name under `Timed out suites:`.
- The suite also counts as failed and appears under `Failed suites:`.
- In quiet mode, a process that outlives its suite does not hold the runner.

## Acceptance Criteria

- [ ] AC-1: a suite past the limit fails with its name
  - Given a suite that sleeps past a limit of 2 seconds, then a suite that passes
  - When the runner runs both, in quiet mode and in normal mode
  - Then it names the first suite in both lists, runs the second, and exits 1
- [ ] AC-2: the child processes stop
  - Given a suite that starts a long child process, and one orphan that outlives it
  - When the suite passes its limit in quiet mode
  - Then the child process no longer runs, and the runner ends without waiting for the orphan
- [ ] AC-3: a bad limit value stops the run
  - Given `RAVINTIO_SUITE_TIMEOUT` unset, or set to `0`, `abc`, or `-1`
  - When the runner starts
  - Then an unset value means 1800, and each bad value prints the reason, runs no suite, and exits 2

## Dependencies

- `perl` and `ps`
