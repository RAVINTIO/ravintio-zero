---
title: "Requirement: REQ-002 - the check fails closed"
summary: "Only a confirmed check result lets a Ready reply pass."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-002 - the check fails closed

**Feature:** 0000749-hook-rejects-ready-without-file
**Source:** US-001
**Priority:** must-have

## User Story

As the human on the loop, I see a false `Ready:` reply rejected, so that each hand-off is real.

## Functional Requirements

- The check passes only on exit 0 with the line `initiative-ready: ready holds PR #{n}`.
- Each other result blocks the stop.

## Acceptance Criteria

- [ ] AC-1: a missing script blocks
  - Given a project with no `initiative-ready.mjs`
  - When the reply holds a `Ready:` line
  - Then the hook prints a `block` decision
- [ ] AC-2: a silent exit 0 blocks
  - Given a check script that exits 0 and prints nothing
  - When the reply holds a `Ready:` line
  - Then the hook prints a `block` decision
- [ ] AC-3: a signal blocks
  - Given a check script that a signal ends
  - When the reply holds a `Ready:` line
  - Then the hook prints a `block` decision

## Dependencies

- REQ-001.
