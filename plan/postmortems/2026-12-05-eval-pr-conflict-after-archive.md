---
title: "Postmortem: 2026-12-05 - Step 1 PR conflicted after the archive"
summary: "A sibling step merged between the CI wait and the closing push, so the step restored its run and merged again."
status: "closed"
---
# Postmortem: 2026-12-05 - Step 1 PR conflicted after the archive

**Trigger:** P2 self-correction
**Feature:** 0000734-eval-scores-own-run
**Date:** 2026-12-05

## Summary

PR #313 conflicted with the initiative branch on the backlog counter and index after the step archived its run. The step restored two run files, merged, and renumbered its ids a second time.

## Timeline

| Time | Event | Evidence |
|------|-------|----------|
| 2026-12-05T03:15Z | The first CI run on PR #313 passed | CI run 47471532789 |
| 2026-12-05T03:16Z | The step archived the run | commit `0000734: archive the run` |
| 2026-12-05T03:17Z | A merge check showed two conflicts after step 5 merged | commit 63e76d1c |
| 2026-12-05T03:17Z | The step merged the branch and renumbered six ids | commit `0000734: Renumber colliding ids` |

First missed chance to catch it: none inside the step, because the sibling step merged during the closing work.

## 5 whys

1. The PR conflicted after the archive.
2. A sibling step changed the backlog counter and index on the base branch.
3. Every step that files an entry edits those two files.
4. GitHub cannot resolve them, so the step must merge by hand before CI runs.
5. The I-D Advance text gives no single command that merges, resolves, and renumbers.

**Gap:** the advance stage has no one command for a base merge with shared files and colliding ids.

## Actions

| Type | Action | Status | Owner | Lives in | Verified by | Ref |
|------|--------|--------|-------|----------|-------------|-----|
| corrective | Merge the initiative branch and renumber the colliding ids | done | step 1 | PR #313 | CI on the new head | 63e76d1c |
| preventive | Make the advance stage run the id renumber after a base merge | filed | ship skill | `ravintio-zero/standards/roadmap-standards.md` | the step 15 tests | 0000693 |
| detective | none, because the merge check before the push already showed the conflict | none | none | none | none | none |
