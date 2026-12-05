---
title: "Requirement: REQ-001 - Backlog ids above the base counter"
summary: "In an active initiative, a backlog id reservation starts at the higher of the local and base counters."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-001 - Backlog ids above the base counter

**Feature:** 0000738-reserve-ids-against-base
**Source:** US-001
**Priority:** must-have

## User Story

As a step session, I reserve a backlog id above the base counter, so that it is free on the initiative branch.

## Functional Requirements

- In an active initiative, `reserve-id.mjs` reads the counter on the initiative branch on `origin`.
- The block starts at the higher of the local value and the base value.
- If the script can't read `origin`, it warns on stderr and uses the local value.
- The script ignores a chart that isn't a regular file, and a base value too large for the local width.
- No tracked content of a repo may supply git configuration to the read.

## Acceptance Criteria

- [ ] AC-1: the base counter is higher
  - Given an active initiative whose branch on `origin` holds a higher counter
  - When a step reserves two ids
  - Then the script prints the base value and the next value
  - And the local counter holds the base value plus two
- [ ] AC-2: the local counter is higher
  - Given a local counter above the base counter
  - When a step reserves an id
  - Then the script prints the local value
- [ ] AC-3: `origin` can't be read
  - Given an active initiative and an `origin` that is missing, unreachable, or without the branch
  - When a step reserves an id
  - Then the script prints the local value and exits 0
  - And stderr holds one line that starts with `reserve-id: warning:`

## Dependencies

- None

## Input Validation

- [ ] Input source: the `**Branch:**` field of `initiative.md` and the counter on `origin`
- [ ] Allowed character pattern: `initiative/\d{7}-[a-z0-9-]+` for the branch, digits for the counter
- [ ] maximum length: 200 characters for the branch, 15 digits for the counter
- [ ] Failure behaviour: warn and use the local counter
- [ ] Logging policy: the warning never prints the raw value
