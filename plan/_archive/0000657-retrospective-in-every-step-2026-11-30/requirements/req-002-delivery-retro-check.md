---
title: "Requirement: REQ-002 - Delivery retrospective check"
summary: "initiative-retro-check.mjs lists each step with no retrospective, and I-E Delivery runs it."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-002 - Delivery retrospective check

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000657-retrospective-in-every-step
**Source:** US-002
**Priority:** should-have

## User Story

As a coordinator, I want delivery to list each step with no retrospective, so that a gap shows before the initiative PR.

## Functional Requirements
- `scripts/initiative-retro-check.mjs` reads the feature ids from the step table in `plan/current-initiative/initiative.md`.
- It lists each step whose feature id has no file starting with it in `plan/retrospectives/`.
- Flags `--initiative PATH` and `--retros DIR` replace the default paths.
- It reads only those two paths and finishes in under 1 second on 100 records.
- I-E Delivery runs the script and reports each gap. A gap never blocks delivery.

## Acceptance Criteria
- [ ] AC-1: Gap listed
  - Given a step table with two feature ids and one record that starts with the first id
  - When the script runs with `--initiative` and `--retros`
  - Then it names the second step and exits 1
- [ ] AC-2: No gap
  - Given a record for every feature id in the step table
  - When the script runs
  - Then it prints no step and exits 0
- [ ] AC-3: Delivery runs the script
  - Given the roadmap standards text
  - When a reader looks up I-E Delivery
  - Then it names `initiative-retro-check.mjs` as a command to run and says a gap never blocks delivery

## Dependencies
- none
