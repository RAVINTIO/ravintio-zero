# Changelog (0000632-design-first-root-paths, 29 Nov 2026)

**Feature:** P0 writes design.md first with root paths
**Version:** set by the merge queue at merge
**PR:** pending

## What changed

- Rule `p0-start-sentinel` of Discovery Start Actions has two more sub-bullets. One says to write `design.md` in a call of its own before any write outside `plan/` and `docs/`. The other says to write each path from the repo root.
- One suite covers the sub-bullets. ADR 0359 records the decision.

## Why

The `gate-write` hook blocks a write outside `plan/` and `docs/` while no design exists. It also resolves a bare name against the call's folder. A step lost two calls to these blocks. Backlog entry 0000588 filed the gap.

## Deviations

- The entry says "before any other `plan/current/` artifact". The hook always permits `plan/`, so the sub-bullet names writes outside `plan/` and `docs/`.
- The agent ran units U-001 and U-002 inline and dispatched no subagent, because each unit is one small change.

## Validation results

- The new suite and the twelve impact suites pass.
- The P0 baseline run result is in the build report.

## Skipped phases

None.
