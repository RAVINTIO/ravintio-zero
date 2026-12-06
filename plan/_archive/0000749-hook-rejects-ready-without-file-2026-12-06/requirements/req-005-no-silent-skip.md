---
title: "Requirement: REQ-005 - no silent skip"
summary: "Style files, reply length, and a repeat stop do not skip the check."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-005 - no silent skip

**Feature:** 0000749-hook-rejects-ready-without-file
**Source:** US-001
**Priority:** must-have

## User Story

As the human on the loop, I see a false `Ready:` reply rejected, so that each hand-off is real.

## Functional Requirements

- The check runs before every early exit of the writing rules.

## Acceptance Criteria

- [ ] AC-1: no output style still blocks
  - Given no writing output style and no ready file
  - When the reply holds a `Ready:` line
  - Then the hook prints a `block` decision
- [ ] AC-2: a long reply still blocks
  - Given no ready file
  - When the `Ready:` line follows 20000 characters
  - Then the hook prints a `block` decision
- [ ] AC-3: a repeat stop still blocks
  - Given no ready file and `stop_hook_active` set to true
  - When the reply holds a `Ready:` line
  - Then the hook prints a `block` decision

## Dependencies

- REQ-001.
