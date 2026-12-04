---
title: "Requirement: REQ-003 - Write hook"
summary: "Write hook."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-003 - Write hook

**Skill:** [plan](../../../../ravintio-zero/skills/ravintio-plan/SKILL.md)
**Feature:** 0000644-governed-living-docs
**Source:** US-003
**Priority:** must-have

## User Story

As a maintainer, I rely on the write hook to refuse a doc that has no manifest.

## Functional Requirements
- `gate-write.mjs` refuses a write to a file under `docs/` that has no manifest, and names the manifest path.
- Writes under `docs/manifest/` pass.
- The rule is off while `docs/manifest/manifest.schema.json` is absent.

## Acceptance Criteria
- [ ] AC-1: Write refused
  - Given an enabled repo
  - When a Write or Bash redirect targets a doc with no manifest
  - Then the hook exits 2 and names the missing manifest
- [ ] AC-2: Write allowed
  - Given a doc with a manifest, or an ADR with `docs/manifest/adr.yml`
  - When a Write targets it
  - Then the hook exits 0
- [ ] AC-3: Not enabled
  - Given a repo with no schema file
  - When a Write targets `docs/x.md`
  - Then the hook exits 0

## Dependencies
- `ravintio-zero` component.
