---
title: "Requirement: REQ-004 - The docs check enforces a paragraph word limit"
summary: "A manifest sets limits.paragraph_words and docs-check.mjs check fails a longer paragraph."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-004 - The docs check enforces a paragraph word limit

**Skill:** [plan](../../../ravintio-zero/skills/ravintio-plan/SKILL.md)
**Feature:** 0000842-docs-current-guards-cover-writes
**Source:** US-003
**Priority:** must-have

## User Story

As a reader, I get short paragraphs in each doc, so that the doc reads as the current state in short sections. (0000830)

## Functional Requirements
- The schema and the parser accept an optional `limits.paragraph_words` integer.
- `checkDocument` counts the words of each `para` block and each list item. It reports `paragraph-too-long` for a block over the limit.
- A manifest with no `paragraph_words` has no limit, so a doc with no key changes nothing.
- `docs/manifest/architecture-overview.md.yml` sets the limit.

## Acceptance Criteria
- [ ] AC-1: A long paragraph fails
  - Given a fixture doc with a paragraph of 130 words and a manifest limit of 120
  - When `docs-check.mjs check` runs
  - Then it exits 1 with `paragraph-too-long` and the paragraph's line
- [ ] AC-2: A paragraph at the limit passes
  - Given a fixture paragraph of exactly 120 words
  - When `docs-check.mjs check` runs
  - Then it exits 0
- [ ] AC-3: A manifest with no limit passes a long paragraph
  - Given a fixture manifest with no `paragraph_words`
  - When `docs-check.mjs check` runs on a 130-word paragraph
  - Then it reports no `paragraph-too-long`

## Dependencies
- REQ-006 rewrites the overview to meet the limit.
