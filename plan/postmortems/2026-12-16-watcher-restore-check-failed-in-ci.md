---
title: "Postmortem: 2026-12-16 - The watcher restore check failed in CI"
summary: "A blameless record of one failed CI run that passed on a rerun."
status: "closed"
---
# Postmortem: 2026-12-16 - The watcher restore check failed in CI

**Trigger:** failed CI run
**Feature:** 0000899-archived-chart-paths-and-activation
**Date:** 2026-12-16

## Summary

One suite failed on the step pull request. The step waited for one rerun.

## Timeline

| Time | Event | Evidence |
|------|-------|----------|
| 2026-12-16T00:30Z | Three assertions failed under `REQ-002 AC-6` | CI run 49683503205, shard 2 log |
| 2026-12-16T00:39Z | The rerun of the failed jobs passed on the same commit | CI run 49683503205 |

First missed chance to catch it: none found. Both local full runs passed.

## 5 whys

1. A watcher suite failed in CI.
2. The restore marker did not print before the wait ended.
3. The case depends on how fast the watch script reads a moved log.
4. The suite has no signal that the watch script finished a pass.

**Gap:** the watcher suite waits on time and not on the script state.

## Actions

| Type | Action | Status | Owner | Lives in | Verified by | Ref |
|------|--------|--------|-------|----------|-------------|-----|
| corrective | none, because the rerun passed with no change | none | pack | CI | the rerun | none |
| preventive | Make the restore case wait on the watch script state | filed | pack | `ravintio-zero/tests` | the suite | 0000927 |
| detective | none, because CI already reports the failing suite | none | pack | CI | the CI log | none |
