---
title: "Requirement: REQ-002 - follow the archived step log"
summary: "A concurrent step's events still print after ship moves its build log."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-002 - follow the archived step log

**Feature:** 0000735-watcher-relays-every-event
**Source:** US-001
**Priority:** must-have

## User Story

As the coordinator, I read a step's events after ship archives its log, so that a late stop still reaches the report.

## Functional Requirements
- If a concurrent step has no `plan/current/build-log.md`, the watcher reads the newest archived build log of that step's feature in its worktree.
- The watcher reads no archive of another feature.

## Acceptance Criteria
- [ ] AC-4: new events after the move
  - Given a running watcher that has read a step's build log
  - When the log moves to the step's archive folder and gains a `Blocked:` line
  - Then the watcher prints that line once and no older event
- [ ] AC-5: another feature's archive
  - Given a step worktree with no current log and an archive of another feature only
  - When the watcher runs
  - Then the heartbeat reads `no build log yet`
- [ ] AC-6: a restored log
  - Given a step whose log moved to the archive and back to `plan/current/`
  - When the watcher reads it again
  - Then no old event prints again

## Dependencies
- REQ-001
