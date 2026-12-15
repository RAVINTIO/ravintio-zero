---
title: "Requirement: req-001 - The P2 docs pass runs before the full suite"
summary: "The P2 docs pass runs before the full suite"
status: "active"
version: "0.1.0"
---
# Requirement: req-001 - The P2 docs pass runs before the full suite

**Skill:** [plan](../../../ravintio-zero/skills/ravintio-plan/SKILL.md)
**Feature:** 0000894-docs-pass-and-validate-order
**Source:** US-001
**Priority:** must-have

## User Story

As a step agent, I run the docs pass before the P2 suite, so that P3 reuses that run.

## Functional Requirements

- The implement skill runs the docs edit pass over changed user-facing docs after the last requirement is GREEN and before the full suite starts.
- The validate skill runs its docs edit pass before it checks suite reuse.

## Acceptance Criteria

- [ ] AC-1: Implement rule orders the pass
  - Given the implement skill rule `implement-full-suite-once`
  - When a reader looks for the docs edit pass
  - Then the rule names the pass, keeps the words "write docs before", and places the pass before the suite starts
- [ ] AC-2: Validate rule orders the pass
  - Given the validate skill CI process
  - When P3 reaches the Test step
  - Then the docs edit pass runs before the reuse check
- [ ] AC-3: Pass with no changed doc
  - Given a run that changed no user-facing doc
  - When the pass runs
  - Then the build log holds `Skipped: docs edit pass (no user-facing doc changed)`

## Dependencies

- Backlog entries 0000793 and 0000814
