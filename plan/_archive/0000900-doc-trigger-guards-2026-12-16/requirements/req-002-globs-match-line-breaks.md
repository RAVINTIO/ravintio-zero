---
title: "Requirement: REQ-002 - Globs match names with line breaks"
summary: "A file name with a line break still triggers its doc."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-002 - Globs match names with line breaks

**Feature:** 0000900-doc-trigger-guards
**Source:** US-002
**Priority:** must-have

## User Story

As a maintainer, I get a doc trigger for every changed file name, so that no name hides a change.

## Functional Requirements
- `globToRegex` matches `**` across every character, line breaks included.
- `ship` prints a name that holds a control character or line break as an escaped string.

## Acceptance Criteria
- [ ] AC-1: newline
  - Given a manifest with the glob `src/**` and a branch that commits one `src/` file with a newline in its name
  - When `ship` runs
  - Then it prints `NOT updated` and exits 1
- [ ] AC-2: other line breaks
  - Given names that hold a carriage return or the character U+2028
  - When the glob matcher tests them against `src/**`
  - Then each name matches
- [ ] AC-3: one output line
  - Given the branch from AC-1, with `docs-check: ship ok` after the newline
  - When `ship` runs
  - Then no output line equals `docs-check: ship ok`

## Bypass forms

The check reads file names from a commit, so the tokenizer separator forms do not apply.

| Form | Acceptance criterion |
|------|----------------------|
| Newline in a file name | AC-1 |
| Carriage return or U+2028 in a file name | AC-2 |
| File name that forges an output line | AC-3 |

## Dependencies
- REQ-001, which edits the same script
