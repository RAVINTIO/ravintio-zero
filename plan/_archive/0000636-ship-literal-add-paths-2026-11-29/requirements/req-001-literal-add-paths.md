---
title: "Requirement: REQ-001 - Literal git add paths"
summary: "Rule shp-archive-git-add tells the agent to write each git add path as a literal and never as a shell variable."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-001 - Literal git add paths

**Skill:** [plan](../../../ravintio-zero/skills/ravintio-plan/SKILL.md)
**Feature:** 0000636-ship-literal-add-paths
**Source:** US-001
**Priority:** must-have

## User Story

As a step session, I want ship Step 4 to say that each `git add` path is a literal. The forced-add guard then never blocks the archive commit.

## Functional Requirements
- Rule `shp-archive-git-add` gets one more sub-bullet. It says to write each `git add` path as a literal, such as `git add plan/_archive/0000636-ship-literal-add-paths-2026-11-29/`, and never as a shell variable.
- The sub-bullet says why: the `block-forced-add` hook cannot read the flags behind a variable, so it blocks the call.
- Both skill trees hold the same text. No existing line of the rule changes.
- One test in each test tree checks the sub-bullet.

## Acceptance Criteria
- [ ] AC-1: Rule names literal paths
  - Given the ship skill in either tree
  - When a reader looks up rule `shp-archive-git-add`
  - Then it says to write each `git add` path as a literal and never as a shell variable, and it names `block-forced-add`
- [ ] AC-2: Existing text kept
  - Given rule `shp-archive-git-add`
  - When a reader looks for the base text
  - Then it still holds "the archive", "the deletions", "the link updates", "Untracked artifacts", and "git status --porcelain"
- [ ] AC-3: Trees match and the test runs in both
  - Given `src/ravintio-zero/` and `ravintio-zero/`
  - When the new test and the sync check run
  - Then both pass and the two ship skill files are identical

## Dependencies
- None
