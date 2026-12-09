---
title: "Requirement: REQ-001 - The merge queue writes the feature id and date to the about page"
summary: "The version write sets the version, the last feature id, and the merge date in docs/about.md."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-001 - The merge queue writes the feature id and date to the about page

**Skill:** [plan](../../../ravintio-zero/skills/ravintio-plan/SKILL.md)
**Feature:** 0000842-docs-current-guards-cover-writes
**Source:** US-001
**Priority:** must-have

## User Story

As a reader, I see the last feature id and the merge date in `docs/about.md`, so that the page shows the current state. (0000829)

## Functional Requirements
- `setVersions` in `version-files.mjs` takes an optional feature id and an optional date.
- When both are present, it writes `feature` and `updated` in the front matter and the `Last feature` and `Updated` table rows.
- The date has the form `2026-12-05`. The table value sits in code font, so the docs check reads it as a literal.
- `merge-queue.mjs` passes the step's feature id and the merge date, in UTC, to the write.
- A file with no `feature` or `updated` line changes in its version only.

## Acceptance Criteria
- [ ] AC-1: The front matter and the table hold all three values
  - Given a fixture `docs/about.md` with an old version, feature id, and date
  - When the version write runs with a feature id and the date `2026-12-05`
  - Then the front matter and the table hold the new version, the feature id, and `2026-12-05`
- [ ] AC-2: A file with no feature field changes in its version only
  - Given a fixture `product.yml` with a `version:` line and no `updated` line
  - When the version write runs with a feature id and a date
  - Then only the `version:` line changes
- [ ] AC-3: The written page passes the docs check
  - Given the fixture page after the write
  - When `docs-check.mjs check` runs on it
  - Then it exits 0

## Dependencies
- None.
