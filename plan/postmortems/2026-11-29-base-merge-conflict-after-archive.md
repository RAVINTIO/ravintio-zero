---
title: "Postmortem: 2026-11-29 - base merge conflict after archive"
summary: "The initiative branch moved during CI, so the step PR conflicted on the shared counter and index files and ran no checks."
status: "closed"
---
# Postmortem: 2026-11-29 - base merge conflict after archive

> Path: `plan/postmortems/2026-11-29-base-merge-conflict-after-archive.md`. Written by `ravintio-postmortem`.
> Blameless: a cause names a gap in a process, check, standard, or tool. Never name a person or an agent.
> Copy no credential from a log. Name the file and the line instead.

**Trigger:** P2 self-correction
**Feature:** 0000622-restart-refreshes-stale-worktree
**Date:** 2026-11-29

## Summary

After the closing push, GitHub reported the PR as `CONFLICTING` and ran no checks. Other steps had merged and changed `plan/backlog/.next-id`, `plan/backlog/index.md`, and `docs/architecture-overview.md`. The step merged the initiative branch twice and renumbered one backlog entry.

## Timeline

| Time | Event | Evidence |
|------|-------|----------|
| 2026-11-29T21:11:26Z | CI passed on the first PR head | CI run 46310730833 |
| 2026-11-29T21:20:30Z | The closing push reported `CONFLICTING` and no checks | `gh pr view 285 --json mergeable` |
| 2026-11-29T21:21:30Z | The step merged the initiative branch and renumbered entry 0000673 | commit 29d17489 |

First missed chance to catch it: the id reserve at P0. The step took ids from a counter that parallel steps had passed.

## 5 whys

1. The PR conflicted after the closing push.
2. Three shared files changed on both sides.
3. Parallel steps share one counter, one index, and one living doc, and each edits them on its own branch.
4. The step merged the initiative branch once before the first push, and more steps merged during CI.
5. Nothing refreshes the counter or tells a step to merge the base before the closing push.

**Gap:** A step has no check that merges the latest base before the closing push.

## Actions

| Type | Action | Status | Owner | Lives in | Verified by | Ref |
|------|--------|--------|-------|----------|-------------|-----|
| corrective | Merge the initiative branch, take the higher counter, rebuild the index, and renumber the clash | done | step 9 | `plan/backlog/.next-id` and `plan/backlog/index.md` | `gh pr view` reports the PR mergeable | 29d17489 |
| preventive | Refresh the id counter from the initiative branch before a reserve | filed | backlog | `ravintio-zero/scripts/reserve-id.mjs` | A test with a stale counter | 0000677 |
| detective | none, because GitHub reports `CONFLICTING` within a minute | none | none | none | none | none |
