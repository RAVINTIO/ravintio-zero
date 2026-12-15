---
title: "Requirement: REQ-003 - Suite run log lines"
summary: "P0 and P3 log the end time and length of each background suite run, and a check reads the line format."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-003 - Suite run log lines

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000895-p0-start-order-and-baseline-timing
**Source:** US-003 (0000685)
**Priority:** should-have

## User Story

As the human, I read the end time and length of each suite run in the log, so that a slow run shows its cause.

## Functional Requirements

- The P0 baseline rule and the P3 test step say to log `Suite run: {baseline | P3} ended ({ISO-8601 timestamp}, {minutes} minutes)` when the background command exits.
- The ship build assessment compares the baseline and P3 durations in the build report.
- `build-log-check.mjs` adds check 16. A line that starts with `Suite run:` must match the format above, with a whole number of minutes.

## Acceptance Criteria

- [ ] AC-1: Rule text
  - Given the P0 start actions, the P3 test step, and the ship steps reference
  - When a reader opens each
  - Then each names the `Suite run:` line, and the ship text names the comparison
- [ ] AC-2: Malformed line fails
  - Given a log with `Suite run: baseline ended soon`
  - When `build-log-check.mjs` runs
  - Then it exits 1 and the finding names the line
- [ ] AC-3: Well-formed line passes
  - Given a log with `Suite run: P3 ended (2026-12-15T18:30:00Z, 99 minutes)`
  - When `build-log-check.mjs` runs
  - Then check 16 reports no finding

## Dependencies

- REQ-002 shares `build-log-check.mjs`, so the units run in sequence.
