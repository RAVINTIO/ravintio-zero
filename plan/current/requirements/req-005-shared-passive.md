---
title: "Requirement: REQ-005 - One passive function"
summary: "docs-rules.mjs and prose-rules.mjs share one function for passive voice."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-005 - One passive function

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000896-prose-check-friction
**Source:** US-004 (0000727)
**Priority:** should-have

## User Story

As the human, I get the same passive voice findings from the docs check and the prose check.

## Functional Requirements

- `prose-rules.mjs` exports one passive function. It builds its pattern from a profile, `standard` for the prose check and `extended` for the docs check. Each profile keeps what its check matched before.
- `docs-rules.mjs` imports it and drops its own copy.
- No passive form that either check finds today passes after the change, and no new form fails.

## Bypass forms

- Markdown marks between the verb and the participle.
- Extra spaces between the words.
- Letter case of the verb.

## Acceptance Criteria

- [ ] AC-1: Same passive findings
  - Given a fixture set of passive forms that both checks read
  - When both checks run
  - Then both report the same sentences, and the forms that only one check reads stay with that check
- [ ] AC-2: Forms still caught
  - Given a passive sentence with bold marks, extra spaces, or capital letters
  - When both checks run
  - Then neither check passes it
- [ ] AC-3: No count rises
  - Given `plan/state/prose-baseline.json`
  - When `prose-check.mjs check` and `diff --base origin/initiative/0000876-full-open-backlog` run
  - Then both exit 0

## Dependencies

- REQ-004
