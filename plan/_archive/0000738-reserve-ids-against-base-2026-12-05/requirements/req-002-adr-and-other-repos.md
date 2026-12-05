---
title: "Requirement: REQ-002 - ADR numbers above the base counter"
summary: "The ADR counter follows the base rule, and the read changes no git state."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-002 - ADR numbers above the base counter

**Feature:** 0000738-reserve-ids-against-base
**Source:** US-002
**Priority:** must-have

## User Story

As a step session, I reserve an ADR number above the base counter, so that two ADRs don't share a number.

## Functional Requirements

- The base rule applies to any counter file that `--file` names inside the repo.
- With no active initiative, the script reads no remote.
- The base read changes no branch, ref, index, or working tree file.

## Acceptance Criteria

- [ ] AC-1: the ADR counter
  - Given an active initiative whose base `docs/adr/.next-id` is higher
  - When a step runs `reserve-id.mjs --file docs/adr/.next-id`
  - Then the script prints the base value as a four-digit number
- [ ] AC-2: no active initiative
  - Given a repo with no active initiative
  - When a user reserves an id
  - Then the script prints the local value and writes nothing to stderr
- [ ] AC-3: the read leaves git state alone
  - Given an active initiative with a higher base counter
  - When a step reserves an id
  - Then every ref and `FETCH_HEAD` stay as they were
  - And the counter file is the only changed file

## Dependencies

- REQ-001
