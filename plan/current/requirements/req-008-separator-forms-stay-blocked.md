---
title: "Requirement: REQ-008 - Parentheses, brace groups, and case patterns stay blocked"
summary: "A real add command after a gh call in a subshell, brace group, or case pattern keeps its block."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-008 - Parentheses, brace groups, and case patterns stay blocked

**Skill:** [plan](../../../ravintio-zero/skills/ravintio-plan/SKILL.md)
**Feature:** 0000886-guard-advice-and-hook-false-positives
**Source:** US-004
**Priority:** must-have

## User Story

As a step session, I keep each separator form blocked, so that no group hides a real add from the guard. (0000683)

## Functional Requirements
- The quote skip runs on the segment that starts with `gh pr` or `gh issue`. The split on `(`, `)`, `{`, `}`, and backticks still runs on every segment.

## Acceptance Criteria
- [ ] AC-1: A subshell blocks
  - Given a `gh pr create` call followed by a subshell that adds a variable path
  - When the guard reads it
  - Then it exits 2
- [ ] AC-2: A brace group blocks
  - Given a `gh pr create` call followed by a brace group that adds a variable path
  - When the guard reads it
  - Then it exits 2
- [ ] AC-3: A case pattern blocks
  - Given a `case` pattern whose body adds a variable path, after a `gh pr create` call
  - When the guard reads it
  - Then it exits 2

## Bypass forms
- Parentheses, brace groups, and `case` patterns.

## Dependencies
- REQ-005.
