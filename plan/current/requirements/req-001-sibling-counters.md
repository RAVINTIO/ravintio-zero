---
title: "Requirement: REQ-001 - Reservation reads sibling counters"
summary: "reserve-id.mjs starts a block above the counters of the other worktrees of the repo."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-001 - Reservation reads sibling counters

**Skill:** [plan](../../../ravintio-zero/skills/ravintio-plan/SKILL.md)
**Feature:** 0000883-ids-stay-unique-during-a-run
**Source:** US-001
**Priority:** must-have

## User Story

As a coordinator, I reserve an id that no other tree of the run holds, so that two sessions never file one id. (0000867)

## Functional Requirements
- `reserve-id.mjs` lists the worktrees of the repo of the counter file with `git worktree list --porcelain`.
- For each other worktree, the script reads the same counter path. It accepts a regular file of at most 64 bytes that holds a number.
- The script skips any other file and prints one warning on stderr. It never reads through a symlink.
- The block starts at the highest of the local counter, the base counter, and the sibling counters.
- A repo with one worktree gives the same output as today.

## Acceptance Criteria
- [ ] AC-1: A sibling counter wins
  - Given a main tree with counter 0000100 and a step worktree with counter 0000150
  - When the main tree reserves one id
  - Then the script prints 0000150, and a later reservation in the step worktree prints 0000151
- [ ] AC-2: A lone worktree keeps today's output
  - Given a repo with one worktree and counter 0000100
  - When the script reserves two ids
  - Then it prints 0000100 and 0000101 and writes nothing on stderr
- [ ] AC-3: The script skips an unsafe sibling counter
  - Given a sibling counter that is a symlink or holds text
  - When the script reserves one id
  - Then it warns on stderr and prints the local counter

## Dependencies
- Needs REQ-003 for the shared git guards.
