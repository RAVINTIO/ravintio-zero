---
title: "Requirement: REQ-002 - A scratch repo helper builds a repo under the suite scratch folder"
summary: "scratch-repo.sh creates a throwaway repo with committed files under an allowed root and refuses anything else."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-002 - A scratch repo helper builds a repo under the suite scratch folder

**Skill:** [plan](../../../ravintio-zero/skills/ravintio-plan/SKILL.md)
**Feature:** 0000886-guard-advice-and-hook-false-positives
**Source:** US-002
**Priority:** must-have

## User Story

As a dispatched unit, I build a scratch repo through a helper in the suite scratch folder, so that no probe trips `block-forced-add`. (0000779)

## Functional Requirements
- `ravintio-zero/tests/helpers/scratch-repo.sh {dir} {file...}` creates `{dir}`, runs `git init`, writes each named file, adds and commits them.
- `{dir}` is an absolute path that does not exist or is empty. Its real parent sits under `$RAVINTIO_STEP_TMP`, or under `$TMPDIR` when the first is unset.
- Each file name is relative, holds no `..`, and does not start with `-`.
- The helper never passes a force flag and never touches a repo outside `{dir}`.
- The helper uses `isolate_git_env` from `git-isolation.sh`, so it needs no user identity.

## Acceptance Criteria
- [ ] AC-1: The helper builds a repo
  - Given an empty scratch root and two file names
  - When the helper runs with a new folder under the root
  - Then the folder holds a repo with one commit that lists both files
- [ ] AC-2: The helper refuses a bad target
  - Given a folder outside the scratch root, or a non-empty folder
  - When the helper runs
  - Then it exits 2 and writes nothing
- [ ] AC-3: The helper refuses a bad file name
  - Given a file name with `..`, an absolute path, or a leading `-`
  - When the helper runs
  - Then it exits 2 and leaves no repo

## Dependencies
- `git-isolation.sh`.
