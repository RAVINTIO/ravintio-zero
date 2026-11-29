---
title: "Requirement: REQ-003 - watcher own build log"
summary: "The watcher reads only the running step's own build log."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-003 - watcher own build log

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000622-restart-refreshes-stale-worktree
**Source:** US-003
**Priority:** should-have

## User Story

As the coordinator, I want the watcher to read only a running step's own log, so that the heartbeat names the right phase.

## Functional Requirements
- In concurrent mode the watcher reads only `plan/.initiative-worktrees/step-{n}/plan/current/build-log.md` for a running step.
- If that file does not exist, the heartbeat reads `step {n}: no build log yet` and names no phase.
- In the serial path the watcher reads an archived build log only if its folder name starts with the running step's feature id. Otherwise the heartbeat reads `step {n}: no build log yet`.

## Acceptance Criteria
- [ ] AC-1: no worktree log prints no phase
  - Given a running step, no worktree build log, and an archived log of another feature
  - When the watcher prints the heartbeat
  - Then the line reads `no build log yet` and holds no phase
- [ ] AC-2: a worktree log gives its phase
  - Given a worktree build log that reaches P1
  - When the watcher prints the heartbeat
  - Then the line names phase P1
- [ ] AC-3: the serial path matches the feature id
  - Given a serial run with only an archived log of another feature
  - When the watcher prints the heartbeat
  - Then the line reads `no build log yet` and the watcher prints no event from that log

## Dependencies
- None
