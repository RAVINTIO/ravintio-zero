---
title: "Requirement: REQ-003 - The status script names an ended session"
summary: "The status script prints one line for a step whose session wrote its result and has not exited."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-003 - The status script names an ended session

**Skill:** [plan](../../../ravintio-zero/skills/ravintio-plan/SKILL.md)
**Feature:** 0000878-stop-lines-and-the-step-lifecycle
**Source:** US-003
**Priority:** should-have

## User Story

As the coordinator, I want the status script to name a step that wrote its result and has not exited. (0000866)

## Functional Requirements
- `collect` in `initiative-status.mjs` reads the last 64 KB of `plan/.initiative-logs/step-{n}.log` for each running step with no `ready` file.
- If the last JSON event of that tail has `type` set to `result`, the step joins an `ended` set.
- `main` prints `I-C Run: status: ended step {n}: the session wrote its result and has not exited` for each such step. Every existing line keeps its text.
- The script reads the log as data and refuses a symlinked log.

## Acceptance Criteria
- [ ] AC-1: The script names an ended session
  - Given a running step whose log ends on a `result` event
  - When `initiative-status.mjs` runs
  - Then it prints the `ended step` line for the step
- [ ] AC-2: The script skips a live session
  - Given a running step whose log ends on an `assistant` event
  - When `initiative-status.mjs` runs
  - Then it prints no `ended step` line
- [ ] AC-3: The script rejects a symlinked log
  - Given a step log that is a symlink
  - When `initiative-status.mjs` runs
  - Then it prints `I-C Run: Blocked: refused a symlinked plan path` and exits 1

## Dependencies
- REQ-001 shares `initiative-status.mjs`.
