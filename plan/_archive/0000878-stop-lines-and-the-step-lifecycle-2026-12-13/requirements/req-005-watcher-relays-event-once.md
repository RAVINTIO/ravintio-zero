---
title: "Requirement: REQ-005 - The watcher relays a phase event once"
summary: "A changed time or wording on a Complete or Resolved line prints no second watcher event."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-005 - The watcher relays a phase event once

**Skill:** [plan](../../../ravintio-zero/skills/ravintio-plan/SKILL.md)
**Feature:** 0000878-stop-lines-and-the-step-lifecycle
**Source:** US-005
**Priority:** should-have

## User Story

As the coordinator, I want one watcher event for each step and phase, so that a rewritten line prints nothing new. (0000869)

## Functional Requirements
- `newEvents` in `initiative-watch.mjs` counts an event under a key. A `Complete:` or `Resolved:` line keys on its phase prefix and status. The key drops the time and wording.
- A `Blocked:` or `Question:` line keys on its text without the leading time.
- The watcher prints the first copy of each key, in file order. A count never falls.

## Acceptance Criteria
- [ ] AC-1: A rewritten Complete line prints once
  - Given a build log with `P4 Ship: Complete: a` that the step rewrites as `15:34 P4 Ship: Complete: b`
  - When the watcher runs a second pass
  - Then it prints no second event
- [ ] AC-2: A reworded Resolved line prints once
  - Given a `P0 Discovery: Resolved: x` line that the step rewords
  - When the watcher runs a second pass
  - Then it prints no second event
- [ ] AC-3: A new phase still prints
  - Given a `P1 Plan: Complete: x` line after a `P0 Discovery: Complete: y` line
  - When the watcher runs
  - Then it prints both events

## Dependencies
- None.
