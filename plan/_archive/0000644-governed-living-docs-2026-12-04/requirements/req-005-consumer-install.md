---
title: "Requirement: REQ-005 - Consumer install"
summary: "Consumer install."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-005 - Consumer install

**Skill:** [plan](../../../../ravintio-zero/skills/ravintio-plan/SKILL.md)
**Feature:** 0000644-governed-living-docs
**Source:** US-005
**Priority:** must-have

## User Story

As a consumer, I run setup and get the manifests, the hook, and the check.

## Functional Requirements
- `docs-check.mjs init` writes the schema, the README, and a `mode: starter` manifest for each existing doc. It never overwrites a file.
- Both setup scripts run `init`.
- The pre-commit hook and the CI workflow run `docs-check.mjs check`.
- A starter manifest reports breaches as warnings.

## Acceptance Criteria
- [ ] AC-1: Starter install
  - Given a repo with two docs and no manifests
  - When `init` runs
  - Then each doc gets a manifest and `check` exits 0
- [ ] AC-2: Second run
  - Given a repo where `init` already ran and the owner edited a manifest
  - When `init` runs again
  - Then no file changes
- [ ] AC-3: Commit and CI
  - Given a repo with a breach in a governed doc
  - When the pre-commit hook runs
  - Then it exits 1 with the breach line

## Dependencies
- `ravintio-zero` component.
