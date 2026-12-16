---
title: "Requirement: REQ-002 - Process group stop"
summary: "Process group stop for the eval runner."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-002 - Process group stop

**Feature:** 0000903-eval-clone-isolation
**Source:** US-002
**Priority:** must-have

## User Story

As a maintainer, I get results only after the brief's processes stop, so that none can change an output.

## Functional Requirements

- The runner starts setup and each brief as the leader of a process group.
- The runner stops the group on exit, on timeout, and on `SIGINT`, `SIGTERM`, `SIGHUP`, or `SIGQUIT`.

## Acceptance Criteria

- [ ] AC-1: leftover process
  - Given a command that leaves a process running and exits
  - When the runner reads the results
  - Then that process no longer runs
- [ ] AC-2: timeout
  - Given a command that runs past `--timeout`
  - When the limit ends
  - Then the command and its children stop, and the brief reads `timed out`
- [ ] AC-3: runner signal
  - Given a brief that is running
  - When the runner gets `SIGTERM`
  - Then the command stops, and the runner exits 1

## Dependencies

- `ravintio-zero/scripts/eval-run.mjs`
