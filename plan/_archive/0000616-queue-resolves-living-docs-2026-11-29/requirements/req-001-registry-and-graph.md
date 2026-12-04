---
title: "Requirement: REQ-001 - Registry and graph docs"
summary: "The queue resolves conflicts in the component registry and the dependency graph."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-001 - Registry and graph docs

**Skill:** [plan](../../skills/ravintio-plan/SKILL.md)
**Feature:** 0000616-queue-resolves-living-docs
**Source:** US-001
**Priority:** must-have

## User Story

As the coordinator, I want the queue to resolve conflicts in every living doc, so that a parallel step merges unaided.

## Functional Requirements

- `isShared` returns true for `docs/component-registry.md` and `docs/dependency-graph.md`.
- `resolveSharedConflicts` keeps the PR's `Last updated:` line and the rows that either side added.
- A hunk of any other kind throws, and the queue aborts the merge.

## Acceptance Criteria

- [ ] AC-1: Added rows merge
  - Given two branches that add different rows to one table in `docs/component-registry.md`
  - When the queue resolves the merge
  - Then the file holds both sets of rows and the PR's `Last updated:` line.
- [ ] AC-2: Graph doc merges
  - Given two branches that add different rows to `docs/dependency-graph.md`
  - When the queue resolves the merge
  - Then the file holds both sets of rows.
- [ ] AC-3: Other hunk stops
  - Given two branches that edit the same prose line in `docs/component-registry.md`
  - When the queue resolves the merge
  - Then the resolver throws and the file keeps its conflict markers.

## Dependencies

- `shared-files.mjs`
