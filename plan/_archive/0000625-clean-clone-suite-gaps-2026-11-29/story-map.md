---
title: "Story Map - 0000625-clean-clone-suite-gaps"
summary: "The backbone of activities and steps, with the requirement that covers each step."
---
# Story Map - 0000625-clean-clone-suite-gaps

> Each row is one step under an activity. The Requirement cell names a requirement or a gap.

## Backbone

| Activity | Step | Story | Requirement |
|----------|------|-------|-------------|
| Run the suites in a clean clone | The hooks path suite meets a clone with no `core.hooksPath` | US-001 | REQ-001 |
| Run the suites in a clean clone | The merge-guard pin suite meets a stale branch ref | US-001 | REQ-002 |
| Run the suites in a clean clone | The report format suite builds the repo root | US-001 | REQ-003 |
| Read the baseline check | The check reports no `new:` line for the three suites | US-001 | REQ-001, REQ-002, REQ-003 |

## Gaps

- None. Every step maps to a requirement.
