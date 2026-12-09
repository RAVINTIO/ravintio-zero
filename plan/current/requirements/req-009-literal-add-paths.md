---
title: "Requirement: REQ-009 - Commit guidance names literal paths for git add"
summary: "The commit standards, the ship skill, and the block-forced-add message state that every git add path is literal."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-009 - Commit guidance names literal paths for git add

**Skill:** [plan](../../../ravintio-zero/skills/ravintio-plan/SKILL.md)
**Feature:** 0000842-docs-current-guards-cover-writes
**Source:** US-006
**Priority:** should-have

## User Story

As a step, I read that every `git add` path is literal, so that `block-forced-add` costs no command. (0000832)

## Functional Requirements
- `commit-standards.md` and the ship skill state that every `git add` path is a literal path, with no variable, glob, or brace group.
- The `block-forced-add` message for a variable names the literal-path rule.
- The change only edits message text. The hook's block decisions stay as they are.

## Acceptance Criteria
- [ ] AC-1: The standards name the rule
  - Given `commit-standards.md` and the ship skill
  - When a suite searches each for the literal-path rule
  - Then each holds it
- [ ] AC-2: The hook message names the rule
  - Given a `git add $FILE` command
  - When `block-forced-add` runs
  - Then it exits 2 and its message names the literal-path rule
- [ ] AC-3: A literal path still passes
  - Given a `git add docs/about.md` command
  - When `block-forced-add` runs
  - Then it exits 0

## Bypass forms

The change edits message text only. The rows below show that no form gets past the guard.

| Form | Acceptance criterion |
|------|----------------------|
| Parentheses, such as a subshell | AC-2 (the variable block holds in a subshell, as the existing suite pins) |
| `case` pattern | AC-2 (unchanged) |
| Redirect | AC-2 (unchanged) |
| Brace group | AC-2 (the brace block message is untouched) |

## Dependencies
- None.
