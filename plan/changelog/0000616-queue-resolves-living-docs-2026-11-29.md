# Changelog (0000616-queue-resolves-living-docs, 29 Nov 2026)

**Feature:** Queue resolves living doc conflicts
**Version:** set by the merge queue at merge
**PR:** pending

## What changed

- `shared-files.mjs` also resolves `docs/component-registry.md`, `docs/dependency-graph.md`, and a component doc at `src/{id}/docs/{name}.md`. Each keeps the PR's `Last updated:` line and the rows that either side added.
- One suite covers the new paths in both test trees.
- The roadmap standards and the architecture overview list the new paths.

## Why

Parallel steps edit the same living docs. The queue stopped on each one that its resolver did not cover. Backlog entry 0000598 filed the gap.

## Deviations

- The entry also asks for ADR renumbering. The queue already does that (0000485), so this step changes nothing there.
- The agent ran units U1 and U2 inline and dispatched no subagent, because each unit is one small change.

## Validation results

- The new suite and the impact suites pass in both test trees.
- The agent left the full suite to CI, as the chart decision row allows.

## Skipped phases

None.
