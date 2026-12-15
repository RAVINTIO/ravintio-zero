---
title: "Requirement: REQ-009 - Redirect and brace expansion forms stay blocked"
summary: "A real add with a redirect or a brace expansion after a gh call keeps its block."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-009 - Redirect and brace expansion forms stay blocked

**Skill:** [plan](../../../ravintio-zero/skills/ravintio-plan/SKILL.md)
**Feature:** 0000886-guard-advice-and-hook-false-positives
**Source:** US-004
**Priority:** must-have

## User Story

As a step session, I keep a redirect and a brace expansion blocked, so that neither hides a flag from the guard. (0000683)

## Functional Requirements
- A real add segment with a redirect keeps its block.
- A real add segment with a brace expansion keeps its block.
- A `gh pr` segment that holds a brace expansion outside quotes keeps the brace check.

## Acceptance Criteria
- [ ] AC-1: A redirect blocks
  - Given a `gh pr create` call followed by an add of a variable path with a redirect
  - When the guard reads it
  - Then it exits 2
- [ ] AC-2: A brace expansion blocks
  - Given a `gh pr create` call followed by an add that holds a brace group with a force flag
  - When the guard reads it
  - Then it exits 2

## Bypass forms
- Redirects.
- Brace expansion.

## Dependencies
- REQ-005.
