---
title: "Story Map - 0000632-design-first-root-paths"
summary: "The backbone of activities and steps, with the requirement that covers each step."
---
# Story Map - 0000632-design-first-root-paths

> Each row is one step under an activity. The Requirement cell names a requirement or a gap.

## Backbone

| Activity | Step | Story | Requirement |
|----------|------|-------|-------------|
| Start P0 | Write `design.md` in a call of its own before any write outside `plan/` and `docs/` | US-001 | REQ-001 |
| Start P0 | Write each path from the repo root | US-001 | REQ-001 |
| Change the `gate-write` hook | Let the hook resolve a bare name after `cd` | none | gap: out of scope |

## Gaps

- Change the `gate-write` hook: the brief asks for a text rule, so the step is out of scope.
