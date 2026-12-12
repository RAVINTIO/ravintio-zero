---
title: "Requirement: REQ-002 - A helper renumbers clashing entries"
summary: "backlog-uncommitted.mjs renumbers untracked entries from the base counter and rewrites their cross-references."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-002 - A helper renumbers clashing entries

**Feature:** 0000739-status-warns-uncommitted-entries
**Source:** US-002
**Priority:** must-have

## User Story

As a coordinator, I renumber clashing entries with one command at delivery, so that I make no manual edits.

## Functional Requirements

- `backlog-uncommitted.mjs` prints the renumber plan and writes nothing.
- With `--apply`, it fetches the initiative branch, reserves fresh ids with `reserve-id.mjs`, and renames each clashing folder.
- A fresh id is above the base counter and differs from every id that an untracked folder keeps.
- It rewrites each old id in the files of all untracked entries, in one pass.
- It never stages, commits, or edits a tracked entry.
- It checks every target before the first write, and refuses a symlink.

## Acceptance Criteria

- [ ] AC-1: three entries and one cross-reference
  - Given 3 clashing untracked entries, where one names another by id
  - When the coordinator runs the helper with `--apply`
  - Then each folder holds a fresh id above the base counter
  - And the cross-reference names the new id, and a tracked entry stays byte for byte
- [ ] AC-2: preview and empty list
  - Given clashing entries, or none
  - When the coordinator runs the helper without `--apply`
  - Then it prints each planned change, or `no uncommitted entry clashes`, and changes no file
- [ ] AC-3: unsafe or unknown state
  - Given a symlink inside an untracked entry, or no readable counter on the initiative branch
  - When the coordinator runs the helper with `--apply`
  - Then it exits 1 with a `Blocked:` line and changes no file

## Dependencies

- REQ-001: the helper uses the same detection

## Input Validation

- [ ] Input source: folder names and file text under `plan/backlog/`
- [ ] Allowed character pattern: `\d{7}-[a-z0-9-]+` for a folder the helper renames
- [ ] maximum length: the helper rewrites text files of 1 MB or less
- [ ] Failure behaviour: exit 1 before any write
- [ ] Logging policy: the output holds folder and file names only
