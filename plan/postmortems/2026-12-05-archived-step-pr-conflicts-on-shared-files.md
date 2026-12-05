---
title: "Postmortem: 2026-12-05 - archived step PR conflicts on shared files"
summary: "A sibling merge between the CI wait and the closing push left PR 314 in conflict after the local archive."
status: "open"
---
# Postmortem: 2026-12-05 - archived step PR conflicts on shared files

**Trigger:** P2 self-correction
**Feature:** 0000741-new-plan-scan-causes
**Date:** 2026-12-05

## Summary

The initiative branch moved after the step PR passed CI. The step had archived the run locally, so it restored the run records, merged again, and reran CI.

## Timeline

| Time | Event | Evidence |
|------|-------|----------|
| 2026-12-05T03:33:15Z | CI starts on head `0114ca21` of PR 314 | run 47473895471 |
| 2026-12-05T03:34:59Z | Step 0000736 merges into the initiative branch | commit `6ed8e21c` |
| 2026-12-05T03:40:47Z | The step commits the archive | commit `7a2d1cfb` |
| 2026-12-05T03:41:07Z | The step reserves a backlog id for the retrospective | commit `43fbbad1` |
| 2026-12-05T03:41:24Z | The step restores the run records | commit `efd28816` |
| 2026-12-05T03:41:36Z | The step merges the initiative branch and resolves two shared files | commit `60ac4504` |
| 2026-12-05T03:51:29Z | Step 0000734 has merged, and the PR conflicts again on the same two files. The merge also renumbers entry 0000770 to 0000774 | the merge commits on PR 314 |

First missed chance to catch it: before the archive commit. The initiative branch already held `6ed8e21c`.

## 5 whys

1. PR 314 conflicted with the initiative branch after the local archive.
2. The step and a sibling step both changed `plan/backlog/.next-id` and `plan/backlog/index.md`.
3. Parallel steps share the counter and the generated index.
4. The sibling merged while the step waited for CI, and the archive began with no new read of the base.
5. I-D Advance reads the base before the CI poll and not before the archive.

**Gap:** the advance stage has no base check between the green CI run and the archive.

## Actions

| Type | Action | Status | Owner | Lives in | Verified by | Ref |
|------|--------|--------|-------|----------|-------------|-----|
| corrective | Restore the run records, merge the initiative branch, and rebuild the shared files | done | the step | `plan/backlog/index.md` | green CI on PR 314 | commit `60ac4504` |
| preventive | State in the standards how to resolve a conflict in the generated backlog index | filed | a later step | `ravintio-zero/standards/roadmap-standards.md` | a suite that pins the rule | 0000670 |
| detective | none, because the existing `mergeable` read already finds the conflict | none | none | none | none | none |
