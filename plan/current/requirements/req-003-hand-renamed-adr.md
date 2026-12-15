---
title: "Requirement: REQ-003 - Hand-renamed ADR"
summary: "The function skips a collision whose PR file the agent already renamed."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-003 - Hand-renamed ADR

**Skill:** [plan](../../skills/ravintio-plan/SKILL.md)
**Feature:** 0000884-adr-renumber-covers-every-reference
**Source:** US-003 (backlog 0000810)
**Priority:** must-have

## User Story

As a step, I run the command after I renamed an ADR by hand, so that it finishes with no error.

## Functional Requirements
- If the PR file of a collision is not in the index, the renumber skips that collision.
- The result array carries each skip as a `skipped` item with the kind and the old id.
- The command prints `skipped: {kind} {id}` for each item and exits 0.
- The skip applies to an ADR file and to a backlog entry folder.

## Acceptance Criteria
- [ ] AC-1: Hand-renamed ADR
  - Given a merge in progress where the agent ran `git mv` on the PR's ADR
  - When the command runs
  - Then it prints `skipped: adr 0301` and exits 0
- [ ] AC-2: Hand-renamed backlog entry
  - Given a merge in progress where the agent moved the PR's backlog folder
  - When the command runs
  - Then it prints `skipped: backlog` with the old id and exits 0
- [ ] AC-3: File still in the index
  - Given a collision whose PR file is in the index
  - When the command runs
  - Then it renumbers the file and prints no `skipped:` line

## Dependencies
- None.
