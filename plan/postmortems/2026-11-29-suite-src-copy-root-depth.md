---
title: "Postmortem: 2026-11-29 - suite src copy root depth"
summary: "The fix for a suite's repo root worked in the pack copy only, so CI failed two suites in the src copy."
status: "closed"
---
# Postmortem: 2026-11-29 - suite src copy root depth

> Path: `plan/postmortems/2026-11-29-suite-src-copy-root-depth.md`. Written by `ravintio-postmortem`.
> Blameless: a cause names a gap in a process, check, standard, or tool. Never name a person or an agent.
> Copy no credential from a log. Name the file and the line instead.

**Trigger:** failed CI run
**Feature:** 0000625-clean-clone-suite-gaps
**Date:** 2026-11-29

## Summary

CI shard 3 failed `test-0000450-req-004-report-format.sh` and `test-0000625-req-003-repo-root.sh` on PR 286. Both set the repo root one folder above the pack. The `src/ravintio-zero/tests` copy sits one level deeper, so it read `src/docs` and found nothing.

## Timeline

| Time | Event | Evidence |
|------|-------|----------|
| 2026-11-29T20:29:28Z | The step changed the root to `$ZERO_DIR/..` in both copies and ran the pack copy only | commit 222c3412, `Done: U-001 suite fixes` line |
| 2026-11-29T21:43:17Z | Shard 3 failed both suites on the `src/` copy | CI run 46313403425, job `bash-suites shard 3` |
| 2026-11-29T21:47:00Z | Both suites walk up to the folder that holds `docs/decisions-index.md` | commit on the PR branch, subject `test(0000625): walk up to the repo root in both suite copies` |

First missed chance to catch it: the P2 test run. It ran the pack copy and not the `src/` copy of each suite.

## 5 whys

1. Two suites failed in CI.
2. The `src/` copy read `src/docs/`, which does not exist.
3. The fix set the root from a fixed depth, and the two copies sit at different depths.
4. The local run covered the pack copy only.
5. No check runs both copies of a suite, and no rule bans a fixed depth for the repo root.

**Gap:** The same gap as `plan/postmortems/2026-11-29-suite-repo-root-depth.md`. Nothing runs the `src/` copy locally and no check bans the depth form of the repo root.

## Actions

| Type | Action | Status | Owner | Lives in | Verified by | Ref |
|------|--------|--------|-------|----------|-------------|-----|
| corrective | Walk up from the suite folder to the repo root in both suites and both copies | done | step 12 | `ravintio-zero/tests/` and `src/ravintio-zero/tests/` | Both copies pass locally and in CI | the PR branch commit named in the timeline |
| preventive | Add a test that bans a fixed depth for the repo root | filed | backlog | `ravintio-zero/tests/` | The new test | 0000663 |
| detective | none, because shard 3 of CI ran the `src/` copy and found the fault | none | none | none | none | none |
