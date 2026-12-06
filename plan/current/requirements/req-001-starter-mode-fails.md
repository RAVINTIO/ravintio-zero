---
title: "Requirement: REQ-001 - starter mode fails ship"
summary: "Ship fails a base manifest that gains starter mode."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-001 - starter mode fails ship

**Skill:** [plan](../../../ravintio-zero/skills/ravintio-plan/SKILL.md)
**Feature:** 0000750-ship-fails-weakened-manifest
**Source:** US-001
**Priority:** must-have

## User Story

As a reviewer, I get a failure for `mode: starter` on a base manifest, so that no rule turns into a warning.

## Functional Requirements

- `docs-check.mjs ship` compares each changed manifest at the merge base and at `HEAD`.
- It prints a `starter-added` line and exits 1 if a base manifest gains `mode: starter`.
- A manifest that the base does not hold passes in starter mode.

## Acceptance Criteria

- [ ] AC-1: a base manifest gains starter mode
  - Given a base manifest with no `mode` key
  - When the branch adds `mode: starter`, with or without quotes
  - Then ship exits 1 and prints the manifest path with `starter-added`
- [ ] AC-2: a new starter manifest passes
  - Given a branch that adds a doc
  - When `docs-check.mjs init` writes its starter manifest and the branch commits it
  - Then ship exits 0
- [ ] AC-3: a base starter manifest passes
  - Given a base manifest that already holds `mode: starter`
  - When the branch edits another key of it
  - Then ship prints no `starter-added` line

## Bypass forms

The check compares two committed manifest files and reads no command. Parentheses, `case` patterns, redirects, and brace groups reach no tokenizer. REQ-003 lists the forms that the check reads.

| Form | Acceptance criterion |
|------|----------------------|
| Parentheses, such as a subshell | AC-1 |
| `case` pattern | AC-1 |
| Redirect | AC-1 |
| Brace group | AC-1 |
| A quoted `mode` value | AC-1 |

## Dependencies

- None
