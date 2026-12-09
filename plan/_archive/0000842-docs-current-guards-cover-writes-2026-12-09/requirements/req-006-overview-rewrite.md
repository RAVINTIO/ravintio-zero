---
title: "Requirement: REQ-006 - The architecture overview reads as the current state"
summary: "One pass rewrites docs/architecture-overview.md in short sections with no history lines, and adds this feature's behaviour."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-006 - The architecture overview reads as the current state

**Skill:** [plan](../../../ravintio-zero/skills/ravintio-plan/SKILL.md)
**Feature:** 0000842-docs-current-guards-cover-writes
**Source:** US-003
**Priority:** must-have

## User Story

As a reader, I read the architecture overview as the current state in short sections, so that I find a fact without reading history. (0000830)

## Functional Requirements
- No paragraph or list item in `docs/architecture-overview.md` exceeds the manifest's `paragraph_words` limit.
- The doc holds no history word that REQ-005 flags.
- The doc keeps each fact that it states today, split into shorter blocks or lists. It drops a line only when the line describes history.
- The doc adds five rules from this feature. They are the `gate-write` worktree rule, the docs check rules, the about page fields, the delivery docs check, and the archive commit check.
- The manifest's section list and limits still hold.

## Acceptance Criteria
- [ ] AC-1: The overview passes the docs check
  - Given the rewritten overview and its manifest
  - When `docs-check.mjs check` runs
  - Then it exits 0
- [ ] AC-2: No history line remains
  - Given the rewritten overview
  - When a suite searches it for `once`, `used to`, `no longer`, and `formerly`
  - Then the suite finds no match outside code spans
- [ ] AC-3: The doc names each new rule
  - Given the rewritten overview
  - When a suite searches it for the `gate-write` worktree rule and the delivery docs check
  - Then the suite finds both

## Dependencies
- REQ-004 and REQ-005 add the rules that the doc must meet.
