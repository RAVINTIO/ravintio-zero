---
title: "Requirement: REQ-004 - The renumber helper rereads and reports"
summary: "The helper stops on an edit it would lose, lists rewrites in the preview, and names the ids of a failed run."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-004 - The renumber helper rereads and reports

**Skill:** [plan](../../../ravintio-zero/skills/ravintio-plan/SKILL.md)
**Feature:** 0000883-ids-stay-unique-during-a-run
**Source:** US-004
**Priority:** must-have

## User Story

As a coordinator, I run the renumber helper, so that it loses no edit and names the ids of a failed run. (0000777, S-002 to S-004)

## Functional Requirements
- Before it writes a file, `backlog-uncommitted.mjs --apply` reads the file again. If the text changed since the plan, it stops and names the file.
- The preview lists each file that `--apply` would rewrite, with its match count.
- A failed run prints the old and new id of each renamed folder, beside the existing lists.

## Acceptance Criteria
- [ ] AC-1: A changed file stops the rewrite
  - Given an entry file that another session edits after the plan
  - When `--apply` reaches the write
  - Then it stops, names the file, and leaves the new text in place
- [ ] AC-2: The preview lists rewrites
  - Given one clashing entry whose files hold the old id
  - When the script runs with no `--apply`
  - Then it prints each file and its match count and writes nothing
- [ ] AC-3: A failed run names the ids
  - Given a rewrite that fails after the folder rename
  - When `--apply` fails
  - Then the failure line holds `old id to new id` for each renamed folder

## Dependencies
- REQ-003 first, because both change `backlog-uncommitted.mjs`.
