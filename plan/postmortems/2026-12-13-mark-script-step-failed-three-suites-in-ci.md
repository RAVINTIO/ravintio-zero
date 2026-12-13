---
title: "Postmortem: 2026-12-13 - Mark script step failed three suites in CI"
summary: "The step edited living docs and added a suite. CI failed three suites that pin that text and style."
status: "closed"
---
# Postmortem: 2026-12-13 - Mark script step failed three suites in CI

> Path: `plan/postmortems/2026-12-13-mark-script-step-failed-three-suites-in-ci.md`. Written by `ravintio-postmortem`.
> Blameless: a cause names a gap in a process, check, standard, or tool. Never name a person or an agent.
> Copy no credential from a log. Name the file and the line instead.

**Trigger:** failed CI run
**Feature:** 0000891-build-log-mark-script-and-template
**Date:** 2026-12-13

## Summary

PR 344 failed the suites `test-0000639-req-001-grep-q-pipefail-style.sh`, `test-0000646-req-001-how-zero-works.sh`, and `test-0000753-req-001-trace-process-reference.sh`. The agent fixed each in one cycle.

## Timeline

| Time | Event | Evidence |
|------|-------|----------|
| 2026-12-13T03:59:00Z | The agent left the full local run to CI | `plan/current/build-log.md` line `Tests run: full suite: not run locally` |
| 2026-12-13T12:14:05Z | P3 ran only the step suites and two related suites | `plan/current/build-log.md` line `Tests run: step 0000891 suites` |
| 2026-12-13T12:15:00Z | Ship edited step 14, 24, and 26 of `docs/how-zero-works.md` to pass `docs-check.mjs ship` | commit `3a98abbd` |
| 2026-12-13T12:16:00Z | CI shards 3 and 4 ran the three suites and failed | CI run 49108349308 |
| 2026-12-13T12:26:00Z | The agent fixed the doc step, the trace, and the suite pipe | commit `873fc52c` |

First missed chance to catch it: P2 and P3 ran only the affected suites that the agent named. Suites that pin doc text, the trace, and test style were not on that list.

## 5 whys

1. PR 344 failed three suites in CI.
2. The ship edits broke the one-sentence rule of step 14 and the recorded trace hashes, and the new suite piped into `grep -q`.
3. Neither P2 nor P3 ran those suites, because the agent chose suites by requirement name.
4. The chart decision leaves the full local run to CI, so no local run covers suites outside the step.
5. No check maps a changed file to the suites that read it.

**Gap:** No tool lists the suites that read a changed doc, fixture, or test file.

## Actions

| Type | Action | Status | Owner | Lives in | Verified by | Ref |
|------|--------|--------|-------|----------|-------------|-----|
| corrective | Rewrite step 14 as one sentence, re-record the trace, and use a here-string in the new suite | done | step 15 | `docs/how-zero-works.md` | the three suites pass | 873fc52c |
| preventive | none, because the chart decision on tests that pin edited text already covers it | none | none | none | none | none |
| detective | none, because CI caught all three suites before merge | none | none | none | none | none |
