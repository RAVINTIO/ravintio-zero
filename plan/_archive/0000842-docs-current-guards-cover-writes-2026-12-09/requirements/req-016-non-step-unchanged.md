---
title: "Requirement: REQ-016 - gate-write changes nothing outside a step session"
summary: "A session with no step variable, an unreadable target, or a hook error gets the same result as today."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-016 - gate-write changes nothing outside a step session

**Skill:** [plan](../../../ravintio-zero/skills/ravintio-plan/SKILL.md)
**Feature:** 0000842-docs-current-guards-cover-writes
**Source:** US-008
**Priority:** must-have

## User Story

As a coordinator, I get a `gate-write` that widens nothing. The change refuses more writes and lets through none that the hook refuses today. (0000839)

## Functional Requirements
- With `RAVINTIO_INITIATIVE_STEP` unset or not `1`, the hook gives the same result as before this change.
- A Bash target built from a variable or a command substitution still passes, as the header comment documents.
- A hook error still exits 0, as ADR-005 sets.
- A suite compares the old and new hook on a set of inputs and checks that no input moves from exit 2 to exit 0.

## Acceptance Criteria
- [ ] AC-1: A human session keeps its result
  - Given a session with no `RAVINTIO_INITIATIVE_STEP`
  - When a `Write` call targets a file outside the project root
  - Then the hook exits 0 as before
- [ ] AC-2: No input widens
  - Given a list of inputs that the old hook refuses
  - When the new hook runs each input in a step session and in a human session
  - Then each input still exits 2
- [ ] AC-3: An unreadable target passes
  - Given a step session
  - When a Bash call redirects to `$OUT`
  - Then the hook exits 0, as the documented limit says

## Bypass forms

| Form | Acceptance criterion |
|------|----------------------|
| Parentheses, such as a subshell | AC-2 |
| `case` pattern | AC-2 |
| Redirect | AC-2 |
| Brace group | AC-2 |
| Variable target | AC-3 |

## Dependencies
- REQ-011 to REQ-015.
