# Changelog (0000630-marker-insert-position, 29 Nov 2026)

**Feature:** Marker script inserts inside the phase block
**Version:** set by the merge queue at merge
**PR:** pending

## What changed

- `build-log-mark.mjs` inserts each marker above the `---` divider that precedes `## Summary`. A log with no divider keeps the old position.
- One suite covers the divider, the blank-line gap, the no-divider case, and the no-heading case. ADR-0363 records the decision.

## Why

The script wrote its lines below the divider and outside the newest phase block. A later insert that anchors on `---` plus `## Summary` found no match and wrote nothing without an error. Backlog entry 0000593 filed the gap.

## Deviations

- The agent ran units U-001 and U-002 inline and dispatched no subagent, because each unit is one small change.

## Validation results

- The new suite and the six impact suites pass. CI runs the full suite.
- The P0 baseline run result is in the build report.

## Skipped phases

None.
