---
title: "Requirement: REQ-001 - Console status matches the status script"
summary: "Console status matches the status script."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-001 - Console status matches the status script

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000641-local-web-console
**Source:** US-001
**Priority:** must-have

## User Story

As a human on the loop, I read the run state on one page, so that I see the driver and each step.

## Functional Requirements
- `console-read.mjs` returns the driver state, the counts, and each ready, running, and stopped step. It calls the reader that `initiative-status.mjs` exports.
- `initiative-status.mjs` keeps its printed output and exports its reader. Importing it runs nothing.

## Acceptance Criteria
- [ ] AC-1: JSON matches the script
  - Given a fixture repo with a chart, a lock, one ready step, one running step, and one stop
  - When the test reads the console status JSON and runs `initiative-status.mjs`
  - Then the driver state, the counts, each ready PR, each running step, and each stop match
- [ ] AC-2: no initiative
  - Given a repo with no `plan/current-initiative/initiative.md`
  - When the console reads the status
  - Then it returns `{"initiative":null}` and does not throw
- [ ] AC-3: symlinked plan path
  - Given a fixture where `plan/.initiative-control` is a symlink
  - When the console reads the status
  - Then it returns an `error` field with the refusal text and no other data

## Dependencies
- Depends on `initiative-status.mjs` and `initiative-chart.mjs`.
