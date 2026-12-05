---
title: "Requirement: REQ-002 - lint before commit"
summary: "P2 runs the lint and format commands before each unit commit."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-002 - lint before commit

**Feature:** 0000743-implement-preflight-and-linters
**Source:** US-002
**Priority:** must-have

## User Story

As the human on the loop, I see P2 lint each unit, so that no commit needs a lint fix.

## Functional Requirements

- The implement skill holds the rule under the anchor `implement-lint-before-commit`.
- The rule takes the commands from the stack declaration in `design.md`.
- P2 fixes each finding, then logs a `Lint:` line, then commits.
- If the declaration names no command, the `Lint:` line says `none declared`.
- The rule names the pack repo commands: the prose check, the pack facts check, and the installed copy check.
- The design template asks for the commands under `## Engineering Layer`.

## Acceptance Criteria

- [ ] AC-1: the skill holds the lint rule
  - Given the implement skill
  - When a suite reads the `implement-lint-before-commit` anchor
  - Then the rule names the stack declaration, each unit commit, and the `Lint:` line
  - And it names `none declared` and the three pack scripts
- [ ] AC-2: the design template asks for the commands
  - Given the design template
  - When a suite reads its `## Engineering Layer` section
  - Then a `Lint and format` line is present
- [ ] AC-3: the size cap holds
  - Given the edited skill
  - When the size suites run
  - Then all skill files hold 1720 lines or fewer

## Dependencies

- None.
