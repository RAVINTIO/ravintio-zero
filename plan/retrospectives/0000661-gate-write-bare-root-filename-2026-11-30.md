---
title: "Retrospective: 2026-11-30 - gate-write accepts a bare root filename"
summary: "A blameless review of step 37 of initiative 0000613 and the changes it files."
status: "open"
---
# Retrospective: 2026-11-30 - gate-write accepts a bare root filename

**Mode:** run
**Subject:** 0000661-gate-write-bare-root-filename
**Date:** 2026-11-30

## Summary

The step made `gate-write` accept a bare root file and resolve a path after a `cd`. All suites and CI passed. The step took about 80 minutes, and the two full suite runs took most of it.

## What helped

- The Test impact scan named the gate-write suites and the `run-tests.sh` exclusion list. The new `.mjs` helpers needed that entry, and no suite failed on it (`plan/_archive/0000661-gate-write-bare-root-filename-2026-11-30/execution-plan.md`, Test impact table).
- The test for a stripped `ravintio-zero/` entry caught a bug in the first draft within a minute (`test-gate-write-windows.mjs`, build log P2 block).

## What slowed the work

- Another step took ADR 0371 first. The merge conflicted in `docs/decisions-index.md`, and the agent renumbered by hand (commit `0000661: Merge the initiative branch and renumber ADR 0372`).
- Check 9 of `build-log-check.mjs` needs a 29-word log line. `prose-check` blocked it until the line sat in a text fence (`build-log.md`, P0 block).
- The baseline run and the full run overlapped. One suite failed during the overlap and passed on a rerun (`build-log.md`, P2 block).

## Keep

- Keep the Test impact table with named suites. It listed every suite the hook change touched (`execution-plan.md`).

## Change

- Run `id-collisions.mjs` at the I-D Advance base merge (`plan/backlog/0000693-advance-merge-runs-id-collisions/entry.md`).
- Let a long decision fork pass `prose-check` in the build log (`plan/backlog/0000695-decision-log-line-trips-sentence-limit/entry.md`).

## Actions

| Change | Owner | Lives in | Verified by | Filed as |
|--------|-------|----------|-------------|----------|
| I-D Advance runs `id-collisions.mjs` after the base merge | pipeline maintainers | `ravintio-zero/standards/roadmap-standards.md` | A test with two branches that add the same ADR number | `plan/backlog/0000693-advance-merge-runs-id-collisions/entry.md`, filed earlier. This step hit the same gap. |
| A decision log line of 27 or more words passes the commit hook | pipeline maintainers | `ravintio-zero/scripts/build-log-check.mjs` and the P0 start actions | A test that commits a 29-word decision line | `plan/backlog/0000695-decision-log-line-trips-sentence-limit/entry.md`, from `plan/retrospectives/0000661-gate-write-bare-root-filename-2026-11-30.md` |
