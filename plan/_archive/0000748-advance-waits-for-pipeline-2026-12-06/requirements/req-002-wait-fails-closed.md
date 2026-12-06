---
title: "Requirement: REQ-002 - wait fails closed"
summary: "pipeline-wait.mjs never passes on a read it cannot trust."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-002 - wait fails closed

**Feature:** 0000748-advance-waits-for-pipeline
**Source:** US-005
**Priority:** must-have

## User Story

As a step agent, I get a failure when the wait cannot read the runs, so that an error never passes.

## Functional Requirements

- The script calls `gh` and `git` with argument arrays. `GH_BIN` overrides the `gh` binary.
- The script retries a failed or unparsable read until the limit.
- A list of 100 runs whose oldest run is of the sha never passes, because it may omit runs.
- A run with an empty workflow name counts on its own.

## Acceptance Criteria

- [ ] AC-1: a bad read never passes
  - Given `gh` is missing, exits non-zero, or prints text that is not a JSON list
  - When the script runs past its limit
  - Then it exits 1 and prints `pipeline-wait: timed out`
- [ ] AC-2: bad input is a usage error
  - Given an unknown flag, a sha that is not 40 hex characters, or no branch
  - When the script runs
  - Then it exits 2 and calls no `gh`
- [ ] AC-3: only the newest run of a workflow counts
  - Given an older `cancelled` run and a newer `success` run of one workflow
  - When the script runs
  - Then it exits 0

## Dependencies

- REQ-001
