---
title: "Requirement: REQ-001 - ready file check"
summary: "A step session cannot end on a Ready reply unless the ready check passes."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-001 - ready file check

**Feature:** 0000749-hook-rejects-ready-without-file
**Source:** US-001
**Priority:** must-have

## User Story

As the human on the loop, I see a false `Ready:` reply rejected, so that each hand-off is real.

## Functional Requirements

- In a step session, the Stop hook runs `initiative-ready.mjs --check` for a reply that claims `Ready:`.
- The hook blocks the stop with a reason that names the helper and the `Blocked:` way out.

## Acceptance Criteria

- [ ] AC-1: a missing file blocks
  - Given a step session with no ready file
  - When the reply holds a `Ready:` line
  - Then the hook prints a `block` decision with a reason
- [ ] AC-2: a valid file passes
  - Given a ready file that holds a PR number
  - When the reply holds a `Ready:` line
  - Then the hook prints no `block` decision
- [ ] AC-3: a bad file blocks
  - Given a ready file that is empty, malformed, or a symlink
  - When the reply holds a `Ready:` line
  - Then the hook prints a `block` decision

## Dependencies

- None.
