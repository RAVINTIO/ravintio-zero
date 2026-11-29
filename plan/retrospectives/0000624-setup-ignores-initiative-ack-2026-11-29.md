---
title: "Retrospective: 2026-11-29 - Setup ignores the initiative ack"
summary: "A blameless review of step 11 of initiative 0000613, and the change it files."
status: "open"
---
# Retrospective: 2026-11-29 - Setup ignores the initiative ack

**Mode:** run
**Subject:** 0000624-setup-ignores-initiative-ack
**Date:** 2026-11-29

## Summary

Setup now appends the required ignore lines to an existing consumer `.gitignore`, and the pack file ignores `plan/.initiative-ack`. The code and docs took 5 minutes, and the P0 baseline wait set the rest of the run.

## What helped

- The test ran real `setup.sh` in a scratch repo, so it checked behaviour and not text (`test-0000624-req-001-ignore-initiative-ack.sh`).
- `pwsh` exists on the host, so the agent ran the PowerShell path and did not leave it as `unverified (docs only)` (`verification-report.md` in the archive).
- The chart's pack-edit row named the two-tree mirror, so no unit stopped to ask (`discovery.md`, step findings).

## What slowed the work

- The P0 baseline suite ran about 28 minutes and P3 waited for it (build log, P0 baseline start and P3 End).
- A `cd` in a write command and a variable in a `git add` each cost one call. Both are guard blocks with a stated reason (build report, self-corrections).

## Keep

- Verify a setup change by running setup in a scratch repo with a prior commit. The run without a prior commit printed no `.gitignore` line, so the commit is part of the recipe (verification report).

## Change

- The P0 baseline could read the last CI run of the initiative branch and skip the local clean-clone suite (build log, P0 baseline start).

## Actions

| Change | Owner | Lives in | Verified by | Filed as |
|--------|-------|----------|-------------|----------|
| Read the P0 baseline from CI | the pack maintainer | `orchestrator-p0-start-actions.md`, rule `p0-start-baseline` | A test that `baseline-failures.mjs` accepts a CI log | `plan/backlog/0000668-baseline-suite-in-step-sessions/entry.md`, from this retrospective |
