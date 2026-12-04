---
title: "Requirement: REQ-001 - process reference doc"
summary: "docs/how-zero-works.md lists a feature run and an initiative as numbered steps."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-001 - process reference doc

**Feature:** 0000646-how-zero-works
**Source:** US-001
**Priority:** must-have

## User Story

As a reader, I read two numbered lists, so that I know how a feature run and an initiative work.

## Functional Requirements

- `docs/how-zero-works.md` holds a title and two headings, `A feature run` and `An initiative`.
- Each heading holds one numbered list and no other text.
- Each step is one sentence that starts with its actor and names what the step produces.
- The doc states only current behaviour.

## Acceptance Criteria

- [ ] AC-1: shape
  - Given the doc
  - When the test reads it
  - Then it holds the two headings in order, and every line below the title is a heading, a numbered item, or blank
  - And every item is one sentence that starts with "The "
- [ ] AC-2: phases and stages
  - Given the two lists
  - When the test reads them
  - Then the first list names P0 to P4 and the second names I-A to I-E
- [ ] AC-3: as-is facts
  - Given the doc
  - When the test scans it
  - Then it holds no date, version, feature id, backlog id, ADR id, or `Last updated:` line
  - And it holds none of "previously", "now", "new", "no longer", "changed", "since", or "will"

## Dependencies

- REQ-002
