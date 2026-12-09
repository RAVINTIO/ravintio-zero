---
title: "Requirement: REQ-013 - Shared doc list stays empty until the human approves a file"
summary: "The step ships the resolver with no file on the list and stops for the human."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-013 - Shared doc list stays empty until the human approves a file

**Skill:** [plan](../../../ravintio-zero/skills/ravintio-plan/SKILL.md)
**Feature:** 0000840-driver-watcher-report-stops
**Source:** US-007
**Priority:** must-have

## User Story

As a coordinator, I approve each file before it joins the list, so that no guard widens without me. (0000823)

## Functional Requirements
- `shared-files.mjs` imports the resolver and a list `SHARED_DOCS` that holds only the three files the human approved on 2026-12-09. `isShared` and `ALLOWLIST` stay as they are.
- A symlink at a conflicted path stops the resolver.
- A hunk that holds a conflict marker line inside the content stops the resolver.
- P3 stopped with a `Question:` line that named each candidate file. The human approved all three.

## Acceptance Criteria
- [ ] AC-1: The list holds only approved files
  - Given the shipped `shared-files.mjs`
  - When a suite reads `SHARED_DOCS`
  - Then it holds `docs/how-zero-works.md`, `src/ravintio-zero/component.yml`, and `ravintio-zero/component.yml`, a conflict in an unlisted doc still throws, and a both-side conflict in a listed doc resolves
- [ ] AC-2: A symlink stops
  - Given a listed path that is a symlink in the PR side
  - When the resolver runs
  - Then it throws and changes no file
- [ ] AC-3: A marker line stops
  - Given a side that holds a line `<<<<<<< x` as content
  - When the resolver reads the hunk
  - Then it throws and changes no file

## Bypass forms

| Form | Acceptance criterion |
|------|----------------------|
| Parentheses, such as a subshell | Not read by the resolver. It reads git index stages and never a command. |
| `case` pattern | Not read by the resolver. It reads git index stages and never a command. |
| Redirect | Not read by the resolver. It reads git index stages and never a command. |
| Brace group | Not read by the resolver. It reads git index stages and never a command. |
| Symlink at the path | AC-2 |
| Conflict marker inside content | AC-3 |
| A file the human has not approved | AC-1 |

## Dependencies
- REQ-010, REQ-011, and REQ-012 build the resolver.
