---
title: "Requirement: REQ-002 - Implement rule text lives in reference files"
summary: "The Documentation and dispatch sections of the implement skill move to two reference files."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-002 - Implement rule text lives in reference files

**Skill:** [plan](../../../ravintio-zero/skills/ravintio-plan/SKILL.md)
**Feature:** 0000877-skill-line-cap-leaves-headroom
**Source:** US-001
**Priority:** must-have

## User Story

As a pack maintainer, I move rule text into `references/` files, so that the skills fit well under the cap. (0000787)

## Functional Requirements
- `ravintio-implement/references/implement-docs.md` holds the Documentation section.
- `ravintio-implement/references/implement-dispatch.md` holds the Parallel dispatch section with its Fast batch and Shared tree parts.
- The text of each moved block stays word for word, and each rule anchor stays.
- `ravintio-implement/SKILL.md` holds a pointer line under each moved heading that names its file, and holds at most 140 lines.

## Acceptance Criteria
- [ ] AC-1: Each moved anchor resolves once
  - Given the anchors `docs-impl-manifest`, `oa-impl-iteration-log`, `piv-implement-parallel-batches`, `piv-implement-fast-track`, and `orc-impl-no-tree-git`
  - When `rule_text` scans the pack
  - Then each anchor resolves in a file under `references/` and no anchor reports a duplicate
- [ ] AC-2: The skill points to both files
  - Given `ravintio-implement/SKILL.md`
  - When a test reads the pointer lines
  - Then it names both reference files and holds at most 140 lines
- [ ] AC-3: Every implement anchor survives
  - Given the anchor list of the implement skill at the base commit
  - When a test scans `skills/ravintio-implement/`
  - Then each anchor resolves exactly once

## Dependencies
- None.
