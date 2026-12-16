---
title: "Requirement: REQ-001 - Ship reads committed manifests"
summary: "Ship takes its doc triggers from the manifests at HEAD."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-001 - Ship reads committed manifests

**Feature:** 0000900-doc-trigger-guards
**Source:** US-001
**Priority:** must-have

## User Story

As a maintainer, I run `ship` and get the doc triggers of the committed manifests, so that local edits hide nothing.

## Functional Requirements
- `docs-check.mjs ship` lists and reads each trigger manifest at `HEAD`.
- A committed manifest that is not a regular file is invalid.

## Acceptance Criteria
- [ ] AC-1: uncommitted glob removal
  - Given a committed change that triggers a doc that stays unchanged
  - When an uncommitted edit sets `update_when: []` and `ship` runs
  - Then it prints `NOT updated` and exits 1
- [ ] AC-2: uncommitted delete
  - Given the same branch
  - When `rm` removes the manifest without a commit and `ship` runs
  - Then it prints `NOT updated` and exits 1
- [ ] AC-3: uncommitted link
  - Given the same branch
  - When a link to a file with no globs replaces the manifest, without a commit
  - Then `ship` prints `NOT updated` and exits 1

## Bypass forms

The check reads no command, so the tokenizer separator forms do not apply.

| Form | Acceptance criterion |
|------|----------------------|
| Working tree edit of a manifest | AC-1 |
| Deleted manifest file | AC-2 |
| Manifest that becomes a link | AC-3 |

## Dependencies
- none
