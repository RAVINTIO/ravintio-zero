---
title: "Story Map - 0000889-plan-rules-for-inputs-and-permissions"
summary: "The backbone of activities and steps, with the requirement that covers each step."
---
# Story Map - 0000889-plan-rules-for-inputs-and-permissions

> Each row is one step under an activity. The Requirement cell names a requirement or a gap.

## Backbone

| Activity | Step | Story | Requirement |
|----------|------|-------|-------------|
| Plan a long-running script | Name what resets the added state | US-001 | REQ-001 |
| Plan a parser | Hold a real sample of the input | US-004 | REQ-001 |
| Plan a permission | Read the text it points to and list exclusions | US-002 | REQ-002 |
| Plan a contained process | List what it leaves behind and what the parent hands it | US-003 | REQ-002 |
| Plan the living docs unit | Match unit files to `update_when` globs | US-005 | REQ-003 |
| Plan the Test impact rows | Give each edit row a unit or a checklist line | US-006 | REQ-003 |

## Gaps

- A change to the plan scan section or its cap: gap: out of scope. The six rules live in `plan-rules.md`.
