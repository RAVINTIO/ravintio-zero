---
title: "Requirement: REQ-002 - Queue reads the run conclusion"
summary: "When a check stays pending past MQ_PENDING_MS, the queue reads the workflow run conclusion and counts a passing run as passed."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-002 - Queue reads the run conclusion

**Skill:** [plan](../../../ravintio-zero/skills/ravintio-plan/SKILL.md)
**Feature:** 0000881-queue-check-reads-and-recovery
**Source:** US-002
**Priority:** must-have

## User Story

As the queue, I read the run conclusion when a check stays pending too long, so that a passing run counts as passed.

## Functional Requirements
- `MQ_PENDING_MS` sets the limit. The default is 900000.
- When a listed check stays `pending` past the limit, the queue runs `gh run list --commit {sha} --json databaseId,status,conclusion`.
- If at least one run exists and every run has status `completed` and conclusion `success`, the queue treats the listed checks as passed. The pipeline wait still runs.
- Otherwise the queue keeps waiting until `MQ_TIMEOUT_MS`.

## Acceptance Criteria
- [ ] AC-1: Completed run passes
  - Given a fake `gh` that lists one `pending` check and one `completed` run with conclusion `success`
  - When the check stays pending past `MQ_PENDING_MS`
  - Then the queue goes on and prints a line that names the run conclusion read
- [ ] AC-2: Running run keeps waiting
  - Given a fake `gh` that lists one `pending` check and one `in_progress` run
  - When the pending limit passes
  - Then the queue keeps waiting and stops only at `MQ_TIMEOUT_MS`
- [ ] AC-3: Failed run never passes
  - Given a fake `gh` that lists one `pending` check and one run with conclusion `failure`
  - When the pending limit passes
  - Then the queue does not treat the check as passed

## Dependencies
- REQ-001 shares the wait loop in `merge-queue.mjs`.
