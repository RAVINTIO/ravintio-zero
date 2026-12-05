---
title: "Requirement: REQ-002 - Clean clone"
summary: "Each brief clone starts with no inherited run state and no route to the source repo."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-002 - Clean clone

**Feature:** 0000734-eval-scores-own-run
**Source:** US-002
**Priority:** must-have

## User Story

As a maintainer, I start each brief in a clean clone, so that the brief cannot reach my repo or my open run.

## Functional Requirements

- Before the brief starts, the runner removes the run state paths that `design.md` lists.
- It removes the `origin` remote and clones with no hard links.
- The child environment holds no `RAVINTIO_INITIATIVE_` or `RAVINTIO_STEP_` variable.
- It holds no push token, no SSH agent socket, and no git location variable.
- The runner clears the reflog of the clone.
- It follows no link that a brief plants in the output folder.

## Acceptance Criteria

- [ ] AC-1: no inherited run state
  - Given a source repo with `plan/current/`, `plan/current-initiative/`, and `plan/.run-mode`
  - When the brief command starts
  - Then none of those paths exists, `git status` is clean, and the local branch `main` holds none of them
- [ ] AC-2: no route back
  - Given any source repo
  - When the brief command starts
  - Then the clone lists no remote, and the source repo holds the same refs after the run
- [ ] AC-3: no initiative variables
  - Given `RAVINTIO_INITIATIVE_ROOT` and `RAVINTIO_STEP_TMP` in the runner environment
  - When the brief command starts
  - Then the command sees neither variable
