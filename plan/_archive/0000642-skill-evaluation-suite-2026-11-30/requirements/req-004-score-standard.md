---
title: "Requirement: REQ-004 - Score standard"
summary: "A standard documents the score, the local-only rule, and how to compare runs."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-004 - Score standard

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000642-skill-evaluation-suite
**Source:** US-003
**Priority:** must-have

## User Story

As a maintainer, I read how the runner builds the score, so that I trust a before-and-after comparison.

## Functional Requirements
- `ravintio-zero/standards/skill-evaluation-standards.md` states the command, the local-only rule, the cost warning, and the score formula.
- The standard tells the maintainer to run the suite on a clean branch before and after the change and to compare the tables.
- The architecture overview and the decisions index describe the suite.

## Acceptance Criteria
- [ ] AC-1: Standard states the rules
  - Given the standard file
  - When the test searches it for `--yes`, `CI`, and `100 minus 20`
  - Then each term is present
- [ ] AC-2: Docs name the suite
  - Given `docs/architecture-overview.md`
  - When the test searches it for `eval-run.mjs`
  - Then it finds a match

## Dependencies
- REQ-001
- REQ-002
