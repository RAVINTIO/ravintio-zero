---
title: "Requirement: REQ-004 - CI baseline"
summary: "baseline-failures.mjs records from a CI log, and P0 start actions name the CI route."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-004 - CI baseline

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000895-p0-start-order-and-baseline-timing
**Source:** US-004 (0000668)
**Priority:** should-have

## User Story

As the agent, I record the baseline from a CI log, so that P0 waits for no local suite run.

## Functional Requirements

- `baseline-failures.mjs` strips a leading ISO-8601 timestamp and a following space from each input line before it reads `Failed suites:`, suite names, and `Feature suites:`.
- Input with no timestamp reads as before.
- The P0 baseline rule says a step may record the baseline from the last CI run of the initiative branch on the base commit. If no such log exists, the step runs the local suite as before.
- A CI log without the `Feature suites:` totals line still exits 2 and writes no file.

## Acceptance Criteria

- [ ] AC-1: Timestamped log records
  - Given a CI log where each line starts with `2026-12-15T10:00:00.0000000Z ` and holds one failed suite and a totals line
  - When `baseline-failures.mjs record` reads it
  - Then it writes the suite name to the baseline file and exits 0
- [ ] AC-2: Unfinished log stays refused
  - Given a timestamped log with no `Feature suites:` line
  - When `baseline-failures.mjs record` reads it
  - Then it exits 2 and writes no file
- [ ] AC-3: Rule text names the CI route
  - Given the P0 start actions reference
  - When a reader opens rule `p0-start-baseline`
  - Then the rule names the CI log route and keeps the local fallback

## Dependencies

- None.
