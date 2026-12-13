---
title: "Requirement: REQ-005 - The strict banner states the ack effect and adds no quiet path"
summary: "The banner says that the ack write can change a tracked file, and the hook adds no condition that silences it."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-005 - The strict banner states the ack effect and adds no quiet path

**Skill:** [plan](../../../ravintio-zero/skills/ravintio-plan/SKILL.md)
**Feature:** 0000885-refused-writes-and-strict-mode
**Source:** US-004
**Priority:** must-have

## User Story

As a step session, I read what the ack write changes, so that I keep a saved suite run. (0000789)

## Functional Requirements
- The banner adds one sentence. It says the ack write can change a tracked file. It also says a saved suite run stays reusable only if the write comes first.
- The hook adds no condition that silences the banner. The one existing silence stays: a live `plan/.suite-running` marker in a step session (ADR-0344).
- `clean-clone-test.mjs` and `suite-reuse.mjs` stay unchanged.
- The hook exits 0 in every path.

## Acceptance Criteria
- [ ] AC-1: The step banner states the effect
  - Given a step session, strict mode, and no live suite marker in the source repo
  - When a prompt arrives while a clean clone run goes on
  - Then the banner prints, and it holds "can change a tracked file"
- [ ] AC-2: The coordinator banner keeps its cause
  - Given a coordinator session with an active initiative and a mismatched ack
  - When a prompt arrives
  - Then the initiative banner prints and holds a `Cause:` sentence
- [ ] AC-3: The one silence stays and no other appears
  - Given a step session with a live marker, and then a dead marker
  - When a prompt arrives each time
  - Then the live marker prints nothing and the dead marker prints the banner

## Bypass forms

| Form | Acceptance criterion |
|------|----------------------|
| Clean clone run, marker only in the clone | AC-1 |
| Coordinator session | AC-2 |
| Live marker, dead marker | AC-3 |
| Non-step session with a live marker | AC-3 (the banner prints, as before) |

## Dependencies
- REQ-004 (the same banner text).
