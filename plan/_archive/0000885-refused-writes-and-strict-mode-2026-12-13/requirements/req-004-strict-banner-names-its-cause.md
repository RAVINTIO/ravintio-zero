---
title: "Requirement: REQ-004 - The strict banner names its cause"
summary: "check-orchestrator-presence.mjs prints which ack state fired the banner, without printing the ack file content."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-004 - The strict banner names its cause

**Skill:** [plan](../../../ravintio-zero/skills/ravintio-plan/SKILL.md)
**Feature:** 0000885-refused-writes-and-strict-mode
**Source:** US-004
**Priority:** must-have

## User Story

As a step session, I read why the strict banner fired, so that I know a task notification is a session id mismatch. (0000802)

## Functional Requirements
- The banner adds one `Cause:` sentence with fixed text. The hook never prints the ack file content.
- The cause is one of three. The hook received no session id. No ack file holds a session id. An ack file holds a value that is not this session id.
- The banner keeps its current text, its `STOP` order, and exit code 0.

## Acceptance Criteria
- [ ] AC-1: No ack file
  - Given strict mode, a session id, and no ack file
  - When a prompt arrives
  - Then the banner holds "Cause: no ack file holds a session id yet"
- [ ] AC-2: A mismatched ack
  - Given an ack file that holds a timestamp, and a session id
  - When a prompt arrives
  - Then the banner holds "Cause: an ack file holds a value that is not this session id"
  - And the banner does not print the timestamp
- [ ] AC-3: No session id
  - Given strict mode and no session id in the hook input
  - When a prompt arrives
  - Then the banner holds "Cause: the hook received no session id"

## Bypass forms

| Form | Acceptance criterion |
|------|----------------------|
| No ack file | AC-1 |
| Ack holds a timestamp or another id | AC-2 |
| No session id | AC-3 |
| Coordinator session | REQ-005 AC-2 |
| Live suite marker | REQ-005 AC-3 |

## Dependencies
- None.

## Input Validation

- [ ] Input source: `plan/.orchestrator-ack` and `plan/.initiative-ack` content
- [ ] Allowed character pattern: the hook never prints the content, so no pattern applies
- [ ] maximum length: not applicable
- [ ] Failure behaviour: an unreadable ack counts as no ack, and the banner prints
- [ ] Logging policy: sanitised value only in output. The banner prints fixed text.
