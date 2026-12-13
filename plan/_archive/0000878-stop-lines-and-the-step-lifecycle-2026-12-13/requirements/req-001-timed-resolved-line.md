---
title: "Requirement: REQ-001 - A timed Resolved line clears a stop"
summary: "The driver and the status script clear a stop on a Resolved line with a list marker, time, and prefix."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-001 - A timed Resolved line clears a stop

**Skill:** [plan](../../../ravintio-zero/skills/ravintio-plan/SKILL.md)
**Feature:** 0000878-stop-lines-and-the-step-lifecycle
**Source:** US-001
**Priority:** must-have

## User Story

As the coordinator, I want the driver to clear a stop on a timed `Resolved:` line, so that no step stays stopped. (0000854)

## Functional Requirements
- `RESOLVED_LINE` in `step-stops.mjs` allows the same optional list marker, `hh:mm` time, and short prefix as `BLOCK_LINE`.
- `RESOLVED_COUNT` in `initiative-status.mjs` uses the same pattern, so the count of Resolved lines agrees with `step-stops.mjs`.
- `endsOnResolve` and the stop record count use the new pattern.

## Acceptance Criteria
- [ ] AC-1: A timed Resolved line clears the block
  - Given a log with `14:01 P0 Discovery: Blocked: x` and then `18:41 P0 Discovery: Resolved: y`
  - When `blockIn` reads the log
  - Then it returns null
- [ ] AC-2: The status script shows no stop
  - Given the same log in a step worktree
  - When `initiative-status.mjs` runs
  - Then it prints `no live stops`
- [ ] AC-3: A prose line does not clear a stop
  - Given a `Blocked:` line followed by a line `We have Resolved: nothing`
  - When `blockIn` reads the log
  - Then it returns the `Blocked:` line

## Dependencies
- None.
