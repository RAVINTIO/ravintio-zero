---
title: "Requirement: REQ-009 - Suite slots"
summary: "A step waits for a free slot before a clean-clone suite run."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-009 - Suite slots

**Skill:** [plan](../../../ravintio-zero/skills/ravintio-plan/SKILL.md)
**Feature:** 0000840-driver-watcher-report-stops
**Source:** US-006
**Priority:** should-have

## User Story

As a coordinator, I limit the full suites that run at once, so that four suites do not slow each other. (0000818)

## Functional Requirements
- The chart accepts `**Suite concurrency:** {n}`. The default is 2.
- `clean-clone-test.mjs` takes a slot before it runs the command. It holds the slot as a lock file under the main root's `plan/.initiative-logs/suite-slots/`. It frees the slot on every exit.
- A step that waits prints `clean-clone-test: waiting for a suite slot` and, on start, `clean-clone-test: waited {seconds}s for a suite slot`. The step logs the line in its build log.
- A slot held by a dead process counts as free.
- A run with no initiative takes no slot.

## Acceptance Criteria
- [ ] AC-1: A third suite waits
  - Given a slot count of 2 and two live holders
  - When a third run starts
  - Then it prints the waiting line and starts only after a holder exits
- [ ] AC-2: A dead holder frees its slot
  - Given a slot file that names a process that no longer runs
  - When a run starts
  - Then it takes the slot and prints no waiting line
- [ ] AC-3: The wait shows in the output
  - Given a run that waited
  - When it ends the wait
  - Then it prints the waited line with the length in seconds

## Dependencies
- None.
