---
title: "Build Report - Archived chart paths and activation"
summary: "Phase times, agents, and improvement notes for step 23."
status: "active"
version: "0.1.0"
---
# Build Report - 0000899-archived-chart-paths-and-activation

**Run speed:** standard

## Suite runs

| Run | Duration |
|-----|----------|
| Baseline | 35 minutes |
| P3 | 35 minutes |

## Phases

| Phase | Wall clock | Agents | Tier |
|-------|-----------|--------|------|
| P0 | 3 | 0 | primary |
| P1 | 1 | 0 | primary |
| P2 | 66 | 0 | primary |
| P3 | 37 | 1 | primary |
| P4 | 1 | 0 | primary |

## Parallelism

The run dispatched one subagent, for the docs edit pass. The three P2 units ran in order, because each was small.

## Self-corrections

- Trace hashes: avoidable, with a trace grep in the plan.
- Diff flag `--text`: found by the security review.
- Doc word limits: avoidable, with a word count before the edit.

## Improvements

- P1: grep the trace fixture for each edited rule anchor.

## Records

- Postmortems: `plan/postmortems/2026-12-16-rule-edit-broke-process-trace.md`, `plan/postmortems/2026-12-16-watcher-restore-check-failed-in-ci.md`
- Inherited failures: none
- Retrospective: `plan/retrospectives/0000899-archived-chart-paths-and-activation-2026-12-16.md`

## Workflow governance

## Workflow governance

| Metric | Value | Threshold | Result |
|--------|-------|-----------|--------|
| Rework loops per requirement (highest) | 3 (REQ-001) | 2 | breach |
| `Blocked:` stops | 0 | 1 | ok |
| Mid-pipeline design changes | 0 | 1 | ok |
| Human corrections at gates | 0 | 2 | ok |
| Longest CI run (seconds) | 242 (run 49683503205) | 420 | ok |

Breaches: 1. The gate reports and does not block. Counts come from marker lines only.

## Dispatch by class and tier

| Class | Tier | Units | Rework |
|-------|------|-------|--------|
| content | inline | 1 | 0 |
| unclassified | unclassified | 0 | 4 |
