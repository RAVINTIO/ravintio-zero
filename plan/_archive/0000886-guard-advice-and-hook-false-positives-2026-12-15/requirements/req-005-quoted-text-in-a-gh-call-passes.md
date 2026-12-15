---
title: "Requirement: REQ-005 - Quoted text in a gh pr or gh issue call passes the guard"
summary: "block-forced-add ignores inert quoted text in a segment that starts with gh pr or gh issue."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-005 - Quoted text in a gh pr or gh issue call passes the guard

**Skill:** [plan](../../../ravintio-zero/skills/ravintio-plan/SKILL.md)
**Feature:** 0000886-guard-advice-and-hook-false-positives
**Source:** US-004
**Priority:** must-have

## User Story

As a step session, I raise a PR whose title names `git add`, so that the guard passes a call that runs none. (0000683)

## Functional Requirements
- `block-forced-add.mjs` removes each inert quoted span from a segment whose first words are `gh pr` or `gh issue`, before any other check on that segment.
- A quoted span is inert when it holds no `$(` and no backtick. Single quotes are always inert.
- The skip applies to no other first word.

## Acceptance Criteria
- [ ] AC-1: A `gh pr create` call passes
  - Given a call with `git add` in a double-quoted title and a variable in `--body-file`
  - When the guard reads it
  - Then it exits 0
- [ ] AC-2: A `gh issue create` call passes
  - Given the same title and a variable body path in a `gh issue create` call
  - When the guard reads it
  - Then it exits 0
- [ ] AC-3: A single-quoted title passes
  - Given a `gh pr create` call with `git add` in a single-quoted title and a variable body path
  - When the guard reads it
  - Then it exits 0

## Bypass forms
REQ-006 to REQ-009 cover each form.

## Dependencies
- None.
