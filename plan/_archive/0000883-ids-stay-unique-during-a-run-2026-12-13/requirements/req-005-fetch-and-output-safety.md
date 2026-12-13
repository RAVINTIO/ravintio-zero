---
title: "Requirement: REQ-005 - Fetch and output safety in the id scripts"
summary: "The id scripts need an origin URL, ignore a local upload-pack setting, and strip Unicode format characters."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-005 - Fetch and output safety in the id scripts

**Skill:** [plan](../../../ravintio-zero/skills/ravintio-plan/SKILL.md)
**Feature:** 0000883-ids-stay-unique-during-a-run
**Source:** US-004
**Priority:** must-have

## User Story

As a coordinator, I run the id scripts in a copied folder, so that a local config or a crafted folder name does no harm. (0000777, S-001, S-005, S-006)

## Functional Requirements
- Before it reads `origin`, each of `reserve-id.mjs` and `backlog-uncommitted.mjs` requires a `remote.origin.url` value. With none, it warns and uses the local counter.
- Each `ls-remote` and `fetch` call passes `--upload-pack=git-upload-pack`, so a `remote.origin.uploadpack` value runs nothing.
- The output filter of `backlog-uncommitted.mjs` also replaces Unicode format characters and line and paragraph separators.

## Acceptance Criteria
- [ ] AC-1: No origin URL means no read
  - Given a repo with an initiative chart, no `remote.origin.url`, and a folder named `origin` that holds a higher counter
  - When each script runs
  - Then each uses the local counter and warns
- [ ] AC-2: A hostile upload-pack setting runs nothing
  - Given a config with `remote.origin.uploadpack` set to a command that writes a marker file
  - When each script reads `origin`
  - Then the marker file does not exist
- [ ] AC-3: Format characters become spaces
  - Given a folder name with U+202E and U+2028
  - When the preview prints it
  - Then the output holds neither character

## Dependencies
- REQ-003 and REQ-004 first.
