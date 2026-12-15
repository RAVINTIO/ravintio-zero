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

- `prose-rules.mjs` exports one passive function. It takes the union of the verb forms and participle lists of both checks.
- `docs-rules.mjs` imports it and drops its own copy.
- No passive form that either check finds today passes after the change.

## Bypass forms

- Markdown marks between the verb and the participle.
- Extra spaces between the words.
- Letter case of the verb.

## Acceptance Criteria

- [ ] AC-1: Same passive findings
  - Given a fixture set that holds each passive form of both checks
  - When both checks run
  - Then both report the same sentences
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
