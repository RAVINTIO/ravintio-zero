---
title: "Retrospective: 2026-11-29 - restart refreshes stale worktree"
summary: "A blameless review of step 9 of initiative 0000613, and the changes it files."
status: "open"
---
# Retrospective: 2026-11-29 - restart refreshes stale worktree

**Mode:** run
**Subject:** 0000622-restart-refreshes-stale-worktree
**Date:** 2026-11-29

## Summary

The step added a worktree fast-forward and an auto-ready to the driver, and an own-log rule to the watcher. CI failed once on a line-range pin and then passed.

## What helped

- The fixture helper and stub `gh` let each rule get a test with no network (`ravintio-zero/tests/helpers/scheduler-fixture.sh`).
- Writing the three tests first gave a clean RED for each requirement (`build-log.md`, `RED:` lines).

## What slowed the work

- The first baseline run died with its launch shell, so the step ran it twice (`build-log.md`, P0 Notes and the P2 baseline start).
- The step reserved backlog and ADR ids from an old counter and renumbered them at the base merge (`plan/backlog/0000677-step-id-counter-goes-stale/entry.md`).
- A header comment pushed text past a 200-line pin and failed one CI shard (`plan/postmortems/2026-11-29-driver-header-line-pin.md`).

## Keep

- Run the touched suites in a clean clone before the push (`build-log.md`, P3 Notes).

## Change

- Add a Test impact cause for a line-range pin (backlog entry 0000676).
- Make the id counter current before a step reserves an id (backlog entry 0000677).

## Actions

| Change | Owner | Lives in | Verified by | Filed as |
|--------|-------|----------|-------------|----------|
| List suites that read a `sed -n` range of an edited script | pack maintainer | `ravintio-zero/skills/ravintio-plan/references/test-impact-causes.md` | A suite on the new cause | `plan/backlog/0000676-test-impact-line-range-pin/entry.md` |
| Refresh the id counter from the initiative branch before a reserve | pack maintainer | `ravintio-zero/scripts/reserve-id.mjs` | A test with a stale counter | `plan/backlog/0000677-step-id-counter-goes-stale/entry.md`, from this retrospective |
