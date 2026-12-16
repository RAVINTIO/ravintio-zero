---
title: "Postmortem: 2026-12-16 - A rule edit broke the process trace"
summary: "A blameless record of the reworks in step 23."
status: "closed"
---
# Postmortem: 2026-12-16 - A rule edit broke the process trace

**Trigger:** P2 self-correction
**Feature:** 0000899-archived-chart-paths-and-activation
**Date:** 2026-12-16

## Summary

The first full suite run failed on one suite, after an edit to delivery rule text. The same run also reworked a doc length and a diff flag.

## Timeline

| Time | Event | Evidence |
|------|-------|----------|
| 2026-12-15T22:39Z | The plan listed no trace fixture for the rule edit | `plan/current/execution-plan.md`, Test impact |
| 2026-12-15T23:12Z | The baseline ended and the word limit rework was logged | build log `Rework:` line, commit `94fcec22` |
| 2026-12-15T23:47Z | The full suite failed on the trace hashes | build log `Rework:` line, commit `a113a788` |
| 2026-12-15T23:49Z | The security review added `--text` to the diff | build log `Rework:` line, commit `4e47bf83` |

First missed chance to catch it: the Test impact scan in P1.

## 5 whys

1. The full suite failed on the process trace.
2. The delivery rule text changed, and the trace pins its hash.
3. The plan did not list the trace fixture.
4. The rule edit cause in the scan does not name the trace.
5. The plan reference names the trace only under the living doc edit cause.

**Gap:** the rule edit cause in the Test impact scan.

## Actions

| Type | Action | Status | Owner | Lives in | Verified by | Ref |
|------|--------|--------|-------|----------|-------------|-----|
| corrective | Record the two trace hashes | done | pack | `ravintio-zero/tests/fixtures/how-zero-works-trace.tsv` | the trace suite | a113a788 |
| preventive | Name the trace fixture in the rule edit cause | filed | pack | `skills/ravintio-plan/references/test-impact-causes.md` | review | 0000926 |
| detective | none, because the trace suite already fails on this change | none | pack | `ravintio-zero/tests` | the trace suite | none |
