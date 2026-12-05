---
title: "Postmortem: 2026-12-05 - A new rule anchor split the rule above it"
summary: "A new bullet in the roadmap standards cut an existing rule's text. A listed suite caught it in P2."
status: "closed"
---
# Postmortem: 2026-12-05 - A new rule anchor split the rule above it

**Trigger:** P2 self-correction
**Feature:** 0000738-reserve-ids-against-base
**Date:** 2026-12-05

## Summary

A new anchored bullet cut the text of the rule `rm-filing-draft`. The step moved the bullet before it committed the unit.

## Timeline

| Time | Event | Evidence |
|------|-------|----------|
| 2026-12-05T01:20Z | The docs unit added the rule bullet | build log line "RED: U2" |
| 2026-12-05T01:21Z | The roadmap drafts suite failed one check | `test-0000043-req-001-roadmap-drafts.sh` |
| 2026-12-05T01:23Z | The step moved the bullet and logged the rework | build log line "Rework: U2", commit 2873ac2b |

First missed chance to catch it: the P1 test impact scan, which listed the suite but not the placement hazard.

## 5 whys

1. An existing rule lost three key terms.
2. The new anchor sat between the bullets of that rule.
3. A rule's text runs from its anchor to the next anchor.
4. The plan named the file and the suite, but no insertion point.
5. The anchor edit cause says nothing about where a new anchor may go.

**Gap:** the anchor edit cause has no placement rule.

## Actions

| Type | Action | Status | Owner | Lives in | Verified by | Ref |
|------|--------|--------|-------|----------|-------------|-----|
| corrective | Move the new bullet to the end of the section | done | ravintio-zero | `ravintio-zero/standards/roadmap-standards.md` | `test-0000043-req-001-roadmap-drafts.sh` | 2873ac2b |
| preventive | Add the placement rule to the anchor edit cause | filed | ravintio-plan | `ravintio-zero/skills/ravintio-plan/references/test-impact-causes.md` | plan review | 0000757 |
| detective | none, because the listed suite already caught the fault in P2 | none | ravintio-implement | `ravintio-zero/tests/test-0000043-req-001-roadmap-drafts.sh` | the suite | none |
