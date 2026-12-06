---
title: "Requirement: REQ-005 - base merge rules"
summary: "The standards and the ship skill name the id command and the backlog index conflict fix."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-005 - base merge rules

**Feature:** 0000748-advance-waits-for-pipeline
**Source:** US-003
**Priority:** must-have

## User Story

As a step agent, I follow one rule after a base merge, so that ids and the backlog index stay correct.

## Functional Requirements

- Rules `rm-advance-mergeable` and `advance-index-rebuild` name `node ravintio-zero/scripts/id-collisions.mjs`.
- Rule `shp-initiative-pr-number` or a neighbour in the ship skill names the same command.
- A new rule `advance-index-conflict` covers a conflict in `plan/backlog/index.md`.

## Acceptance Criteria

- [ ] AC-1: the rules name the id command
  - Given the roadmap standards and the ship skill
  - When a step reads the base merge rules
  - Then both say to run `id-collisions.mjs` after the merge and before the push
- [ ] AC-2: the index conflict has a fix
  - Given a merge conflict in `plan/backlog/index.md`
  - When a step reads `advance-index-conflict`
  - Then the rule says to take either side, run `backlog-index.mjs`, and never edit the file by hand
- [ ] AC-3: the fix works
  - Given a repo with a conflicted backlog index
  - When the step takes one side and runs `backlog-index.mjs`
  - Then `backlog-index.mjs --check` exits 0

## Dependencies

- REQ-004
