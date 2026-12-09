---
title: "Requirement: REQ-004 - Heartbeat flags a running suite"
summary: "The heartbeat adds suite running when a clean-clone run is alive."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-004 - Heartbeat flags a running suite

**Skill:** [plan](../../../ravintio-zero/skills/ravintio-plan/SKILL.md)
**Feature:** 0000840-driver-watcher-report-stops
**Source:** US-002
**Priority:** must-have

## User Story

As a coordinator, I see when a step runs its full suite, so that I never take a quiet log for a stale one. (0000826)

## Functional Requirements
- The heartbeat adds `suite running {name}, {age}` when a process runs under the step's `.t/ravintio-clean-clone-*` folder.
- `{name}` is the suite file in that process's command line, or `full suite` when none shows.
- `{age}` is the time since the clean-clone folder came into being.
- The stale rule in the `ravintio-initiative` skill says a quiet log during a suite run is not stale.
- The watcher reads the process list with one `ps` call that takes an argument array.

## Acceptance Criteria
- [ ] AC-1: A suite is running
  - Given a stub `ps` that lists a process under the step's clean-clone folder
  - When the watcher prints a heartbeat
  - Then the line holds `suite running` and an age
- [ ] AC-2: No suite is running
  - Given a stub `ps` that lists no such process
  - When the watcher prints a heartbeat
  - Then the line holds no `suite running` text
- [ ] AC-3: The skill names the case
  - Given the `ravintio-initiative` skill
  - When a suite reads its stale rule
  - Then the rule says a quiet log during a suite run is not stale

## Dependencies
- REQ-003 sets the heartbeat line that this adds to.
