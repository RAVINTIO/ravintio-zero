---
title: "Story Map - 0000636-ship-literal-add-paths"
summary: "The backbone of activities and steps, with the requirement that covers each step."
---
# Story Map - 0000636-ship-literal-add-paths

> Each row is one step under an activity. The Requirement cell names a requirement or a gap.

## Backbone

| Activity | Step | Story | Requirement |
|----------|------|-------|-------------|
| Archive the run | Read ship Step 4 before the `git add` call | US-001 | REQ-001 |
| Archive the run | Write each `git add` path as a literal | US-001 | REQ-001 |
| Archive the run | Pass the forced-add guard on the archive commit | US-001 | REQ-001 |
| Change the guard | Teach `block-forced-add` to read variables | none | gap: out of scope |

## Gaps

- Change the guard: the brief asks for a text rule, so the step is out of scope.
