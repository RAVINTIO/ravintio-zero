---
title: "Requirement: REQ-004 - Ship checks"
summary: "Ship checks."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-004 - Ship checks

**Skill:** [plan](../../../../ravintio-zero/skills/ravintio-plan/SKILL.md)
**Feature:** 0000644-governed-living-docs
**Source:** US-004
**Priority:** must-have

## User Story

As a maintainer, I rely on ship to fail a run that leaves a triggered doc unchanged or rewrites an ADR.

## Functional Requirements
- `docs-check.mjs ship --base {ref}` lists each doc whose `update_when` globs match a changed path.
- It fails if the run did not change one of those docs.
- It fails if the run rewrites, deletes, or renames an ADR that exists at the merge base. A `## Revision` section may follow the original text, and frontmatter may change.

## Acceptance Criteria
- [ ] AC-1: Triggered doc unchanged
  - Given a manifest whose `update_when` names hooks and a branch that changes a hook
  - When ship runs the check
  - Then it exits 1 and names the doc
- [ ] AC-2: ADR rewrite
  - Given a branch that edits, deletes, or renames an ADR of the base
  - When ship runs the check
  - Then it exits 1 and names the ADR
- [ ] AC-3: No trigger
  - Given a branch whose changed paths match no glob
  - When ship runs the check
  - Then it exits 0 and prints `docs-check: no doc is triggered`

## Dependencies
- `ravintio-zero` component.
