---
title: "Requirement: REQ-001 - Block links to the active chart"
summary: "Block links to the active chart."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-001 - Block links to the active chart

**Feature:** 0000899-archived-chart-paths-and-activation
**Source:** US-001
**Priority:** must-have

## User Story

As a coordinator, I get a failed PR check for a link to the active chart, so that no link goes stale.

## Functional Requirements
- `chart-link-check.mjs --base {ref}` reads the lines the branch adds under `src/{component}/docs/`.
- Both workflow files run it, and `database-standards.md` states the citation rule.

## Acceptance Criteria
- [ ] AC-1: added link
  - Given a branch that adds a doc line with the path, also in a renamed file
  - When the check runs
  - Then it names the file and exits 1
- [ ] AC-2: clean branch
  - Given a branch that adds the path only outside `docs/`, or deletes a doc that holds it
  - When the check runs
  - Then it exits 0
- [ ] AC-3: bad base
  - Given a base ref that git cannot read, or that starts with `-`
  - When the check runs
  - Then it exits 2

## Bypass forms

| Form | Acceptance criterion |
|------|----------------------|
| Parentheses, `case` pattern, redirect, brace group | AC-1, because the check reads file text and no command |
| Renamed file with an added line | AC-1 |
| Uncommitted working tree edit | AC-2, because the check reads commits only |

## Dependencies
- None
