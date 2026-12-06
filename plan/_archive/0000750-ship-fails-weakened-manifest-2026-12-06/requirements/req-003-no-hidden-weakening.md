---
title: "Requirement: REQ-003 - no hidden weakening"
summary: "A weakening cannot hide behind the working tree, an unreadable manifest, or the PR."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-003 - no hidden weakening

**Skill:** [plan](../../../ravintio-zero/skills/ravintio-plan/SKILL.md)
**Feature:** 0000750-ship-fails-weakened-manifest
**Source:** US-001
**Priority:** must-have

## User Story

As a reviewer, I see each weakening that the branch commits, so that nothing hides it from the review.

## Functional Requirements

- Ship reads both manifest versions from commits.
- A changed manifest that is invalid at `HEAD` fails ship.
- The ship skill copies each `weakened:` line into the PR body.

## Acceptance Criteria

- [ ] AC-1: uncommitted revert
  - Given a commit that adds `mode: starter` to a base manifest
  - When the working tree drops the key, or the schema, without a commit
  - Then ship exits 1 with `starter-added`
- [ ] AC-2: unreadable manifest at `HEAD`
  - Given a committed manifest or schema that is a link, or a manifest with a duplicate key
  - When the working tree copy is valid
  - Then ship exits 1 with `invalid-manifest`
- [ ] AC-3: PR body
  - Given the ship skill
  - When ship prints a `weakened:` line
  - Then rule `docs-ship-check` says to copy that line into the PR body

## Bypass forms

| Form | Acceptance criterion |
|------|----------------------|
| Parentheses, such as a subshell | AC-2 |
| `case` pattern | AC-2 |
| Redirect | AC-2 |
| Brace group | AC-2 |
| An uncommitted edit that hides a commit | AC-1 |
| An uncommitted delete of the schema | AC-1 |
| A link in place of a manifest or the schema | AC-2 |
| A duplicate key | AC-2 |

## Dependencies

- REQ-001 and REQ-002
