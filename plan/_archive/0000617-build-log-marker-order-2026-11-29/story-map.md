---
title: "Story Map - 0000617-build-log-marker-order"
summary: "The backbone of activities and steps, with the requirement that covers each step."
---
# Story Map - 0000617-build-log-marker-order

> Each row is one step under an activity. The Requirement cell names a requirement or a gap.

## Backbone

| Activity | Step | Story | Requirement |
|----------|------|-------|-------------|
| Run the ship gate | Read the `RED:` and `GREEN:` lines of each unit | US-001 | REQ-001 |
| Run the ship gate | Compare each `RED:` time with its `In progress:` time | US-002 | REQ-002 |
| Run the ship gate | Compare each `Complete: P{n}` time with the phase artefacts | US-003 | REQ-003 |
| Run the ship gate | Pass a log with ordered markers | US-004 | REQ-004 |
| Read the findings | Print the unit or phase and the line number | US-001 | REQ-001 |
| Read the findings | Print the unit or phase and the line number | US-002 | REQ-002 |
| Read the findings | Print the unit or phase and the line number | US-003 | REQ-003 |
| Mirror the pack | Keep `src/ravintio-zero/` and `ravintio-zero/` equal | none | gap: out of scope |

## Gaps

- Mirror the pack: the chart decision row for pack edits covers it. The execution plan lists the mirror in each unit.
- Fix the existing logs: an archived log that fails a new check stays as it is. Nobody rewrites history.
