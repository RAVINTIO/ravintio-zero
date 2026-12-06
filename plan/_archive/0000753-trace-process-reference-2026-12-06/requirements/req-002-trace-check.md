---
title: "Requirement: REQ-002 - Trace check"
summary: "A suite fails a step whose anchor, rule text, or sentence does not match the trace."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-002 - Trace check

**Skill:** [plan](../../../ravintio-zero/skills/ravintio-plan/SKILL.md)
**Feature:** 0000753-trace-process-reference
**Source:** US-002
**Priority:** must-have

## User Story

As a maintainer, I run a suite that fails a step with a missing anchor or changed rule, so that the doc stays true.

## Functional Requirements
- `ravintio-zero/tests/helpers/process-trace.mjs check` prints one line for each failure and exits 1.
- `process-trace.mjs record` rewrites the step hash and rule hash of every row.
- The suite runs the real doc and fixture worlds for each failure.

## Acceptance Criteria
- [ ] AC-1: A bad anchor fails
  - Given a trace row whose anchor is missing or appears twice
  - When `check` runs
  - Then it exits 1 and names the list, the step number, and the anchor
- [ ] AC-2: A changed rule or step fails
  - Given a rule text or a step sentence that differs from its recorded hash
  - When `check` runs
  - Then it exits 1 and names the list, the step number, and `rule changed` or `step changed`
- [ ] AC-3: A step with no row fails
  - Given a doc step that the trace omits, or a row for a step that the doc lacks
  - When `check` runs
  - Then it exits 1 and names the step

## Dependencies
- REQ-001 provides the trace.
