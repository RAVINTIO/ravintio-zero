---
title: "Requirement: REQ-004 - claim forms with wrapping"
summary: "The hook finds a Ready claim behind braces, marks, prefixes, or other words."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-004 - claim forms with wrapping

**Feature:** 0000749-hook-rejects-ready-without-file
**Source:** US-001
**Priority:** must-have

## User Story

As the human on the loop, I see a false `Ready:` reply rejected, so that each hand-off is real.

## Functional Requirements

- The hook finds the claim when other text wraps it.

## Acceptance Criteria

- [ ] AC-1: braces block
  - Given no ready file
  - When the reply holds `{ I-D Advance: Ready: PR #5; }`
  - Then the hook prints a `block` decision
- [ ] AC-2: marks and prefixes block
  - Given no ready file
  - When a reply line reads `**02:30 P4 Ship: I-D Advance: Ready:** PR #5`
  - Then the hook prints a `block` decision
- [ ] AC-3: a claim in a sentence blocks
  - Given no ready file
  - When a sentence holds `I-D Advance: Ready: PR #5`
  - Then the hook prints a `block` decision

## Dependencies

- REQ-001.
