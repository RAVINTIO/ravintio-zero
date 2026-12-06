---
title: "Postmortem: 2026-12-06 - An edit broke a doc limit and a header pin that the plan scan missed"
summary: "Two suites failed in CI after 51 named suites passed, because the scan named suites by file name and not by the text the run edited."
status: "open"
---
# Postmortem: 2026-12-06 - An edit broke a doc limit and a header pin that the plan scan missed

> Path: `plan/postmortems/2026-12-06-edit-broke-doc-limit-and-header-pins.md`. Written by `ravintio-postmortem`.

**Trigger:** failed CI run
**Feature:** 0000740-restart-merges-initiative-tip
**Date:** 2026-12-06

## Summary

CI shard 4 failed `test-0000646-req-001-how-zero-works.sh` and `test-0000511-req-001-003-stop-summary.sh`. The step fixed both with one more push. The fix cost about 8 minutes and one CI run.

## Timeline

| Time | Event | Evidence |
|------|-------|----------|
| 2026-12-06T05:34:02Z | The plan lists 51 suites, picked by grep for three doc names, and they pass | build-log line `Tests run: affected suites: 51 passed, 0 failed` |
| 2026-12-06T06:04:34Z | The step adds two lines to the driver header and a second sentence to item 9 of `docs/how-zero-works.md` | commits c7aa3bf9 and f86d5478 |
| 2026-12-06T06:09:57Z | CI shard 4 fails the two suites | CI log of run 47616150416, shard 4, lines `FAIL: each step is one sentence that starts with its actor` and `FAIL: REQ-003 AC-1: the driver header names the Summary lines` |
| 2026-12-06T06:17:57Z | The step runs 58 suites that name the doc or the driver, all pass, and pushes the fix | build-log line `Rework: REQ-001`, commit a573b49e |

First missed chance to catch it: the Test impact scan of P1. It lists no cause for an edit to a manifest doc or to a script header.

## 5 whys

1. CI failed two suites that the local run did not include.
2. The local run named suites by grep for `roadmap-standards`, `architecture-overview`, and `dependency-graph`.
3. The two suites name `how-zero-works` and read the driver by line range, so the grep missed them.
4. The cause list covers prose rewrites and anchors, not a doc with manifest limits or a header that a suite reads by line.
5. The plan skill has no cause for those two edits.

**Gap:** the Test impact scan lacks causes for a manifest doc edit and a script header edit.

## Actions

| Type | Action | Status | Owner | Lives in | Verified by | Ref |
|------|--------|--------|-------|----------|-------------|-----|
| corrective | Shorten item 9 to one sentence and move the header text onto an existing line | done | step 7 | `docs/how-zero-works.md`, `ravintio-zero/scripts/initiative-run.mjs` | the two failed suites | a573b49e |
| preventive | Add two causes to the plan scan: a manifest doc edit and a script header edit | filed | pack maintainer | `ravintio-zero/skills/ravintio-plan/references/test-impact-causes.md` | a plan skill text suite | 0000828 |
| detective | none, because the full suite in CI found both failures | none | step 7 | none | none | none |
