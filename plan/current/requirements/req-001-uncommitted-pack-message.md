---
title: "Requirement: REQ-001 - uncommitted pack message"
summary: "Setup names the fix in one line for a fresh, uncommitted pack copy."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-001 - uncommitted pack message

**Source:** US-001
**Priority:** must-have

## User Story

As a new user, I run setup on a fresh pack copy, so that I learn the one command that fixes the stop.

## Functional Requirements
- If git tracks no file under `ravintio-zero/` and status lists changes, setup prints one fix line and no file list, then exits 1.
- The fix line names `git add` and `git commit`. It names `ravintio-overrides` only if that folder exists.
- If git tracks a pack file, setup keeps the current list.
- `setup.sh` and `setup.ps1` behave the same.

## Acceptance Criteria
- [ ] AC-1: fresh pack copy
  - Given a new repo with an untracked pack
  - When setup runs
  - Then it exits 1, prints the fix line, names no pack file, and copies nothing
- [ ] AC-2: edited pack
  - Given a committed pack with one edited file
  - When setup runs
  - Then it exits 1 and names that file

## Dependencies
- None
