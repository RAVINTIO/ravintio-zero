---
title: "Requirement: REQ-003 - The dependency graph has triggers and matches the code"
summary: "The graph manifest triggers on component.yml and on new hook files, and one pass brings the graph up to date."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-003 - The dependency graph has triggers and matches the code

**Skill:** [plan](../../../ravintio-zero/skills/ravintio-plan/SKILL.md)
**Feature:** 0000842-docs-current-guards-cover-writes
**Source:** US-002
**Priority:** must-have

## User Story

As a maintainer, I get graph triggers and a graph that matches the code, so that no run leaves it stale. (0000834)

## Functional Requirements
- `docs/manifest/dependency-graph.md.yml` triggers on `src/*/component.yml` and on the hook files under `src/ravintio-zero/hooks/enforcement/`.
- A pass reads the dependency fields of each `component.yml`, the hooks, and the scripts. It edits `docs/dependency-graph.md` where the graph differs.
- The pass logs each difference it found in the build log, or `none found`.

## Acceptance Criteria
- [ ] AC-1: A changed component.yml names the graph
  - Given a fixture branch that changes the dependency fields of `src/demo/component.yml`
  - When `docs-check.mjs ship --base` runs
  - Then it lists `docs/dependency-graph.md` as `NOT updated`
- [ ] AC-2: A new hook file names the graph
  - Given a fixture branch that adds a file under `src/ravintio-zero/hooks/enforcement/`
  - When `docs-check.mjs ship --base` runs
  - Then it lists `docs/dependency-graph.md` as `NOT updated`
- [ ] AC-3: The graph names each hook
  - Given the repo after the pass
  - When a suite compares the hook files with the graph
  - Then each hook file name appears in `docs/dependency-graph.md`

## Dependencies
- REQ-002 adds the parser field that the other manifests use.
