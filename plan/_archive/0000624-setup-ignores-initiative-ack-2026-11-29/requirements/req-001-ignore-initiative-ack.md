---
title: "Requirement: REQ-001 - Ignore the initiative ack"
summary: "Setup git-ignores plan/.initiative-ack in every consumer repo, with or without its own .gitignore."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-001 - Ignore the initiative ack

**Skill:** [plan](../../../ravintio-zero/skills/ravintio-plan/SKILL.md)
**Feature:** 0000624-setup-ignores-initiative-ack
**Source:** US-001
**Priority:** must-have

## User Story

As a consumer maintainer, I want setup to git-ignore `plan/.initiative-ack`, so that no step commits my ack.

## Functional Requirements
- `ravintio-zero/.gitignore` holds the line `plan/.initiative-ack`.
- `setup.sh` and `setup.ps1` keep a required list of two lines: `plan/.initiative-ack` and `plan/.prefix-misses.log`.
- If the consumer has a root `.gitignore`, setup appends each required line that the file lacks. A line counts as present when a whole line matches it exactly.
- If the root `.gitignore` has no final newline, setup adds one before it appends.
- Setup prints one line that names the lines it added. If none were missing, it prints that the file already holds them.
- If the consumer has no root `.gitignore`, setup copies the pack file as it does now.

## Acceptance Criteria
- [ ] AC-1: Pack file holds the line
  - Given the pack `.gitignore` in either tree
  - When a reader looks for `plan/.initiative-ack`
  - Then it appears once as a whole line
- [ ] AC-2: Own `.gitignore` gains the lines
  - Given a repo whose root `.gitignore` holds `node_modules/` and no final newline
  - When `setup.sh claude-code` runs
  - Then `git check-ignore plan/.initiative-ack` exits 0, and `node_modules/` is still a whole line
- [ ] AC-3: A second run adds nothing
  - Given the repo from AC-2 after one setup run
  - When `setup.sh claude-code` runs again
  - Then `plan/.initiative-ack` appears once in the root `.gitignore`

## Dependencies
- None
