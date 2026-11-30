---
title: "Requirement: REQ-005 - Console queues an item, drains a step, and offers nothing else"
summary: "Console queues an item, drains a step, and offers nothing else."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-005 - Console queues an item, drains a step, and offers nothing else

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000641-local-web-console
**Source:** US-002
**Priority:** must-have

## User Story

As a human on the loop, I queue an instruction or drain a finished step, so that I need no coordinator turn.

## Functional Requirements
- The queue control writes `plan/.initiative-queue/{name}/item.md`. The file holds a `**Step:**` line and a `**Destination:**` line. The name follows the queue name rule and the destination sits under `plan/`.
- The drain control runs `initiative-queue.mjs drain --step {n}`.
- The server has no route to merge a PR, resume a step, prompt a step, or edit the tree.

## Acceptance Criteria
- [ ] AC-1: queue an item
  - Given a fixture repo and a valid item body
  - When the test POSTs a queue item for step 5
  - Then `initiative-queue.mjs list --step 5` prints the item name and destination
- [ ] AC-2: drain and empty drain
  - Given a queue with one item for step 5
  - When the test POSTs drain for step 5 twice
  - Then the first run prints `drained: {name}` and the second prints `drained: none`
- [ ] AC-3: no forbidden route
  - Given a running console and a valid token
  - When the test sends POST to `/api/merge`, `/api/resume`, `/api/prompt`, and `/api/edit`
  - Then each gets 404

## Dependencies
- Depends on REQ-003.

## Input Validation

- [ ] Input source: HTTP request body and log text
- [ ] Allowed character pattern: names `[A-Za-z0-9._-]`, steps `[1-9][0-9]{0,2}`, destinations under `plan/` with no `..`
- [ ] maximum length: 64 KiB for a body, 200 characters for a log line
- [ ] Failure behaviour: answer 400 with one error line and run nothing
- [ ] Logging policy: sanitised value only in output
