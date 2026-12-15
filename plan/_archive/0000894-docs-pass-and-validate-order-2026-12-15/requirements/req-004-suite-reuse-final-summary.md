---
title: "Requirement: req-004 - The reuse check reads the final summary block only"
summary: "The reuse check reads the final summary block only."
status: "active"
version: "0.1.0"
---
# Requirement: req-004 - The reuse check reads the final summary block only

**Skill:** [plan](../../../ravintio-zero/skills/ravintio-plan/SKILL.md)
**Feature:** 0000894-docs-pass-and-validate-order
**Source:** US-004
**Priority:** should-have

## User Story

As a step agent, I rely on `suite-reuse.mjs` to refuse an untrusted run, so that P3 never reuses a stale run.

## Functional Requirements

- The check reads the failed-suite list and the verdict from the final summary block only.
- The check refuses a run whose summary holds a `Changed paths:`, `Changed skills:`, or `Undiscovered files:` line.

## Acceptance Criteria

- [ ] AC-1: Earlier summary ignored
  - Given an output with a nested summary before the final summary
  - When the check runs
  - Then the failed-suite list comes from the final summary block only
- [ ] AC-2: Runner change refused
  - Given a final summary with a failed suite and a `Changed skills:` line
  - When the check runs
  - Then it prints `run:` and exits 1
- [ ] AC-3: Verdict must match the exit code
  - Given a final summary that says `All tests passed.` and an exit line with code 1
  - When the check runs
  - Then it prints `run:` and exits 1

## Dependencies

- Backlog entry 0000776, gaps 1 and 2.
