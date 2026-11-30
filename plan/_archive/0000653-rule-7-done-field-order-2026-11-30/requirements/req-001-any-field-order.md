---
title: "Requirement: REQ-001 - Rule 7 reads inline in any Done field"
summary: "Check 7 finds an inline or docs unit whatever order the Done fields use."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-001 - Rule 7 reads inline in any Done field

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000653-rule-7-done-field-order
**Source:** US-001
**Priority:** must-have

## User Story

As a maintainer, I want rule 7 to find `inline` in any `Done:` field, so that a swapped line cannot skip the RED check.

## Functional Requirements
- Check 7 treats a `Done:` line as inline when any of its first three fields equals `inline`.
- Check 7 treats a `Done:` line as docs when any of its first three fields equals `docs`.
- A `Done:` line without class fields stays valid.

## Acceptance Criteria
- [ ] AC-1: Swapped fields need a RED line
  - Given a log with `- Done: U1 (inline, primary, none, {time})` and no RED or GREEN line
  - When the check runs
  - Then the check exits 1 and names the missing RED and GREEN lines for U1
- [ ] AC-2: Standard form still passes
  - Given a log with RED, GREEN, and `- Done: U2 (code, inline, none, {time})`
  - When the check runs
  - Then no finding names U2
- [ ] AC-3: Older line stays valid
  - Given a log with `- Done: U3 ({time})`
  - When the check runs
  - Then no finding names U3

## Dependencies
- none
