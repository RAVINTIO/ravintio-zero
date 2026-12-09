---
title: "Requirement: REQ-012 - gate-write refuses a shell redirect outside the worktree"
summary: "In a step session, gate-write refuses a Bash redirect, a subshell redirect, and a redirect after cd when the target lies outside the worktree."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-012 - gate-write refuses a shell redirect outside the worktree

**Skill:** [plan](../../../ravintio-zero/skills/ravintio-plan/SKILL.md)
**Feature:** 0000842-docs-current-guards-cover-writes
**Source:** US-008
**Priority:** must-have

## User Story

As a coordinator, I get a `gate-write` that refuses a shell redirect outside the worktree. A step then cannot write into the main tree through Bash. (0000839)

## Functional Requirements
- The hook applies the REQ-011 rule to each target that `shellTargets` returns for a Bash command.
- A target after `cd` into a path outside the worktree counts as outside, because the tracker joins it to the new folder.
- A target that `shellTargets` cannot read, such as one built from a variable, passes as it does today.

## Acceptance Criteria
- [ ] AC-1: The hook refuses a plain redirect
  - Given a step session in a worktree
  - When a Bash call runs `echo x > {main tree}/docs/a.md`
  - Then the hook exits 2 and names the worktree and the path
- [ ] AC-2: The hook refuses a subshell redirect
  - Given the same session
  - When a Bash call runs `(cd {main tree}; echo x > a.md)` or `(echo x) > {main tree}/a.md`
  - Then the hook exits 2 for each command
- [ ] AC-3: The hook refuses a redirect after cd
  - Given the same session
  - When a Bash call runs `cd {main tree} && echo x > a.md`
  - Then the hook exits 2

## Bypass forms

| Form | Acceptance criterion |
|------|----------------------|
| Parentheses, such as a subshell | AC-2 |
| `case` pattern | REQ-013 AC-1 |
| Redirect | AC-1 |
| Brace group | REQ-013 AC-2 |
| `cd` before a relative target | AC-3 |

## Dependencies
- REQ-011 sets the rule. REQ-015 sets the allowed targets.
