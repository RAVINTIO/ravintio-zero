---
title: "Build Report - Ship, template, and test writer text"
summary: "Phase times, agents, and improvement notes for step 21."
status: "active"
version: "0.1.0"
---
# Build Report - 0000897-ship-template-and-test-writer-text

**Run speed:** standard

## Suite runs

| Run | Duration |
|-----|----------|
| Baseline | 37 minutes |
| P3 | 34 minutes |

## Phases

| Phase | Wall clock | Agents | Tier |
|-------|-----------|--------|------|
| P0 | 1 | 0 | primary |
| P1 | 2 | 0 | primary |
| P2 | 39 | 0 | primary |
| P3 | 35 | 1 | primary |
| P4 | 0 | 0 | primary |

## Parallelism

The run dispatched one subagent, for the docs edit pass. The four P2 units ran in order, because each was small.

## Self-corrections

None.

## Improvements

- P2: run the docs edit pass before the full suite.
- P4: the CI run took 506 seconds against a 420 second target.

## Records

- Postmortems: none
- Inherited failures: none
- Retrospective: `plan/retrospectives/0000897-ship-template-and-test-writer-text-2026-12-15.md`

## Workflow governance

| Metric | Value | Threshold | Result |
|--------|-------|-----------|--------|
| Rework loops per requirement (highest) | 0 | 2 | ok |
| `Blocked:` stops | 0 | 1 | ok |
| Mid-pipeline design changes | 0 | 1 | ok |
| Human corrections at gates | 0 | 2 | ok |
| Longest CI run (seconds) | 506 (run 49659736819) | 420 | breach |

Breaches: 1. The gate reports and does not block. Counts come from marker lines only.

## Dispatch by class and tier

| Class | Tier | Units | Rework |
|-------|------|-------|--------|
| content | inline | 3 | 0 |
| docs | inline | 1 | 0 |
