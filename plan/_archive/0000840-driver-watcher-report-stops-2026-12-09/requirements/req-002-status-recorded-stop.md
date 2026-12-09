---
title: "Requirement: REQ-002 - Status shows a recorded stop"
summary: "The status script lists the driver's stop record as a live stop."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-002 - Status shows a recorded stop

**Skill:** [plan](../../../ravintio-zero/skills/ravintio-plan/SKILL.md)
**Feature:** 0000840-driver-watcher-report-stops
**Source:** US-001
**Priority:** must-have

## User Story

As a coordinator, I see a stop that the driver holds in its record file, so that a rewritten log line does not hide it. (0000794)

## Functional Requirements
- `initiative-status.mjs` reads `plan/.initiative-logs/step-{n}.stop.json` through `step-stops.mjs`.
- It lists the record line as `stop step {n}: {line}` and prints `stopped step {n}`.
- `initiative-pause.mjs` and the console read the same collected stops, so no view forks.
- A malformed or symlinked record adds no stop and prints no error.

## Acceptance Criteria
- [ ] AC-1: A record shows as a stop
  - Given a step with a valid record and a build log with no open stop
  - When the status script runs
  - Then it prints `stopped step {n}` and `stop step {n}: {record line}`
- [ ] AC-2: A cleared record shows nothing
  - Given a record whose `resolved` count is below the log's `Resolved:` count
  - When the status script runs
  - Then it prints `running step {n}` and `no live stops`
- [ ] AC-3: A bad record adds no stop
  - Given a record that holds malformed JSON, or a symlink at its path
  - When the status script runs
  - Then it prints the build log result only and exits 0

## Dependencies
- REQ-001 sets the `stopped step` output.
