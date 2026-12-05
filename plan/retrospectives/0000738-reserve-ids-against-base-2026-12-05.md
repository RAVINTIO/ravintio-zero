---
title: "Retrospective: 2026-12-05 - Steps reserve ids against the base counter"
summary: "The id script now reads the base counter. The security review caught one High fault, and local suite runs took most of the time."
status: "closed"
---
# Retrospective: 2026-12-05 - Steps reserve ids against the base counter

**Mode:** run
**Subject:** 0000738-reserve-ids-against-base
**Date:** 2026-12-05

## Summary

The step raised the base counter read as PR 311. Most of the run waited on local full suite runs.

## What helped

- A fresh-context security review found a High fault before merge (`plan/postmortems/2026-12-05-base-read-trusted-repo-config.md`).
- The chart decision on the base counter left no open fork in P0 (build log, `Decision applied` lines).
- The test impact scan listed the suite that caught the split rule (`plan/postmortems/2026-12-05-new-anchor-split-a-rule.md`).

## What slowed the work

- P2 took 69 minutes, mostly on local full suite runs (build log, P2 block). Backlog 0000730 covers reuse of one run.
- A suite run inside the step worktree failed on its own scratch copies (backlog 0000754).
- A suite that the step ran alone failed on the base commit too (backlog 0000755).
- The ship docs check ran before the ADR had its index row (build log, backlog 0000729).
- A wall clock that the step filled by hand failed the build log check (backlog 0000759).

## Keep

- A security review by a fresh context for any new external call (`security-report.md` in the archive).

## Change

- Close a phase block with a script (build log check finding on the P3 wall clock).

## Actions

| Change | Owner | Lives in | Verified by | Filed as |
|--------|-------|----------|-------------|----------|
| A script closes a phase block | ravintio-zero | `ravintio-zero/scripts/build-log-mark.mjs` | a new suite | backlog 0000759 |
