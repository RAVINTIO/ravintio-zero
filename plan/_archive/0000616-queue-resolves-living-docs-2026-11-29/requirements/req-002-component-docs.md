---
title: "Requirement: REQ-002 - Component docs"
summary: "The queue resolves conflicts in a component doc under src/{id}/docs."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-002 - Component docs

**Skill:** [plan](../../skills/ravintio-plan/SKILL.md)
**Feature:** 0000616-queue-resolves-living-docs
**Source:** US-001
**Priority:** must-have

## User Story

As the coordinator, I want the queue to resolve conflicts in component docs, so that a parallel step that edits the same component merges unaided.

## Functional Requirements

- `isShared` returns true for a path that matches `src/{id}/docs/{name}.md`.
- `isShared` returns false for a deeper path such as `src/{id}/docs/adr/{name}.md`, and for a non-`.md` file.
- The same hunk rule as REQ-001 applies.

## Acceptance Criteria

- [ ] AC-1: Component doc merges
  - Given two branches that add rows to `src/cli/docs/commands.md`
  - When the queue resolves the merge
  - Then the file holds both sets of rows and the PR's `Last updated:` line.
- [ ] AC-2: Path match is exact
  - Given the paths `src/cli/docs/a.md`, `src/cli/docs/x/a.md`, and `src/cli/docs/a.txt`
  - When `isShared` reads each
  - Then it returns true, false, and false.
- [ ] AC-3: Other hunk stops
  - Given two branches that edit the same prose line in a component doc
  - When the queue resolves the merge
  - Then the resolver throws.

## Dependencies

- REQ-001
