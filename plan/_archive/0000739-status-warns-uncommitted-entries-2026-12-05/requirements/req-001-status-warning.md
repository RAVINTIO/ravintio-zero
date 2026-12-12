---
title: "Requirement: REQ-001 - Status warns about uncommitted entries"
summary: "The status script prints one warning for each untracked backlog folder and names an id clash."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-001 - Status warns about uncommitted entries

**Feature:** 0000739-status-warns-uncommitted-entries
**Source:** US-001
**Priority:** must-have

## User Story

As a coordinator, I see each untracked backlog entry in the status view, so that I can act while the run goes on.

## Functional Requirements

- `initiative-status.mjs` prints one warning line for each folder under `plan/backlog/` that holds files and no tracked file.
- If the folder's id is at or below `.next-id` on the initiative branch, the line names the branch and the counter.
- If the initiative branch holds another folder with that id, the line names it.
- The script writes no file and uses no network.
- If git fails, the script prints one warning and still prints the rest of the view.

## Acceptance Criteria

- [ ] AC-1: one untracked entry
  - Given a repo with one untracked entry folder whose id is above the base counter
  - When the coordinator runs the status script
  - Then it prints one warning line that names the folder
  - And a repo with no untracked folder prints no warning line
- [ ] AC-2: a used id
  - Given an untracked folder whose id the initiative branch already holds
  - When the coordinator runs the status script
  - Then the line says the id is at or below the branch counter
  - And it names the folder on the branch
- [ ] AC-3: git can't answer
  - Given a folder that is not a git repo, or a repo whose initiative branch has no local ref
  - When the coordinator runs the status script
  - Then it exits 0 and prints the rest of the view
  - And it claims no clash

## Dependencies

- None

## Input Validation

- [ ] Input source: folder names, the `**Branch:**` field of `initiative.md`, and the counter on the initiative branch
- [ ] Allowed character pattern: `initiative/\d{7}-[a-z0-9-]+` for the branch, digits for the counter. The script replaces control characters in folder names with spaces.
- [ ] maximum length: 200 characters for a folder name, 15 digits for the counter
- [ ] Failure behaviour: report no clash for a bad branch or counter
- [ ] Logging policy: the script never prints entry file content
