---
title: "Requirement: REQ-004 - Template close rules"
summary: "The build log template names the Complete line rule and the wall clock rule."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-004 - Template close rules

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000891-build-log-mark-script-and-template
**Source:** US-004 (backlog 0000673)
**Priority:** should-have

## User Story

As a step session, I read the close rules in the build log template, so that the log passes the check.

## Functional Requirements
- A comment in `build-log.template.md` states that a block with a filled `End` needs a `Complete: P{n}` line.
- The comment states that `Wall clock` must be within one minute of `End` minus `Start`.
- The comment names the `Close` command.

## Acceptance Criteria
- [ ] AC-1: the template names both rules
  - Given the build log template
  - When a test reads it
  - Then it holds `Complete: P<n>`, `Wall clock`, `one minute`, and `Close P<n>` in one comment

## Dependencies
- REQ-003.
