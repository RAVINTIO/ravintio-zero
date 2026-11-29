# Changelog (0000636-ship-literal-add-paths, 2026-11-29)

**Feature:** Ship archive writes literal git add paths
**Version:** set by the merge queue at merge
**PR:** pending

## What changed

- Rule `shp-archive-git-add` of the ship skill has one more sub-bullet. It says to write each `git add` path as a literal and never as a shell variable.
- One suite checks the rule in both test trees.

## Why

The `block-forced-add` hook cannot read the flags behind a shell variable, so it blocks a `git add` call that uses one. A ship run lost a Bash call this way. Backlog entry 0000589 filed the gap.

## Deviations

- The agent ran units U-001 and U-002 inline and dispatched no subagent, because each unit is one small change.

## Validation results

- The new suite and the 12 impact suites pass.
- The prose check passes on the whole repo.

## Skipped phases

None.
