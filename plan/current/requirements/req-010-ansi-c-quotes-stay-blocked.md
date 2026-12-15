---
title: "Requirement: REQ-010 - A segment with an ANSI-C quote keeps every quote in view"
summary: "A gh pr or gh issue segment that holds a dollar-single-quote or dollar-double-quote form gets no quote skip."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-010 - A segment with an ANSI-C quote keeps every quote in view

**Skill:** [plan](../../../ravintio-zero/skills/ravintio-plan/SKILL.md)
**Feature:** 0000886-guard-advice-and-hook-false-positives
**Source:** US-004
**Priority:** must-have

## User Story

As a step session, I keep an ANSI-C quote blocked, so that a backslash cannot hide a real add from the guard. (0000683)

## Functional Requirements
- A segment that starts with `gh pr` or `gh issue` and holds `$'` or `$"` loses no quoted span.
- The guard then reads the whole segment as it did before the quote skip.

## Acceptance Criteria
- [ ] AC-1: An escaped closing quote blocks
  - Given a `gh pr create` call with an ANSI-C title that ends in an escaped quote, then a command substitution that adds a variable path
  - When the guard reads it
  - Then it exits 2

## Bypass forms
- The ANSI-C quote `$'...'` with an escaped closing quote.

## Dependencies
- REQ-005.
