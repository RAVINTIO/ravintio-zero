---
title: "Requirement: REQ-005 - The docs check flags history words"
summary: "docs-check.mjs check flags used to, formerly, anymore, and once as a past-time word."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-005 - The docs check flags history words

**Skill:** [plan](../../../ravintio-zero/skills/ravintio-plan/SKILL.md)
**Feature:** 0000842-docs-current-guards-cover-writes
**Source:** US-003
**Priority:** must-have

## User Story

As a reader, I read docs with no history lines, so that each doc shows the current state. (0000830)

## Functional Requirements
- The change-word rule also matches `used to`, `formerly`, `anymore`, and `once` as a past-time word. The existing words stay.
- `once` counts as a past-time word when it does not start a condition. `once the file exists` passes, and `a suite that once failed` fails.
- A fenced code block and a quoted ADR row stay exempt, as they are today.

## Acceptance Criteria
- [ ] AC-1: Past-time words fail
  - Given a fixture doc with the sentences `Three suites once failed.` and `The hook used to block.`
  - When `docs-check.mjs check` runs
  - Then it exits 1 with a `change-word` finding for each sentence
- [ ] AC-2: A condition passes
  - Given a fixture sentence `Once the file exists, the hook passes.`
  - When `docs-check.mjs check` runs
  - Then it reports no `change-word` finding for the sentence
- [ ] AC-3: A code span passes
  - Given a fixture sentence with `used to` inside a code span
  - When `docs-check.mjs check` runs
  - Then it reports no finding

## Dependencies
- REQ-006 rewrites the overview to pass the rule.
