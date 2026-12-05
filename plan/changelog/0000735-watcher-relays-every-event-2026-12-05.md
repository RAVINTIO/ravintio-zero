---
title: "Iteration Log - 0000735-watcher-relays-every-event"
summary: "Execution log for initiative 0000733 step 2."
status: "active"
version: "0.1.0"
---
# Changelog (0000735-watcher-relays-every-event, 05 Dec 2026)

**Feature:** The watcher relays every phase event
**Version:** set by the merge queue at merge
**PR:** pending

## What changed

- The initiative watcher prints each new event line wherever a step writes it in its build log.
- After ship archives a concurrent step's log, the watcher reads that archived log.
- The new test aid `--poll-ms` lets a suite run the watcher live.

## Why

The watcher counted the lines it had read. A step that inserted a line above `## Summary` added nothing past that count, so its events never printed.

## Deviations

- A P2 review found that one serial record dropped a later step's repeated line. The watcher now keeps a record for each build log heading.
- `gate-write` blocked two writes of scratch files under `.t/`. Neither write happened by another route.
- The full suite did not run locally on the final code. CI runs it.

## Validation results

- The new suite passed 55 of 55.
- A read-only run against the live initiative printed a line that a step wrote above `## Summary`.
- The security review rates the risk low.

## Skipped phases

None

## Iteration log

**Date:** 2026-12-05

## Iteration Steps Completed

| Phase | Status | Gate Result | Notes |
|-------|--------|-------------|-------|
| P0 - Discovery | pass | Design confirmed: yes | light track, draft-accepted (initiative) |
| P1 - Plan | pass | All artifacts produced: yes | 1 ADR |
| P2 - Implement | pass | Implementation complete: yes | 1 deviation |
| P3 - Validate and Accept | pass | CI pending, evidence recorded | 0 cycles |
| P4 - Ship | pass | PR raised after this record | |

## Requirement Changes During Run

| Change | Phase Active | Classification | Action Taken |
|--------|-------------|----------------|-------------|
| none | | | |

## Self-Correct Log

- REQ-001: a review found that one serial record dropped a line that a later step repeats. The watcher now keeps one record for each build log heading.

## Quirks

- The cause of the missed events was the line count, not the list bullet that backlog entry 0000687 names.
- A `gate-write` block on a relative scratch path occurred once in P2. Backlog entry 0000669 tracks it.

## Recommended Improvements

- Backlog entry 0000754: the watcher stops if a build log moves during a read.
