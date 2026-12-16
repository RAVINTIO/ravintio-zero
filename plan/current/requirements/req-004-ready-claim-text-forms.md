---
title: "Requirement: REQ-004 - Ready claim text forms"
summary: "The number compare holds for marks, case, spacing, and prefixes."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-004 - Ready claim text forms

**Feature:** 0000900-doc-trigger-guards
**Source:** US-003
**Priority:** must-have

## User Story

As the coordinator, I get the number compare for any written form of a claim, so that formatting hides nothing.

## Functional Requirements
- The compare reads through punctuation and Markdown marks around a number.
- The compare applies to each form that the Ready check already detects.

## Acceptance Criteria
- [ ] AC-1: punctuation and marks
  - Given a ready file that holds 5
  - When the claim wraps the number 9 in bold, code, parentheses, braces, or brackets
  - Then the hook blocks the stop
- [ ] AC-2: case and spacing
  - Given a ready file that holds 5
  - When the claim reads `i-d  advance : ready: pr9`
  - Then the hook blocks the stop
- [ ] AC-3: changed prefix
  - Given a ready file that holds 5
  - When the claim with 9 follows `P4 Ship:`, `>`, or other words
  - Then the hook blocks the stop

## Bypass forms

| Form | Acceptance criterion |
|------|----------------------|
| Parentheses, such as a subshell | AC-1 |
| `case` pattern | AC-1 |
| Redirect | AC-3 |
| Brace group | AC-1 |
| Markdown marks | AC-1 |
| Letter case and spaces | AC-2 |
| Changed prefix | AC-3 |

## Dependencies
- REQ-003
