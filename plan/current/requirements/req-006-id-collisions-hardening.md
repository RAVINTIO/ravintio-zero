---
title: "Requirement: REQ-006 - id-collisions.mjs rewrites less and fails clearly"
summary: "The renumber rewrites only Markdown files, stages by literal path, and checks its refs."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-006 - id-collisions.mjs rewrites less and fails clearly

**Skill:** [plan](../../../ravintio-zero/skills/ravintio-plan/SKILL.md)
**Feature:** 0000883-ids-stay-unique-during-a-run
**Source:** US-005
**Priority:** must-have

## User Story

As a pack maintainer, I rely on scripts that refuse unsafe input, so that a symlink does no harm. (0000811)

## Functional Requirements
- The rewrite of PR lines touches only files that end in `.md`. A source file that holds the old id stays as it is.
- The final `git add` runs with `--literal-pathspecs`, so a path such as `docs/[ab].md` stays literal.
- The command requires `--ours` to be `HEAD` or an ancestor of `HEAD`. Otherwise it prints one clear line on stderr and exits 2.

## Acceptance Criteria
- [ ] AC-1: A source file stays
  - Given a PR that adds `src/app.js` with a line that holds the old id
  - When the renumber runs
  - Then `src/app.js` holds the old id and the Markdown files hold the new one
- [ ] AC-2: A glob path stays literal
  - Given a PR file named `docs/[ab].md` that needs a rewrite, beside `docs/a.md`
  - When the renumber stages its changes
  - Then the script stages `docs/[ab].md` and nothing else
- [ ] AC-3: A bad ours ref stops
  - Given `--ours` names a commit that is not an ancestor of `HEAD`
  - When the command runs
  - Then it exits 2 with one clear line and no stack text

## Dependencies
- None.
