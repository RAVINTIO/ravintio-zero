---
title: "Requirement: REQ-006 - renamed step title"
summary: "A queue item that renames a step carries the new chart title, and the pre-PR check compares it."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-006 - renamed step title

**Feature:** 0000748-advance-waits-for-pipeline
**Source:** US-004
**Priority:** must-have

## User Story

As a coordinator, I mark a renaming queue item with the new title, so that the PR title check passes.

## Functional Requirements

- An `item.md` may hold one `**Chart title:** {title}` line.
- `initiative-queue.mjs check` reads the step row title from `plan/current-initiative/initiative.md` on the base ref.
- The I-C Run queue rule, a rule in I-D Advance, and the initiative skill state the line. The coordinator writes the title into the chart row before it clears the item.

## Acceptance Criteria

- [ ] AC-1: a stale chart title blocks
  - Given an item whose chart title differs from the step row on the base ref
  - When `check` runs
  - Then it prints `I-D Advance: Blocked: queue item {name} renames step {n}, and the chart row holds another title.` and exits 1
- [ ] AC-2: a matching title passes
  - Given an item whose chart title equals the step row, or an item with no such line
  - When `check` runs
  - Then no `Blocked:` line prints, and the destination check decides the exit code
- [ ] AC-3: the text states the flow
  - Given the roadmap standards and the initiative skill
  - When a reader looks up a renaming queue item
  - Then both name the `**Chart title:**` line and the order of the chart write and the clear

## Dependencies

- None

## Input Validation

- [ ] Input source: filesystem, `item.md` and the chart
- [ ] Allowed character pattern: any text, compared as data after a trim
- [ ] Maximum length: the existing 64 KB item limit
- [ ] Failure behaviour: per REQ-007
- [ ] Logging policy: the script never prints either title
