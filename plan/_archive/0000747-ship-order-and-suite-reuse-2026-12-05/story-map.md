---
title: "Story Map - 0000747-ship-order-and-suite-reuse"
summary: "The backbone of activities and steps, with the requirement that covers each step."
---
# Story Map - 0000747-ship-order-and-suite-reuse

## Backbone

| Activity | Step | Story | Requirement |
|----------|------|-------|-------------|
| Ship a run | Index the ADRs, then check the docs | US-001 | REQ-001 |
| Validate a run | Pass a live-run stop | US-002 | REQ-002 |
| Test a run | Run the suite in P2 | US-003 | REQ-003 |
| Test a run | Reuse the run in P3 | US-003 | REQ-003 |
| Test a run | Reuse the P0 baseline run | none | gap: out of scope |

## Gaps

- Baseline reuse: the baseline tests the base commit, so it never matches a changed head.
