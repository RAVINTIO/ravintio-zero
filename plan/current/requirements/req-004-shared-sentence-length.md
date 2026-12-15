---
title: "Requirement: REQ-004 - One sentence-length function"
summary: "docs-rules.mjs and prose-rules.mjs share one function for sentence splitting and length."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-004 - One sentence-length function

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000896-prose-check-friction
**Source:** US-004 (0000727)
**Priority:** should-have

## User Story

As the human, I get the same sentence findings from the docs check and the prose check.

## Functional Requirements

- `prose-rules.mjs` exports one function that splits text into sentences and one that counts the words of a sentence against a limit.
- `docs-rules.mjs` imports both and drops its own copies.
- The docs check keeps its limit of 20 words for an ordered list item. The prose check keeps 25.

## Bypass forms

- Letter case of the first word after a full stop.
- Markdown marks inside a sentence, such as `**` and backticks.
- A list item that starts with a number.

## Acceptance Criteria

- [ ] AC-1: Same sentence findings
  - Given a fixture set of sentences of 24, 25, 26, and 21 words
  - When both checks run
  - Then both report the same sentences over the limit
- [ ] AC-2: Forms still caught
  - Given a long sentence with a lowercase start after the stop, bold marks, or a numbered item
  - When both checks run
  - Then neither check passes it
- [ ] AC-3: Docs limit kept
  - Given an ordered list item of 21 words
  - When the docs check runs
  - Then it still reports `sentence-too-long`

## Dependencies

- None.
