---
title: "Requirement: req-002 - The docs pass runs the doc checks and doc suites"
summary: "The docs pass runs the doc checks and doc suites."
status: "active"
version: "0.1.0"
---
# Requirement: req-002 - The docs pass runs the doc checks and doc suites

**Skill:** [plan](../../../ravintio-zero/skills/ravintio-plan/SKILL.md)
**Feature:** 0000894-docs-pass-and-validate-order
**Source:** US-002
**Priority:** must-have

## User Story

As a step agent, I run `docs-check.mjs check` and the doc suites first, so that a doc edit never fails the full run.

## Functional Requirements

- The docs edit pass also runs `docs-check.mjs check`.
- It also runs each suite that reads an edited doc, before the full suite.

## Acceptance Criteria

- [ ] AC-1: Pass runs the doc check
  - Given the docs edit pass in either skill
  - When the pass ends
  - Then it has run `node ravintio-zero/scripts/docs-check.mjs check` and the command exited 0
- [ ] AC-2: Pass runs the suites that read a doc
  - Given an edited doc
  - When the pass ends
  - Then it has run each suite that names the doc in `ravintio-zero/tests/`, through `run-tests.sh`

## Dependencies

- REQ-001. Backlog entry 0000785.
