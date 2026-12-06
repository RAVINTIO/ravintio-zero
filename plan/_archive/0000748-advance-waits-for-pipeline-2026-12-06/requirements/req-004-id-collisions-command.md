---
title: "Requirement: REQ-004 - id-collisions command"
summary: "A direct run of id-collisions.mjs renumbers colliding ids after a base merge."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-004 - id-collisions command

**Feature:** 0000748-advance-waits-for-pipeline
**Source:** US-002
**Priority:** must-have

## User Story

As a step agent, I run `id-collisions.mjs` after a base merge, so that no two files share an id.

## Functional Requirements

- Usage: `id-collisions.mjs [--root {dir}] [--ours {ref} --theirs {ref}]`.
- With no refs, it reads `HEAD` and `MERGE_HEAD` during a merge, and otherwise the two parents of a merge commit at `HEAD`.
- It stages its changes and never commits. The export `renumberCollisions` keeps its behaviour.
- A run through a symlinked path still runs the command.

## Acceptance Criteria

- [ ] AC-1: a collision gets a new number
  - Given a merge commit, or a resolved merge in progress, that holds two ADRs under one number
  - When the command runs
  - Then it exits 0, prints `renumbered: adr {old} -> {new}`, and stages the rename
- [ ] AC-2: a clean merge changes nothing
  - Given a merge with no shared id
  - When the command runs
  - Then it exits 0, prints `renumbered: none`, and changes nothing
- [ ] AC-3: nothing to read is an error
  - Given no merge, one ref without the other, a ref that does not resolve, or unmerged files
  - When the command runs
  - Then it exits 2, names the reason, and changes nothing

## Dependencies

- None
