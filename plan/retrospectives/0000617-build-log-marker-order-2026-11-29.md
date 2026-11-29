---
title: "Retrospective: 2026-11-29 - build log marker order check"
summary: "A blameless review of step 4, which added three marker order checks to the build log check."
status: "open"
---
# Retrospective: 2026-11-29 - build log marker order check

> Path: `plan/retrospectives/0000617-build-log-marker-order-2026-11-29.md`. Written by `ravintio-retrospective`.
> Blameless: a cause names a gap in a process, check, standard, or tool. Never name a person or an agent.
> Copy no credential from a log. Name the file and the line instead.

**Mode:** run
**Subject:** 0000617-build-log-marker-order
**Date:** 2026-11-29

## Summary

The step added checks 11 to 13 to `build-log-check.mjs` and four suites. CI failed once on a suite that found the repo root by depth. The next run passed.

## What helped

- The step ran the new checks on its own log before ship. They found nothing to fix (build log, P4).
- The `Decisions` rows in the chart answered the baseline, suite time limit, and docs unit forks with no stop (build log, `Decision applied` lines).

## What slowed the work

- The local baseline run did not finish in 29 minutes, because four steps ran their suites at once (build log, P3 `Baseline:` line).
- The REQ-004 suite failed in CI, because CI runs the `src/` copy of each suite (postmortem `plan/postmortems/2026-11-29-suite-repo-root-depth.md`).
- `build-log-mark.mjs` wrote P2 markers under the P4 block, and the agent moved them by hand (build log, `U-001` to `U-004` lines).

## Keep

- Check the new check against the step's own log before ship (build log, P4).
- Assert that a copied fixture exists, so a suite cannot pass with nothing to check (commit 8387f78b).

## Change

- Write each marker line under the open phase block (backlog 0000664).
- Ban the depth form of the repo root in suites (backlog 0000663).

## Actions

| Change | Owner | Lives in | Verified by | Filed as |
|--------|-------|----------|-------------|----------|
| Write each marker line under the open phase block | backlog | `ravintio-zero/scripts/build-log-mark.mjs` | A test with a closed P1 block and an open P2 block | 0000664 |
| Ban the depth form of the repo root in suites | backlog | `ravintio-zero/tests/` | A repo-wide style test | 0000663, named in postmortem `2026-11-29-suite-repo-root-depth` |
