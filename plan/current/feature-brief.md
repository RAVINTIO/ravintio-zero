---
title: "Feature brief - Archived chart paths and activation"
summary: "Initiative 0000876 step 23, built from backlog entries 0000835, 0000870, 0000795, and 0000707."
---
# Archived chart paths and activation

## Problem

Delivery moves the active chart to `plan/_archive/`. Two pack features then point at the wrong place. Old step logs also survive into the next initiative.

## User stories

- US-001: As a coordinator, I get a failed PR check when a component doc cites the active chart, so that no link goes stale (0000835).
- US-002: As a coordinator, I run the retrospective check after archive with no flag, so that it lists the steps (0000870).
- US-003: As a coordinator, I activate an initiative and see no stop from an older one (0000795).

## Acceptance criteria

1. A rule tells a migration proposal to cite the chart by its archive path.
2. A check fails a PR that adds `plan/current-initiative` to a file under `src/{component}/docs/`.
3. With no flag and no active chart, the retrospective check reads the newest delivered archived chart.
4. Delivery step 2 in the roadmap standards names the `--initiative` flag.
5. Activation moves old step logs into a folder, and the status script then reports no stop.

## Already done

- 0000707: commit `3b452aa3` makes activation wait for a first check. `test-0000659-req-001-002-wait-and-block.sh` covers it.
