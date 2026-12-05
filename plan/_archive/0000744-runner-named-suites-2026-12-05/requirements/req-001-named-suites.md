---
title: "Requirement: REQ-001 - named-suites"
summary: "run-tests.sh runs the suites named as its arguments with the environment of a full run."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-001 - named-suites

**Feature:** 0000744-runner-named-suites
**Source:** US-001
**Priority:** must-have

## User Story

As a step agent, I name suites to `run-tests.sh`, so that they run as in a full run.

## Functional Requirements

- Each argument names one suite: a file name, a `regression/{file}` name, or a path to a suite file in either folder.
- A plain file name selects the suite in `tests/`. If `tests/` lacks it, the name selects the one in `regression/`.
- The runner checks every argument before the first suite starts.
- A named run keeps the pre-flight, the suite environment, the tree check, and the totals lines.
- A named run runs the suites in argument order, with the regression suites after the others. A run with no argument runs every suite, as before.
- The implement skill tells a step to run affected suites as arguments of the runner.

## Acceptance Criteria

- [ ] AC-1: named suites run alone with the full run's environment
  - Given a tests folder with a probe suite, a regression suite, and an unnamed suite that fails
  - When the runner gets the probe suite and the regression suite as arguments
  - Then only those two run, the exit code is 0, and the totals count one of each
  - And the probe prints the same environment values as in a full run
- [ ] AC-2: a bad request runs nothing
  - Given an argument that names no suite file, or `RAVINTIO_SHARD` set with an argument
  - When the runner starts
  - Then it prints the reason, runs no suite, and exits 2
- [ ] AC-3: the implement skill names the command
  - Given the rule `implement-affected-tests`
  - When a step agent reads it
  - Then it names `RAVINTIO_TEST_QUIET=1 bash ravintio-zero/tests/run-tests.sh {suite}` and bans a hand-written loop

## Dependencies

- `ravintio-zero/tests/run-tests.sh`
