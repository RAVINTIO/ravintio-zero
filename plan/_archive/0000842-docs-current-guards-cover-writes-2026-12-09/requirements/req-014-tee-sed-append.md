---
title: "Requirement: REQ-014 - gate-write refuses tee, sed -i, and append forms outside the worktree"
summary: "In a step session, gate-write refuses tee, sed -i, and the append and combined redirect forms when the target lies outside the worktree."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-014 - gate-write refuses tee, sed -i, and append forms outside the worktree

**Skill:** [plan](../../../ravintio-zero/skills/ravintio-plan/SKILL.md)
**Feature:** 0000842-docs-current-guards-cover-writes
**Source:** US-008
**Priority:** must-have

## User Story

As a coordinator, I get a `gate-write` that refuses each write form that the tokenizer reads. The worktree rule then covers every route the hook sees. (0000839)

## Functional Requirements
- A `tee` argument outside the worktree counts as a target.
- A `sed -i` file argument outside the worktree counts as a target.
- The redirect forms `>>`, `>|`, `&>`, and `&>>` count as targets.

## Acceptance Criteria
- [ ] AC-1: The hook refuses tee
  - Given a step session in a worktree
  - When a Bash call runs `echo x | tee {main tree}/a.md`
  - Then the hook exits 2
- [ ] AC-2: The hook refuses sed -i
  - Given the same session
  - When a Bash call runs `sed -i s/a/b/ {main tree}/a.md`
  - Then the hook exits 2
- [ ] AC-3: The hook refuses append and combined redirects
  - Given the same session
  - When a Bash call runs `echo x >> {main tree}/a.md`, `echo x >| {main tree}/a.md`, or `echo x &> {main tree}/a.md`
  - Then the hook exits 2 for each command

## Bypass forms

| Form | Acceptance criterion |
|------|----------------------|
| Parentheses, such as a subshell | REQ-012 AC-2 |
| `case` pattern | REQ-013 AC-1 |
| Redirect | AC-3 |
| Brace group | REQ-013 AC-2 |
| `tee` | AC-1 |
| `sed -i` | AC-2 |

## Dependencies
- REQ-011 sets the rule. REQ-015 sets the allowed targets.
