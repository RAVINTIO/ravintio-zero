---
title: "Story Map - 0000886-guard-advice-and-hook-false-positives"
summary: "The backbone of activities and steps, with the requirement that covers each step."
---
# Story Map - 0000886-guard-advice-and-hook-false-positives

> Each row is one step under an activity. The Requirement cell names a requirement or a gap.

## Backbone

| Activity | Step | Story | Requirement |
|----------|------|-------|-------------|
| Read guard advice | Read that a script never runs a blocked action | US-001 | REQ-001 |
| Build a scratch repo | Run the helper in the suite scratch folder | US-002 | REQ-002 |
| Build a scratch repo | Read the helper in the dispatch template | US-002 | REQ-003 |
| Start the baseline | Write the output in `$TMPDIR` | US-003 | REQ-004 |
| Raise a PR | Quote `git add` in a `gh` title | US-004 | REQ-005 |
| Raise a PR | Keep a quoted substitution blocked | US-004 | REQ-006 |
| Raise a PR | Keep a real add blocked after a `gh` call | US-004 | REQ-007 |
| Raise a PR | Keep separator forms blocked | US-004 | REQ-008 |
| Raise a PR | Keep redirect and brace forms blocked | US-004 | REQ-009 |
| Raise a PR | Keep an ANSI-C quote blocked | US-004 | REQ-010 |
| Start the baseline | Let `gate-write` allow `RAVINTIO_STEP_TMP` before a design | none | gap: out of scope |

## Gaps

- Let `gate-write` allow `RAVINTIO_STEP_TMP` before a design: out of scope. It widens a fail-closed hook, and the chart row forbids it.
