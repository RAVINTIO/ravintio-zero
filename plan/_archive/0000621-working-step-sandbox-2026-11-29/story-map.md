---
title: "Story Map - 0000621-working-step-sandbox"
summary: "The backbone of activities and steps, with the requirement that covers each step."
---
# Story Map - 0000621-working-step-sandbox

> Each row is one step under an activity. The Requirement cell names a requirement or a gap.

## Backbone

| Activity | Step | Story | Requirement |
|----------|------|-------|-------------|
| Start a step | The maintainer sets `RAVINTIO_STEP_SANDBOX=1` | US-001 | REQ-001 |
| Start a step | The maintainer leaves the setting unset | US-002 | REQ-002 |
| Prove the settings | The maintainer runs the probe script | US-003 | REQ-003 |
| Run a sandboxed step | A write outside the allowed paths fails | US-004 | REQ-004 |
| Run the suites | A suite runs inside a live step session | US-005 | REQ-005 |
| Record the result | The maintainer reads the ADR-0352 revision | none | gap: out of scope (a documentation unit, not a requirement) |

## Gaps

- The ADR-0352 revision step has no user story. It is a documentation unit in the execution plan, so it needs no requirement.
