---
title: "Build report - 0000891-build-log-mark-script-and-template"
summary: "Metrics for the run: five phases, no agents, one rework cycle from CI."
---
# Build report - 0000891-build-log-mark-script-and-template

**Run speed:** standard

## Phases

| Phase | Agents | Tier | Wall clock (minutes) | Parallel batches |
|-------|--------|------|----------------------|------------------|
| P0 Discovery | 0 | primary | 2 | 0 |
| P1 Plan | 0 | primary | 2 | 0 |
| P2 Implement | 0 | primary | 6 | 0 |
| P3 Validate and Accept | 0 | primary | 494, spans a gap between sessions | 0 |
| P4 Ship | 0 | primary | 0, before the CI fixes | 0 |

## Parallelism

The run used none. All six units ran inline in P2. Each unit was small and shared one file.

## Self-corrections

One. CI failed three suites after the ship edits. Step 14 of `docs/how-zero-works.md` held two sentences, the trace hashes were stale, and the new suite piped into `grep -q`. The `src/` mirror also needed a sync. A local run of the full suite would have caught the first three, so the cycle was avoidable. See the postmortem.

## Suggestions

- P2: list the suites that read each changed doc, fixture, or test file before the run ends.
- P4: run `sync-installed.mjs --check` after any edit under `ravintio-zero/`, because `src/` is the source.

Postmortems: `plan/postmortems/2026-12-13-mark-script-step-failed-three-suites-in-ci.md`
Inherited failures: none

## Workflow governance

| Metric | Value | Threshold | Result |
|--------|-------|-----------|--------|
| Rework loops per requirement (highest) | 1 (REQ-005) | 2 | ok |
| `Blocked:` stops | 0 | 1 | ok |
| Mid-pipeline design changes | 0 | 1 | ok |
| Human corrections at gates | 0 | 2 | ok |
| Longest CI run (seconds) | 475 (run 49110326831) | 420 | breach |

Breaches: 1. The gate reports and does not block. Counts come from marker lines only.

## Dispatch by class and tier

| Class | Tier | Units | Rework |
|-------|------|-------|--------|
| code | inline | 3 | 0 |
| content | inline | 2 | 0 |
| docs | inline | 1 | 0 |
| unclassified | unclassified | 0 | 1 |
Retrospective: plan/retrospectives/0000891-build-log-mark-script-and-template-2026-12-13.md
