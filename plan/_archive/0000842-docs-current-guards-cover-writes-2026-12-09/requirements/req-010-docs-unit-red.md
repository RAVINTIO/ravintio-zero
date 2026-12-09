---
title: "Requirement: REQ-010 - A docs unit logs RED only after a check fails"
summary: "The implement skill names the docs RED rule and the build log check flags a RED line with a no-failure note."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-010 - A docs unit logs RED only after a check fails

**Skill:** [plan](../../../ravintio-zero/skills/ravintio-plan/SKILL.md)
**Feature:** 0000842-docs-current-guards-cover-writes
**Source:** US-007
**Priority:** should-have

## User Story

As a maintainer, I see a docs unit log `RED:` only after a check fails. The log then never states a failure that did not happen. (0000806)

## Functional Requirements
- The implement skill states that a docs unit runs a real check before its `RED:` line. The check must fail first. A `grep` for the new text is one example.
- If no check can fail, the unit logs `Skipped: RED ({reason})` and no `RED:` line.
- `build-log-check.mjs` flags a `RED:` line that a no-failure note follows. The note says the unit has no executable check or that no check failed.
- Each rule carries a rule anchor.

## Acceptance Criteria
- [ ] AC-1: The skill names the rule
  - Given the implement skill
  - When a suite searches it for the docs RED rule and `Skipped: RED`
  - Then it finds both
- [ ] AC-2: A no-failure note fails the check
  - Given a fixture build log with `RED: living-docs (docs, ...)` followed by a note `no executable check`
  - When `build-log-check.mjs` runs
  - Then it exits 1 and names the unit
- [ ] AC-3: A skipped RED passes
  - Given a fixture log with `Skipped: RED living-docs (no check can fail)` and a `GREEN:` line
  - When `build-log-check.mjs` runs
  - Then it reports no finding for the unit

## Dependencies
- None.
