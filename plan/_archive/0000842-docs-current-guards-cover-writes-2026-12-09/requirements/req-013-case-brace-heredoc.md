---
title: "Requirement: REQ-013 - gate-write refuses a case, brace group, or heredoc write outside the worktree"
summary: "In a step session, gate-write refuses a write outside the worktree when it sits in a case arm, a brace group, or a heredoc redirect."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-013 - gate-write refuses a case, brace group, or heredoc write outside the worktree

**Skill:** [plan](../../../ravintio-zero/skills/ravintio-plan/SKILL.md)
**Feature:** 0000842-docs-current-guards-cover-writes
**Source:** US-008
**Priority:** must-have

## User Story

As a coordinator, I get a `gate-write` that refuses a write outside the worktree in any shell form. A step cannot hide the write in a `case` arm, a brace group, or a heredoc. (0000839)

## Functional Requirements
- A redirect target inside a `case` arm counts, because the tokenizer reads each command.
- A redirect on a brace group, as in `{ echo x; } > path`, counts.
- A heredoc redirect, as in `cat > path <<EOF`, counts for its target, and the hook skips the heredoc body.

## Acceptance Criteria
- [ ] AC-1: The hook refuses a case arm
  - Given a step session in a worktree
  - When a Bash call runs `case x in x) echo y > {main tree}/a.md;; esac`
  - Then the hook exits 2
- [ ] AC-2: The hook refuses a brace group
  - Given the same session
  - When a Bash call runs `{ echo x; } > {main tree}/a.md`
  - Then the hook exits 2
- [ ] AC-3: The hook refuses a heredoc target
  - Given the same session
  - When a Bash call runs `cat > {main tree}/a.md <<EOF` with a body
  - Then the hook exits 2 and the body text causes no extra refusal

## Bypass forms

| Form | Acceptance criterion |
|------|----------------------|
| Parentheses, such as a subshell | REQ-012 AC-2 |
| `case` pattern | AC-1 |
| Redirect | REQ-012 AC-1 |
| Brace group | AC-2 |
| Heredoc | AC-3 |

## Dependencies
- REQ-011 sets the rule. REQ-015 sets the allowed targets.
