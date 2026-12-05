---
title: "Retrospective: 2026-12-05 - The runner runs named suites"
summary: "Step 11 shipped named suite runs and a suite time limit, with long waits for three full runs."
status: "closed"
---
# Retrospective: 2026-12-05 - The runner runs named suites

**Mode:** run
**Subject:** 0000744-runner-named-suites
**Date:** 2026-12-05

## Summary

The step shipped named suite runs and a time limit for each suite, with no rework loop. Most of the time went on full suite runs.

## What helped

- The step ran its impact suites through the new named run, and 21 feature suites passed in one command (build-log U1 `Tests run:` lines).
- The P2 full run passed on its first try (build-log P2 block).
- CI passed on the first PR head in 404 seconds (build-log `CI duration:` line).

## What slowed the work

- The full runs took about 50 minutes each while other steps ran suites on the same machine (build-log P2 and P3 blocks).
- P3 could not reuse the P2 run. The strict ack prompt had changed a tracked file during that run (build-log P3 `Suite reuse:` line).
- P0 logged the run mode but wrote neither run file (build-log `Correction` line).
- A prose breach refused a commit, and a suite run had started on the old commit (build-log P3 `Note:` line).
- `gate-write` blocked a scratch write inside the worktree before the design existed (build-log `Hook block` line).
- Step 13 merged during the closing CI wait, and the PR conflicted after the archive (postmortem `plan/postmortems/2026-12-05-forced-doc-edit-conflicts-after-archive.md`).

## Keep

- Run the impact suites by name through the runner before the full run (build-log U1 and U2 lines).

## Change

- Keep the strict ack prompt from breaking suite reuse during a clean clone run (build-log P3 block).
- Check at P0 that each logged run mode has its run file (build-log `Correction` line).

## Actions

| Change | Owner | Lives in | Verified by | Filed as |
|--------|-------|----------|-------------|----------|
| Stop the ack prompt from blocking suite reuse | pack maintainer | `ravintio-zero/scripts/clean-clone-test.mjs` | a suite reuse case | `plan/backlog/0000789-strict-ack-prompt-blocks-suite-reuse/entry.md` |
| Check the run files at P0 | pack maintainer | `ravintio-zero/scripts/build-log-check.mjs` | a build log check case | `plan/backlog/0000790-p0-run-files-check/entry.md` |
| Count forced doc edits when Chart sets lanes | pack maintainer | `ravintio-zero/standards/roadmap-standards.md` | a standard text suite | `plan/backlog/0000792-chart-lanes-count-forced-docs/entry.md` |
