---
title: "Build Report - 0000901-suite-fixes"
summary: "Build assessment for initiative 0000876 step 25."
---
# Build Report - 0000901-suite-fixes

**Run speed:** standard

## Suite runs

| Run | Result |
|-----|--------|
| Baseline | 36 minutes, all passed |
| P2 full run | 699 passed, 1 failed |
| P3 | not rerun, per the chart row on long runs |
| CI | passed in 472 seconds |

## Phases

| Phase | Agents | Model tier | Note |
|-------|--------|------------|------|
| P0 | 0 | primary | 2 minutes |
| P1 | 0 | primary | 0 minutes as logged |
| P2 | 0 | primary | 3 inline units, sequential |
| P3 | 1 | primary | docs edit pass |
| P4 | 0 | primary | none |

## Self-corrections

- REQ-001: the brand guard stopped a push. A guard run before the commit avoids it.
- REQ-003: the style suite failed. A suite run before the commit avoids it.
- REQ-006: a trace pin failed. A scan row avoids it.

## Improvements

- P1: list the repo-wide checks for each new suite.
- P2: start the full run after the baseline ends.

## Postmortems

- `plan/postmortems/2026-12-16-new-suite-broke-style-checks.md`
- `plan/postmortems/2026-12-16-doc-step-pin-missed.md`

## Inherited failures

Inherited failures: none

## Workflow governance

| Metric | Value | Threshold | Result |
|--------|-------|-----------|--------|
| Rework loops per requirement (highest) | 1 (REQ-001) | 2 | ok |
| `Blocked:` stops | 0 | 1 | ok |
| Mid-pipeline design changes | 0 | 1 | ok |
| Human corrections at gates | 0 | 2 | ok |
| Longest CI run (seconds) | 472 (run 49711605572) | 420 | breach |

Breaches: 1. The gate reports and does not block. Counts come from marker lines only.

## Dispatch by class and tier

| Class | Tier | Units | Rework |
|-------|------|-------|--------|
| content | inline | 2 | 0 |
| docs | inline | 1 | 0 |
| unclassified | unclassified | 0 | 3 |

Retrospective: plan/retrospectives/0000901-suite-fixes-2026-12-16.md
