---
title: "Requirement: REQ-002 - Console shows step detail, the log tail, and the merge queue"
summary: "Console shows step detail, the log tail, and the merge queue."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-002 - Console shows step detail, the log tail, and the merge queue

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000641-local-web-console
**Source:** US-001
**Priority:** must-have

## User Story

As a human on the loop, I read a step's phase, its log, and the queue, so that I see progress between replies.

## Functional Requirements
- The step detail holds the phase, the units done out of planned in P2, and the criteria verified in P3. The reader takes them from the build log in the step worktree.
- The log tail parses stream-json into readable lines and marks tool calls and hook blocks.
- The reader strips tokens and keys from every log line.
- The queue reader lists items in `plan/.initiative-queue/` and each step PR with its CI state. The server polls `gh` at most once a minute.

## Acceptance Criteria
- [ ] AC-1: step detail and events
  - Given a worktree build log with a P2 block that holds 2 of 3 units done
  - When the console reads the step detail and the events
  - Then the detail shows phase P2 and 2 of 3 units, and the events list the same lines `initiative-watch.mjs` prints
- [ ] AC-2: log tail redaction
  - Given a step log that holds a stream-json tool call and a line with `ghp_` followed by 36 characters
  - When the console reads the log tail
  - Then the tool call line carries a tool mark, and the token shows as `[redacted]`
- [ ] AC-3: queue and poll rate
  - Given a queue with 0 items and a fake `gh` that counts calls
  - When the server runs for 3 poll ticks inside one minute
  - Then the queue list is `[]` and the fake `gh` ran once

## Dependencies
- Depends on REQ-001.

## Input Validation

- [ ] Input source: HTTP request body and log text
- [ ] Allowed character pattern: names `[A-Za-z0-9._-]`, steps `[1-9][0-9]{0,2}`, destinations under `plan/` with no `..`
- [ ] maximum length: 64 KiB for a body, 200 characters for a log line
- [ ] Failure behaviour: answer 400 with one error line and run nothing
- [ ] Logging policy: sanitised value only in output
