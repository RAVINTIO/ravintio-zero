---
title: "Requirement: REQ-003 - The dispatch standard names the scratch repo helper"
summary: "agent-dispatch-standards.md tells a dispatching agent to point units at scratch-repo.sh and keeps the guard unchanged."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-003 - The dispatch standard names the scratch repo helper

**Skill:** [plan](../../../ravintio-zero/skills/ravintio-plan/SKILL.md)
**Feature:** 0000886-guard-advice-and-hook-false-positives
**Source:** US-002
**Priority:** must-have

## User Story

As a dispatched unit, I read the helper in the dispatch template, so that I build a scratch repo the supported way. (0000779)

## Functional Requirements
- `agent-dispatch-standards.md` adds a rule with an anchor. A unit that needs a scratch repo runs `scratch-repo.sh`.
- The dispatch prompt skeleton carries one line that names the helper.
- The rule says the guard stays as it is and a unit never builds a scratch repo with a variable in an add command.

## Acceptance Criteria
- [ ] AC-1: The rule names the helper
  - Given `agent-dispatch-standards.md`
  - When a suite reads the new rule
  - Then the text names `ravintio-zero/tests/helpers/scratch-repo.sh`
- [ ] AC-2: The skeleton names the helper
  - Given the dispatch prompt skeleton
  - When a suite reads it
  - Then one line names the helper
- [ ] AC-3: The guard stays strict
  - Given the same rule
  - When a suite reads it
  - Then the text says the guard stays as it is

## Dependencies
- REQ-002.
