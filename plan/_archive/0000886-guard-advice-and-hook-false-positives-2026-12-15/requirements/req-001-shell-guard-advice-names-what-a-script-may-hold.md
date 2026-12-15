---
title: "Requirement: REQ-001 - Shell guard advice names what a script may hold"
summary: "Rule rm-shell-guards says a script never runs a blocked action and names the tasks a script may hold."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-001 - Shell guard advice names what a script may hold

**Skill:** [plan](../../../ravintio-zero/skills/ravintio-plan/SKILL.md)
**Feature:** 0000886-guard-advice-and-hook-false-positives
**Source:** US-001
**Priority:** must-have

## User Story

As a coordinator, I read that a script never runs a blocked action, so that no script becomes a way round a guard. (0000766)

## Functional Requirements
- Rule `rm-shell-guards` in `roadmap-standards.md` drops "Put such a command in a script instead".
- The rule says a script never runs an action that a guard blocks.
- The rule names the repeated tasks a script may hold: a status read, a report build, and a suite run.
- The rule keeps its anchor and its sentence "Never ask to widen them."

## Acceptance Criteria
- [ ] AC-1: The old advice is gone
  - Given `roadmap-standards.md`
  - When a suite reads the rule `rm-shell-guards`
  - Then the text lacks "Put such a command in a script instead"
- [ ] AC-2: The new limit appears
  - Given the same rule
  - When a suite reads it
  - Then the text says a script never runs an action that a guard blocks
- [ ] AC-3: The old strictness stays
  - Given the same rule
  - When a suite reads it
  - Then the text keeps "Never ask to widen them." and names both guards

## Dependencies
- None.
