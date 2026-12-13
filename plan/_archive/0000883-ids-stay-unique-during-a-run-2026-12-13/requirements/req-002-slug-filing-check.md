---
title: "Requirement: REQ-002 - Filing check refuses an open slug"
summary: "A new script names the open entry that already holds a slug, and the file-backlog skill runs it."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-002 - Filing check refuses an open slug

**Skill:** [plan](../../../ravintio-zero/skills/ravintio-plan/SKILL.md)
**Feature:** 0000883-ids-stay-unique-during-a-run
**Source:** US-002
**Priority:** must-have

## User Story

As a coordinator, I get a refusal that names an open entry with the same slug, so that a step never refiles an entry. (0000867)

## Functional Requirements
- `backlog-slug-check.mjs --target {dir} --slug {slug}` reads the `plan/backlog/` folders of the target, of every other worktree, and of the initiative branch tip.
- A folder named `{id}-{slug}` with the same slug is an open entry. The script prints one line that names the folder and where it found it, and exits 1.
- If no folder matches, the script prints `backlog-slug-check: ok` and exits 0. Bad usage exits 2.
- `ravintio-file-backlog` runs the script in Step 2 before it reserves an id.
- The skill gains at most 3 lines.

## Acceptance Criteria
- [ ] AC-1: The target holds the slug
  - Given a target repo with the open entry `0000010-same-slug`
  - When the check runs with the slug `same-slug`
  - Then it exits 1 and the line names `0000010-same-slug`, and a different slug exits 0
- [ ] AC-2: A sibling worktree holds the slug
  - Given an entry folder that only a step worktree holds
  - When the check runs with that slug
  - Then it exits 1 and the line names the entry and the worktree
- [ ] AC-3: The initiative branch tip holds the slug
  - Given an entry that only the initiative branch on origin holds
  - When the check runs with that slug
  - Then it exits 1 and the line names the entry and the branch

## Dependencies
- Needs REQ-003 for the branch read.
