---
title: "Postmortem: 2026-12-05 - A doc edit passed its word limit"
summary: "A docs unit added text to the process reference, and only a later docs check showed the limit breach."
status: "closed"
---
# Postmortem: 2026-12-05 - A doc edit passed its word limit

> Blameless: a cause names a gap in a process, check, standard, or tool.

**Trigger:** P2 self-correction
**Feature:** 0000739-status-warns-uncommitted-entries
**Date:** 2026-12-05

## Summary

The docs unit took `docs/how-zero-works.md` to 812 words, over its limit of 800, and wrote one sentence over 25 words. The run trimmed both before the unit commit.

## Timeline

| Time | Event | Evidence |
|------|-------|----------|
| 2026-12-05T04:44:42Z | The docs unit started with a failing assertion on the standard | build log `RED: U3` |
| 2026-12-05T04:48:30Z | The unit closed after the trim | build log `GREEN: U3` and `Rework: U3`, commit `a8a04570` |

First missed chance to catch it: the plan, which listed the doc with no note of its limit.

## 5 whys

1. The edit took the doc over its word limit.
2. The doc stood close to the limit before the edit.
3. The execution plan lists the files of a unit and not the limits of their manifests.
4. No plan or implement rule reads a doc manifest before a unit writes the edit.
5. The pack runs the limit check only when a session chooses to run it before a unit commit.

**Gap:** no required lint step runs the docs checks before a unit commit.

## Actions

| Type | Action | Status | Owner | Lives in | Verified by | Ref |
|------|--------|--------|-------|----------|-------------|-----|
| corrective | Trim the doc and split the long sentence | done | step 6 | `docs/how-zero-works.md` | `docs-check.mjs check` exit 0 | `a8a04570` |
| preventive | none, because step 10 of initiative 0000733 already builds the linters before each unit commit, from backlog entry 0000702 | none | none | none | none | none |
| detective | none, because `docs-check.mjs` already finds the breach in P2, P3, and ship | none | none | none | none | none |
