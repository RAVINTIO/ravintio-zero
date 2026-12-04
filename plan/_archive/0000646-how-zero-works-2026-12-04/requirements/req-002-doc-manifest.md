---
title: "Requirement: REQ-002 - doc manifest"
summary: "The manifest limits the doc and triggers an update when the flow sources change."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-002 - doc manifest

**Feature:** 0000646-how-zero-works
**Source:** US-002
**Priority:** must-have

## User Story

As a maintainer, I get a failed check when the doc drifts, so that readers can trust it.

## Functional Requirements

- `docs/manifest/how-zero-works.md.yml` declares type `reference`, the two sections, and hard limits on words and list items.
- Its `update_when` covers these sources under `src/ravintio-zero/`:
  - the orchestrator skill
  - the plan, implement, validate-and-accept, and ship skills
  - the initiative skill
  - `standards/roadmap-standards.md`
- `docs/manifest/README.md` lists the doc.

## Acceptance Criteria

- [ ] AC-1: the check passes
  - Given the doc and the manifest
  - When `docs-check.mjs check` runs on the repo
  - Then it exits 0 with no warning
- [ ] AC-2: limits
  - Given the manifest
  - When the test reads it
  - Then it declares type `reference`, exactly the two headings, and positive `words` and `list_items` limits
- [ ] AC-3: triggers
  - Given the manifest `update_when` globs
  - When the test matches each named source file against them
  - Then every source matches a glob

## Dependencies

- `docs-check.mjs` and `docs-rules.mjs`
