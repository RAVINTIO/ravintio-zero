---
title: "Postmortem: 2026-11-29 - step PR conflicted on the Last updated line"
summary: "The step PR conflicted with the initiative branch on the Last updated line of the architecture overview, so the step merged the branch and archived again."
status: "closed"
---
# Postmortem: 2026-11-29 - step PR conflicted on the Last updated line

> Path: `plan/postmortems/2026-11-29-step-pr-conflicted-on-last-updated.md`. Written by `ravintio-postmortem`.
> Blameless: a cause names a gap in a process, check, standard, or tool. Never name a person or an agent.
> Copy no credential from a log. Name the file and the line instead.

**Trigger:** P2 self-correction
**Feature:** 0000638-refuse-boot-file-link
**Date:** 2026-11-29

## Summary

PR 292 showed `CONFLICTING` after ship. The step for feature 0000625 merged first and stamped the same `Last updated:` line of `docs/architecture-overview.md`. The step merged the initiative branch, kept its own stamp, and renumbered one backlog id.

## Timeline

| Time | Event | Evidence |
|------|-------|----------|
| 2026-11-29T23:32 | Ship raised PR 292. `gh pr checks` reported no checks. | build log, P4 block |
| 2026-11-29T23:33 | `gh pr view 292` reported `CONFLICTING`. | PR 292 |
| 2026-11-29T23:33 | The merge of `origin/initiative/0000613-full-backlog` conflicted on line 3 of `docs/architecture-overview.md`. | merge output |
| 2026-11-29T23:34 | The agent kept the step's stamp. `id-collisions.mjs` renumbered backlog entry 0000681 to 0000686. | commit `07ccab48` |

First missed chance to catch it: the P4 step that raises the PR. Nothing compares the step's base with the moving initiative branch before the push.

## 5 whys

1. The PR conflicted on the `Last updated:` line.
2. Two concurrent steps each stamp the same living doc.
3. Each step stamps at P2, so the stamp reflects the branch point and not the merge order.
4. The branch point reread in P1 covers the files a unit edits, and ship runs no second reread before the push.
5. No ship step merges the base branch before it raises the PR.

**Gap:** ship raises a PR with no check that the base branch has moved since P1.

## Actions

| Type | Action | Status | Owner | Lives in | Verified by | Ref |
|------|--------|--------|-------|----------|-------------|-----|
| corrective | The step merged the initiative branch, kept its stamp, and renumbered the entry. | done | step 25 | `docs/architecture-overview.md` | PR 292 mergeable | 07ccab48 |
| preventive | none, because the chart decision row already tells a step to merge the branch after a conflict, and the merge queue resolves the stamp line. | none | none | none | none | none |
| detective | none, because `gh pr view` reports the conflict within a minute of the PR. | none | none | none | none | none |
