---
title: "Postmortem: 2026-12-13 - CI failed on the how-zero-works suites"
summary: "A blameless record of why two doc suites failed in CI after the docs check passed, and the actions that close the gap."
status: "closed"
---
# Postmortem: 2026-12-13 - CI failed on the how-zero-works suites

> Path: `plan/postmortems/2026-12-13-ci-failed-on-how-zero-works-trace.md`. Written by `ravintio-postmortem`.
> Blameless: a cause names a gap in a process, check, standard, or tool. Never name a person or an agent.
> Copy no credential from a log. Name the file and the line instead.

**Trigger:** failed CI run
**Feature:** 0000885-refused-writes-and-strict-mode
**Date:** 2026-12-13

## Summary

Two suites failed in the `bash-suites` job of PR 346, shard 4. The step had edited step 6 of `docs/how-zero-works.md` to satisfy `docs-check.mjs ship`. One fix push made the suites pass.

## Timeline

| Time | Event | Evidence |
|------|-------|----------|
| 2026-12-13T12:54:52Z | `docs-check.mjs ship` named `docs/how-zero-works.md` as not updated. The step added a sentence to step 6. | commit `f79fc4d0` |
| 2026-12-13T12:55:25Z | The step raised PR 346 with no run of the doc suites. | commit `7513fb4e` |
| 2026-12-13T13:04Z | `bash-suites` shard 4 failed on `test-0000646-req-001-how-zero-works.sh` and `test-0000753-req-001-trace-process-reference.sh`. | CI run 49112291346, `Failed suites:` list |
| 2026-12-13T13:05:50Z | The fix commit made step 6 one sentence and recorded the trace hash. | commit `b06dab35` |

First missed chance to catch it: the P1 test impact table. It lists no cause for a doc that a trace suite pins, so the plan named neither suite.

## 5 whys

1. The `bash-suites` job failed on two suites.
2. One suite requires one sentence for each step, and the other pins a hash of each step.
3. The step edited step 6 at ship, after P3 chose its suites.
4. The ship docs check forces a doc edit, and no step runs the suites that read that doc.
5. The test impact causes have no row for a living doc that a trace or shape suite pins.

**Gap:** the plan's test impact causes list no row for a doc with a trace or shape suite. The ship docs check can also force such an edit after P3.

## Actions

| Type | Action | Status | Owner | Lives in | Verified by | Ref |
|------|--------|--------|-------|----------|-------------|-----|
| corrective | Make step 6 one sentence and record the new step hash. | done | step 9 | `docs/how-zero-works.md`, `ravintio-zero/tests/fixtures/how-zero-works-trace.tsv` | The two suites pass locally and in CI | commit `b06dab35` |
| preventive | Add a test impact cause for a living doc that a trace or shape suite pins. | filed | pack maintainer | `ravintio-zero/skills/ravintio-plan/references/test-impact-causes.md` | A suite reads the new cause anchor | 0000908 |
| detective | none, because CI caught the failure before any merge and the closing push stayed unsent. | none | n/a | n/a | n/a | n/a |
