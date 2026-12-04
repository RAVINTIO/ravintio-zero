---
title: "Postmortem: 2026-11-29 - suite repo root depth"
summary: "A new suite found the repo root by folder depth, so CI ran its src copy with the wrong root and the suite failed."
status: "closed"
---
# Postmortem: 2026-11-29 - suite repo root depth

> Path: `plan/postmortems/2026-11-29-suite-repo-root-depth.md`. Written by `ravintio-postmortem`.
> Blameless: a cause names a gap in a process, check, standard, or tool. Never name a person or an agent.
> Copy no credential from a log. Name the file and the line instead.

**Trigger:** failed CI run
**Feature:** 0000617-build-log-marker-order
**Date:** 2026-11-29

## Summary

`test-0000617-req-004-clean-log-passes.sh` failed in CI shard 3 of the first PR run. The suite found the repo root with `$ZERO_DIR/..`. CI runs the `src/ravintio-zero/tests` copy, so the root was `src/` and the suite did not find the archived log.

## Timeline

| Time | Event | Evidence |
|------|-------|----------|
| 2026-11-29T09:09:54Z | The REQ-004 suite passed locally from `ravintio-zero/tests` | build log, `Done: U-001` line |
| 2026-11-29T09:33:27Z | The step pushed the PR head | commit 5ab5a016 |
| 2026-11-29T09:36:32Z | Shard 3 failed the REQ-004 suite and printed `sed: can't read ... clean.md` | CI run 46248007290, job `bash-suites shard 3` |
| 2026-11-29T09:41:41Z | The suite found the root with `git rev-parse` and asserted the copy exists | commit 8387f78b |

First missed chance to catch it: the local run of the suite. The agent ran only the `ravintio-zero/tests` copy, and the first assertion passed with no log to read.

## 5 whys

1. The REQ-004 suite failed in CI.
2. The suite looked for the archived log under `src/plan/_archive/`.
3. The suite set the repo root with `$ZERO_DIR/..`, and CI runs the copy under `src/ravintio-zero/tests`.
4. The local run used the other copy, and the first assertion passed when the copy step failed.
5. No check runs both copies of a new suite before the push, and no rule bans the depth form of the repo root.

**Gap:** Nothing runs the `src/` copy of a new suite locally, and no check bans the depth form of the repo root.

## Actions

| Type | Action | Status | Owner | Lives in | Verified by | Ref |
|------|--------|--------|-------|----------|-------------|-----|
| corrective | Find the root with `git rev-parse` and assert that the copy exists | done | step 4 | `src/ravintio-zero/tests/test-0000617-req-004-clean-log-passes.sh` | Both copies pass locally | 8387f78b |
| preventive | Add a test that bans `$ZERO_DIR/..` as a repo root, and fix each match | filed | backlog | `ravintio-zero/tests/` | The new test | 0000663 |
| detective | none, because the shard run of `src/ravintio-zero/tests` found the fault in 3 minutes | none | none | none | none | none |
