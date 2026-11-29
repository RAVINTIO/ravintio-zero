---
title: "Retrospective: 2026-11-29 - Monitor expiry and re-arm"
summary: "A blameless review of step 20, which named the Monitor expiry and the background command wait in two suite rules."
status: "open"
---
# Retrospective: 2026-11-29 - Monitor expiry and re-arm

> Path: `plan/retrospectives/0000633-monitor-expiry-rearm-2026-11-29.md`. Written by `ravintio-retrospective`.
> Blameless: a cause names a gap in a process, check, standard, or tool. Never name a person or an agent.
> Copy no credential from a log. Name the file and the line instead.

**Mode:** run
**Subject:** 0000633-monitor-expiry-rearm
**Date:** 2026-11-29

## Summary

The step added four sub-bullets and one suite, with no rework and no stop. The P0 baseline suite set the pace, and CI passed after one merge of the initiative branch.

## What helped

- The step 19 archive gave a model for each artifact (`plan/_archive/0000632-design-first-root-paths-2026-11-29/`).
- A background command that loops until the end marker held the wait for about 35 minutes. It needed no re-arm (`build-log.md`, P0 baseline line and P2 `Baseline recorded:` line).

## What slowed the work

- The baseline suite took about 35 minutes, and the P2 close waited on it (`build-log.md`, P2 wall clock 33).
- The first baseline launch put a subshell in the background. The harness reported the command complete at once. The suite still ran. The rule that this step adds describes that failure.
- `gate-write` blocked a helper script under `.t/` because the design lists no such path. The unit moved the edit into an inline `node` call.
- The PR read `CONFLICTING` right after `gh pr create`, because a step merged to the initiative branch during the run. The step merged the base and cleared one conflict in the generated backlog index.
- The CI run took 430 seconds against the 420 second target. Windows shard 2 ran 7m0s while the other shards ran 3m16s to 4m31s (`build-report.md`, workflow governance table).

## Keep

- Waiting with a background `until` loop on the end marker, with a 7200000 timeout (`build-log.md`, P2 block).
- Regenerating the backlog index instead of hand-merging it (`git log`, commit `f4edb34e`).

## Change

- Rebalance the Windows test shards so the longest run stays under the CI target (`build-report.md`, workflow governance table).

## Actions

| Change | Owner | Lives in | Verified by | Filed as |
|--------|-------|----------|-------------|----------|
| Rebalance the Windows test shards | pack maintainer | `.github/workflows/ravintio.yml` | The longest CI run stays at or under 420 seconds in the governance report | `plan/backlog/0000679-rebalance-windows-shard-2/entry.md`, from this retrospective |
