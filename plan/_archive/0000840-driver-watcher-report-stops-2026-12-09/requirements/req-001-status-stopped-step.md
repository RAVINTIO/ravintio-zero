---
title: "Requirement: REQ-001 - Status shows a stopped step"
summary: "The status script prints stopped step for a running step with an open stop."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-001 - Status shows a stopped step

**Skill:** [plan](../../../ravintio-zero/skills/ravintio-plan/SKILL.md)
**Feature:** 0000840-driver-watcher-report-stops
**Source:** US-001
**Priority:** must-have

## User Story

As a coordinator, I see a running step with an open Blocked: line as stopped, so that I never read a stopped step as running. (0000824)

## Functional Requirements
- `initiative-status.mjs` reads the build log of each running step. It already lists an open `Blocked:` or `Question:` line as `stop step {n}`.
- A step with an open stop prints `stopped step {n}` and no `running step {n}` line.
- The open-stop reader also matches a line that starts with a list marker, such as `- ` or `* `.
- The counts line ends with `, stopped {s}`. The `running` count still includes stopped steps, because three suites pin it.

## Acceptance Criteria
- [ ] AC-1: An open stop reads as stopped
  - Given a running step whose build log ends on `P2 Implement: Blocked: x` with no later `Resolved:` line
  - When the status script runs
  - Then it prints `stopped step {n}` and `stop step {n}: ...` and no `running step {n}` line
- [ ] AC-2: A later Resolved line clears the stop
  - Given the same log with a `Resolved:` line after the stop
  - When the status script runs
  - Then it prints `running step {n}` and `no live stops`
- [ ] AC-3: A bulleted stop line counts
  - Given a running step whose log holds `- 10:12 P2 Implement: Blocked: x`
  - When the status script runs
  - Then it prints `stopped step {n}`

## Dependencies
- REQ-002 adds the recorded stop as a second source.
