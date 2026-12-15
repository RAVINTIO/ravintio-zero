---
title: "Requirement: REQ-006 - A quoted substitution in a gh call stays blocked"
summary: "A quoted span that holds a command substitution is not inert, so the guard still reads it."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-006 - A quoted substitution in a gh call stays blocked

**Skill:** [plan](../../../ravintio-zero/skills/ravintio-plan/SKILL.md)
**Feature:** 0000886-guard-advice-and-hook-false-positives
**Source:** US-004
**Priority:** must-have

## User Story

As a step session, I keep the guard on a command that a quote hides, so that the quote skip adds no way past it. (0000683)

## Functional Requirements
- A double-quoted span that holds `$(` or a backtick stays in the segment.
- The guard then reads a `git add` with a variable inside that span and blocks it.

## Acceptance Criteria
- [ ] AC-1: A `$(` substitution blocks
  - Given a `gh pr create` call whose title holds `$(` with an add command and a variable
  - When the guard reads it
  - Then it exits 2
- [ ] AC-2: A backtick substitution blocks
  - Given the same call with a backtick in place of `$(`
  - When the guard reads it
  - Then it exits 2
- [ ] AC-3: A forced add after the call blocks
  - Given a `gh pr create` call joined by `&&` to a forced add
  - When the guard reads it
  - Then it exits 2

## Bypass forms
- `$(` and backtick substitutions.
- A real command joined by `&&`.

## Dependencies
- REQ-005.
