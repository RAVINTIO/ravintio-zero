---
title: "Requirement: REQ-003 - claim forms with separators"
summary: "The hook finds a Ready claim behind parentheses, a case pattern, or a quote mark."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-003 - claim forms with separators

**Feature:** 0000749-hook-rejects-ready-without-file
**Source:** US-001
**Priority:** must-have

## User Story

As the human on the loop, I see a false `Ready:` reply rejected, so that each hand-off is real.

## Functional Requirements

- The hook finds the claim when separator characters surround it.

## Acceptance Criteria

- [ ] AC-1: parentheses block
  - Given no ready file
  - When the reply holds `(I-D Advance: Ready: PR #5)`
  - Then the hook prints a `block` decision
- [ ] AC-2: a case pattern blocks
  - Given no ready file
  - When a reply line reads `done) I-D Advance: Ready: PR #5`
  - Then the hook prints a `block` decision
- [ ] AC-3: a quote mark blocks
  - Given no ready file
  - When a reply line reads `> I-D Advance: Ready: PR #5`
  - Then the hook prints a `block` decision

## Bypass forms

| Form | Acceptance criterion |
|------|----------------------|
| Parentheses, such as a subshell | AC-1 |
| `case` pattern | AC-2 |
| Redirect, or a `>` quote line | AC-3 |
| Brace group | REQ-004 AC-1 |
| Markdown marks, time, and `P4 Ship:` before the line | REQ-004 AC-2 |
| Claim inside a sentence | REQ-004 AC-3 |
| No writing output style | REQ-005 AC-1 |
| Claim after 20000 characters | REQ-005 AC-2 |
| Second stop after a block | REQ-005 AC-3 |
| Reply only in the transcript | REQ-006 AC-3 |

## Dependencies

- REQ-001.
