---
title: "Requirement: REQ-007 - Shell wrappers and other first words stay blocked"
summary: "The quote skip applies only to gh pr and gh issue, so sh -c, eval, and other first words keep today's block."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-007 - Shell wrappers and other first words stay blocked

**Skill:** [plan](../../../ravintio-zero/skills/ravintio-plan/SKILL.md)
**Feature:** 0000886-guard-advice-and-hook-false-positives
**Source:** US-004
**Priority:** must-have

## User Story

As a step session, I keep `sh -c` and `eval` blocked, so that the quote skip widens nothing. (0000683)

## Functional Requirements
- A segment that starts with `sh -c`, `eval`, or any first word other than `gh pr` and `gh issue` keeps the quotes in view.
- A `gh` call with another subcommand, such as `gh api`, keeps the quotes in view.

## Acceptance Criteria
- [ ] AC-1: `sh -c` blocks
  - Given `sh -c` with a quoted add command that holds a variable
  - When the guard reads it
  - Then it exits 2
- [ ] AC-2: `eval` blocks
  - Given `eval` with a quoted add command that holds a variable
  - When the guard reads it
  - Then it exits 2
- [ ] AC-3: Another `gh` subcommand blocks
  - Given a `gh api` call with `git add` in a quoted argument and a variable
  - When the guard reads it
  - Then it exits 2

## Bypass forms
- `sh -c` and `eval` wrappers.
- A `gh` subcommand outside `pr` and `issue`.

## Dependencies
- REQ-005.
