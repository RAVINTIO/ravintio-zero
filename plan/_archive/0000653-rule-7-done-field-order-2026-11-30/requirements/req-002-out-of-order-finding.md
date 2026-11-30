---
title: "Requirement: REQ-002 - Out-of-order Done finding"
summary: "Check 7 reports a Done line whose inline or docs value sits in the wrong field."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-002 - Out-of-order Done finding

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000653-rule-7-done-field-order
**Source:** US-002
**Priority:** must-have

## User Story

As a maintainer, I want an out-of-order `Done:` line to fail the check, so that the log keeps the standard form.

## Functional Requirements
- Check 7 reports a finding when `inline` sits in the first or third `Done:` field.
- Check 7 reports a finding when `docs` sits in the second or third `Done:` field.
- The finding names the unit, the value, and the field where it belongs.

## Acceptance Criteria
- [ ] AC-1: Inline in the class field
  - Given a log with RED, GREEN, and `- Done: U4 (inline, primary, none, {time})`
  - When the check runs
  - Then the check exits 1 and the finding names U4 and the tier field
- [ ] AC-2: Docs in the tier field
  - Given a log with RED, GREEN, and `- Done: U5 (content, docs, low, {time})`
  - When the check runs
  - Then the check exits 1 and the finding names U5 and the class field
- [ ] AC-3: Fenced example
  - Given a Done line inside a code fence with `inline` in the first field
  - When the check runs
  - Then no finding names that unit

## Dependencies
- REQ-001
