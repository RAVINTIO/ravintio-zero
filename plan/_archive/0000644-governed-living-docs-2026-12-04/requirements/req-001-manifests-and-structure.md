---
title: "Requirement: REQ-001 - Manifests and structure check"
summary: "Manifests and structure check."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-001 - Manifests and structure check

**Skill:** [plan](../../../../ravintio-zero/skills/ravintio-plan/SKILL.md)
**Feature:** 0000644-governed-living-docs
**Source:** US-001
**Priority:** must-have

## User Story

As a maintainer, I give each doc one manifest, so that a check fails a doc outside its scope.

## Functional Requirements
- `hooks/enforcement/docs-rules.mjs` parses the manifest YAML subset and finds the manifest for a doc path.
- `scripts/docs-check.mjs check` fails a doc with no manifest, an invalid manifest, or a manifest with no doc.
- The check fails a heading that the manifest does not list, a wrong order, and a passed size limit.
- The check fails a doc that `docs/manifest/README.md` does not list.

## Acceptance Criteria
- [ ] AC-1: Missing manifest
  - Given an enabled repo with a doc and no manifest
  - When the check runs
  - Then it exits 1 and names the missing manifest path
- [ ] AC-2: Unlisted heading
  - Given a doc with a heading outside its manifest
  - When the check runs
  - Then it exits 1 and names the heading
- [ ] AC-3: Nothing to check
  - Given an enabled repo whose `docs/` holds only `docs/manifest/`
  - When the check runs
  - Then it exits 0 and prints `docs-check: ok (0 files)`

## Dependencies
- `ravintio-zero` component.
