---
title: "Requirement: REQ-001 - Installed pack"
summary: "Installed pack for the eval runner."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-001 - Installed pack

**Feature:** 0000903-eval-clone-isolation
**Source:** US-001
**Priority:** must-have

## User Story

As a maintainer, I score a brief in a clone that holds the pack of `--ref`, so that the score measures that skill.

## Functional Requirements

- The runner runs `setup.sh claude-code` in each clone before the brief.
- The runner commits what setup changes, so the clone starts clean.
- The installed skill under test starts with the text of the clone's source skill.

## Acceptance Criteria

- [ ] AC-1: installed skill
  - Given a ref that holds the pack
  - When a brief starts
  - Then `.claude/skills/{skill}/SKILL.md` holds the text of that ref, and the clone is clean
- [ ] AC-2: no usable setup
  - Given a ref with no setup script, or one that fails
  - When the runner prepares the clone
  - Then the brief scores 0 with the reason, and no command starts
- [ ] AC-3: skill differs
  - Given a setup that installs no skill or another text
  - When the runner prepares the clone
  - Then the brief scores 0, and no command starts

## Dependencies

- `ravintio-zero/scripts/eval-run.mjs`
