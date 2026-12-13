---
title: "Requirement: REQ-002 - A session ends at its result event"
summary: "The driver stops a step session at its result event and stops the leftover child processes."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-002 - A session ends at its result event

**Skill:** [plan](../../../ravintio-zero/skills/ravintio-plan/SKILL.md)
**Feature:** 0000878-stop-lines-and-the-step-lifecycle
**Source:** US-002
**Priority:** must-have

## User Story

As the coordinator, I want the driver to end a session at its `result` event, so that no leftover process holds a ready PR. (0000866)

## Functional Requirements
- `runStep` in `initiative-run.mjs` notes a `result` event. If the child has not exited after a grace period, the driver stops the child and each of its descendants, then resolves the step.
- The grace period defaults to 5 seconds. `RAVINTIO_RESULT_GRACE_MS` replaces it, so a suite can set a short one.
- The driver finds the descendants with a read of `ps -axo pid=,ppid=` and signals only pids in the tree of its own child.
- A session that ended on a `result` event without `is_error` resolves with code 0. A result with `is_error` keeps the real exit status.

## Acceptance Criteria
- [ ] AC-1: A session with a leftover process ends
  - Given a stub `claude` that prints a `result` event and keeps a child process running
  - When the driver runs the step
  - Then the driver resolves the step within the grace period and runs the queue
- [ ] AC-2: The leftover process stops
  - Given the same stub
  - When the driver resolves the step
  - Then the child process of the stub no longer runs
- [ ] AC-3: An unrelated process survives
  - Given a process that is not a descendant of the stub
  - When the driver stops the session
  - Then that process still runs

## Dependencies
- None.
