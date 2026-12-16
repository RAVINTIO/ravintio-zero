# Changelog (0000899-archived-chart-paths-and-activation, 16 Dec 2026)

**Feature:** Archived chart paths and activation
**Version:** set by the merge queue at merge
**PR:** pending

## What changed

- A new CI step fails a pull request that adds a link to the active chart under `src/{component}/docs/`.
- With no active chart, the retrospective check reads the newest delivered archived chart.
- Activation moves old step logs into a folder named after the older initiative.
- A migration proposal cites a chart by its archive path.
- A new backlog entry, 0000925, asks for CI gates at activation.
- A new backlog entry, 0000926, asks the plan scan to name the process trace.

## Why

Delivery moves the chart, so links and checks that name the active path go stale. Old logs also reported stops from an older initiative. These changes close backlog entries 0000835, 0000870, and 0000795. Commit `3b452aa3` already closed entry 0000707.

## Deviations

- The chart link check reads component `docs/` folders, not all of `src/`, because pack source names the path in code (ADR-0412).

## Validation results

A clean clone ran the full suite: 677 feature suites and 19 regression suites passed. The baseline also passed.

## Skipped phases

None.
