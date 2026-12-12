---
title: "Postmortem: 2026-12-06 - Closing push ran no CI on a conflict"
summary: "The closing push of step 15 got no CI run, because the PR conflicted with the initiative branch."
status: "closed"
---
# Postmortem: 2026-12-06 - Closing push ran no CI on a conflict

**Trigger:** P2 self-correction
**Feature:** 0000748-advance-waits-for-pipeline
**Date:** 2026-12-06

## Summary

The closing push of PR #324 started no workflow, because the PR conflicted with the initiative branch. The wait ran for 60 minutes before it ended with no run, and the step restored the run, merged the base, and archived again.

## Timeline

| Time | Event | Evidence |
|------|-------|----------|
| 2026-12-06T03:43:28Z | Step 16 merged into the initiative branch, after the step 15 base merge | commit 59aa8f4f |
| 2026-12-06T03:48:44Z | The CI run on the first head finished green | `build-log.md` in the archive, the `CI duration:` line |
| 2026-12-06T03:50:00Z | The closing push went up with no new run listed | `gh run list` output for the branch, which lists only runs of `ee7f0a92` |
| 2026-12-06T04:37:39Z | Step 17 merged into the initiative branch | commit 657d3d10 |
| 2026-12-06T04:51:01Z | The wait ended after its 60 minute limit, and `gh pr view` read `CONFLICTING` | background task `bxjworyxw` and the PR state |
| 2026-12-06T04:52:00Z | The step merged the base again | the `Rework:` line in `build-log.md` and the merge commit |

First missed chance to catch it: the closing push wait, which never reread `mergeable`.

## 5 whys

1. The closing push got no CI run.
2. PR #324 conflicted with the initiative branch, and GitHub starts no workflow for a conflicting PR.
3. Step 16 merged shared lists between the first green CI and the closing push.
4. Rule `rm-advance-mergeable` reads `mergeable` before the first check poll only, and the closing wait in item 7 never rereads it.
5. `pipeline-wait.mjs` waits for a run and never reads `mergeable`, so it waited out its limit.

**Gap:** the closing push wait and `pipeline-wait.mjs` have no conflict check.

## Actions

| Type | Action | Status | Owner | Lives in | Verified by | Ref |
|------|--------|--------|-------|----------|-------------|-----|
| corrective | Restore the run files, merge the initiative branch, and archive again | done | step 15 | the step branch | CI on the new head | b45c98e3 |
| preventive | Make the closing push wait reread `mergeable` and merge the base again on `CONFLICTING` | filed | backlog | `ravintio-zero/standards/roadmap-standards.md` | a rule pin in a suite | 0000815 |
| detective | Make `pipeline-wait.mjs` read `mergeable` while no run lists for the head, and stop on `CONFLICTING` | filed | backlog | `ravintio-zero/scripts/pipeline-wait.mjs` | a suite with a fake `gh` | 0000815 |
