---
title: "Postmortem: 2026-12-05 - A forced doc edit conflicted after the archive"
summary: "Step PR 321 conflicted with a merged sibling step during the closing CI wait."
status: "closed"
---
# Postmortem: 2026-12-05 - A forced doc edit conflicted after the archive

**Trigger:** P2 self-correction
**Feature:** 0000744-runner-named-suites
**Date:** 2026-12-05

The trigger is the `Rework:` line that the chart row asks for after a conflict.

## Summary

PR 321 conflicted with step 13 after the archive. The step restored its run, merged the base, and waited for CI again.

## Timeline

| Time | Event | Evidence |
|------|-------|----------|
| 2026-12-05T10:23:57Z | P4 starts, and the ship docs check later asks for an edit to `docs/how-zero-works.md` | build-log P4 block and `Docs check:` line |
| after 2026-12-05T10:32:00Z | The step archives and sends the closing push | commit `0847fc3c` and the commits after it |
| before 2026-12-05T10:39:00Z | GitHub reports PR 321 as conflicting after PR 320 merged | base commit `35317d3e` |
| 2026-12-05T10:40:00Z | The step merges the base and renumbers two ids | commits `c47f7103` and `89c5f64b` |

First missed chance to catch it: the chart. Steps 11 and 13 sat in different lanes, and both edited the implement skill.

## 5 whys

1. PR 321 conflicted after the archive.
2. Both steps had edited neighbouring lines of `docs/how-zero-works.md`.
3. The ship docs check asks each step that edits a flow source to edit that doc.
4. Both steps edited the implement skill, which is such a source, and they ran at the same time.
5. Chart assigns lanes by the files a step plans to edit. No rule counts the docs that the ship docs check then forces.

**Gap:** the chart lane rule leaves out docs that `update_when` globs force a step to edit.

## Actions

| Type | Action | Status | Owner | Lives in | Verified by | Ref |
|------|--------|--------|-------|----------|-------------|-----|
| corrective | Merge the base, keep both flow steps, and renumber the ADR and the backlog entry | done | pack maintainer | `docs/how-zero-works.md` | the flow doc suite and CI on PR 321 | `c47f7103` |
| preventive | Make Chart count the docs that a step's skill edits force when it sets lanes | filed | pack maintainer | `ravintio-zero/standards/roadmap-standards.md` | a standard text suite | 0000792 |
| detective | none, because the mergeable read of I-D Advance found the conflict during the CI wait | none | pack maintainer | `ravintio-zero/standards/roadmap-standards.md` | review | none |
