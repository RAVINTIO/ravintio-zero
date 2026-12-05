---
title: "Postmortem: 2026-12-05 - A sibling step took the same ids"
summary: "The step PR conflicted after the archive, because an unmerged sibling step had reserved the same ADR number and backlog ids."
status: "closed"
---
# Postmortem: 2026-12-05 - A sibling step took the same ids

**Trigger:** P2 self-correction
**Feature:** 0000738-reserve-ids-against-base
**Date:** 2026-12-05

## Summary

PR 311 conflicted after the closing push, because step 2 merged first with ADR 0382 and three backlog ids that this step also used. The step merged the base and renumbered its own files.

## Timeline

| Time | Event | Evidence |
|------|-------|----------|
| 2026-12-05T01:16Z | The step reserved ADR 0382, which no merged step held | build log, P1 block |
| 2026-12-05T02:57Z | The PR read `CONFLICTING` after step 2 merged | `gh pr view 311`, base commit 590f7142 |
| 2026-12-05T02:57Z | The step merged the base | commit a2d7138b |
| 2026-12-05T02:58Z | The step renumbered one ADR and three entries | commit 1f967c63 |

First missed chance to catch it: none before the sibling step merged.

## 5 whys

1. The step PR conflicted with the initiative branch.
2. Two steps used one ADR number and the same backlog ids.
3. Both reserved them while neither had merged.
4. A reservation sees only merged ids on the initiative branch.
5. Running steps share no counter, so the renumber at merge is the only defence.

**Gap:** running steps share no counter, and the renumber script has no command that a step can run.

## Actions

| Type | Action | Status | Owner | Lives in | Verified by | Ref |
|------|--------|--------|-------|----------|-------------|-----|
| corrective | Merge the base and renumber the step's files | done | ravintio-zero | `docs/adr/0383-reserve-ids-above-the-base-counter.md` | CI on PR 311 | 1f967c63 |
| preventive | none, because ADR-0383 accepts this limit and the merge queue renumbers such ids | none | ravintio-zero | `docs/adr/0383-reserve-ids-above-the-base-counter.md` | ADR review | none |
| detective | Give the renumber script a command line | filed | ravintio-zero | `ravintio-zero/scripts/id-collisions.mjs` | a new suite | 0000763 |
