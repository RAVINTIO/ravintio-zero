---
title: "Postmortem: 2026-12-09 - The approval changed a suite and four docs that the plan treated as final"
summary: "The plan wrote `SHARED_DOCS` as empty in a suite, an ADR, the standards, and the step reports."
status: "open"
---
# Postmortem: 2026-12-09 - The approval changed a suite and four docs that the plan treated as final

> Path: `plan/postmortems/2026-12-09-shared-docs-approval-needed-test-and-doc-rework.md`. Written by `ravintio-postmortem`.

**Trigger:** P2 self-correction
**Feature:** 0000840-driver-watcher-report-stops
**Date:** 2026-12-09

## Summary

The plan wrote `SHARED_DOCS` as empty in a suite, an ADR, the standards, and the step reports. The approval made each of them wrong, so the agent reworked them after P3 had passed.

## Timeline

| Time | Event | Evidence |
|------|-------|----------|
| 2026-12-09T03:41:09Z | The human approves the three files | build-log line `Resolved: the human approves all three files` |
| 2026-12-09T05:14:30Z | The agent updates the list, the suite, ADR 0397, the standards, and the reports | commit 78667991 |
| 2026-12-09T05:14:30Z | The full suite passes again | build-log line `Tests run: full suite: 630 feature suites and 19 regression suites passed` |

First missed chance to catch it: P1. The execution plan did not list the suite and the docs that change when a file joins the list.

## 5 whys

1. Five artifacts held the text that the list is empty.
2. The plan wrote the empty state as a fact and not as a state that the human could change.
3. The execution plan listed no follow-up work for an approval.
4. The plan named the human stop but not its outcome.
5. The plan skill has no step that lists the artifacts to edit after a planned human stop.

**Gap:** The plan skill lacks a step that lists the work after a planned human stop.

## Actions

| Type | Action | Status | Owner | Lives in | Verified by | Ref |
|------|--------|--------|-------|----------|-------------|-----|
| corrective | Edit the list, the suite, ADR 0397, the standards, the overview, and the reports | done | step 21 | `ravintio-zero/scripts/shared-files.mjs` | the full suite | 78667991 |
| preventive | none, because one occurrence does not justify a new plan step | none | none | none | none | none |
| detective | none, because the agent found each stale line by search before the rerun | none | none | none | none | none |
