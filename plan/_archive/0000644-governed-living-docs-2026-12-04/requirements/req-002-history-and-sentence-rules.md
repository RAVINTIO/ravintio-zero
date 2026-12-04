---
title: "Requirement: REQ-002 - History and sentence rules"
summary: "History and sentence rules."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-002 - History and sentence rules

**Skill:** [plan](../../../../ravintio-zero/skills/ravintio-plan/SKILL.md)
**Feature:** 0000644-governed-living-docs
**Source:** US-002
**Priority:** must-have

## User Story

As a maintainer, I rely on the check to fail history markers, change words, and long or passive sentences.

## Functional Requirements
- History markers are a date, a version, a feature or backlog id, and a `Last updated:` line.
- Change words are `previously`, `no longer`, `new`, `changed`, `since`, and `will`.
- A list item in a numbered list is a procedure sentence with a 20 word limit. Other sentences have a 25 word limit.
- A form of `be` followed by a participle is passive voice.
- A `decision record` manifest turns every content rule off.

## Acceptance Criteria
- [ ] AC-1: History marker
  - Given a doc with `Last updated:`, a date, or a feature id in plain text
  - When the check runs
  - Then it exits 1 with rule `history-marker`
- [ ] AC-2: Long procedure sentence
  - Given a numbered list item of 21 words
  - When the check runs
  - Then it exits 1 with rule `sentence-too-long`
- [ ] AC-3: Literal values pass
  - Given the same markers inside code spans, fenced code, or frontmatter
  - When the check runs
  - Then it exits 0

## Dependencies
- `ravintio-zero` component.
