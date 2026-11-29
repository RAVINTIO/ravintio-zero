---
title: "Requirement: REQ-001 - Pin update marker"
summary: "build-log-check.mjs accepts a Pin update line without a postmortem when the plan names the suite."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-001 - Pin update marker

**Skill:** [plan](../../../ravintio-zero/skills/ravintio-plan/SKILL.md)
**Feature:** 0000629-pin-update-marker
**Source:** US-001
**Priority:** must-have

## User Story

As a step agent, I log a `Pin update:` line for a planned pin change, so that ship needs no postmortem for it.

## Functional Requirements
- The marker form is `Pin update: {suite file}: {reason} ({ISO-8601 timestamp})`.
- Check 8 reads `plan/current/execution-plan.md` next to the build log. It passes a `Pin update:` line when that plan names the suite file.
- If the plan does not name the suite, or does not exist, check 8 reports a finding that names the suite.
- A `Pin update:` line adds no stop, so it needs no `Postmortem:` line. Each `Rework:` line still needs one.
- The governance standard, the exception-stops reference and the `build-log` template document the marker. Both trees hold the same text.

## Acceptance Criteria
- [ ] AC-1: Named suite passes
  - Given a build log with a `Pin update:` line and no `Postmortem:` line
  - When the plan names the suite file and check 8 runs
  - Then check 8 reports no finding
- [ ] AC-2: Unnamed suite fails
  - Given a build log with a `Pin update:` line for a suite the plan does not name
  - When check 8 runs
  - Then it reports a finding that names the suite
- [ ] AC-3: Rework still needs a postmortem
  - Given a build log with a `Rework:` line and no `Postmortem:` line
  - When check 8 runs
  - Then it still reports the missing postmortem

## Dependencies
- None
