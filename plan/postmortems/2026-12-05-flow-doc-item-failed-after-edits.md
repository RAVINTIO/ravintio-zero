---
title: "Postmortem: 2026-12-05 - flow doc item failed after edits"
summary: "A flow doc item broke its sentence rule after the docs edit pass, then its word limit after a base merge."
status: "open"
---
# Postmortem: 2026-12-05 - flow doc item failed after edits

**Trigger:** P2 self-correction
**Feature:** 0000743-implement-preflight-and-linters
**Date:** 2026-12-05

## Summary

Item 14 of `docs/how-zero-works.md` needed two reworks. The step spent one extra full suite run.

## Timeline

| Time | Event | Evidence |
|------|-------|----------|
| 2026-12-05T05:54:19Z | The docs edit pass split item 14 into two sentences and passed the prose check | build log `Docs edit pass:` line, commit b191a5e4 |
| 2026-12-05T06:31:48Z | The P3 full suite had failed `test-0000646-req-001-how-zero-works.sh`, and the step joined the sentences | build log `Cycle 1` and `Rework:` lines, commit 74450d83 |
| 2026-12-05T06:32:13Z | The base merge pushed the doc to 803 words, over its limit of 800, and the step shortened the item | build log `Rework:` line, commit 019cbbd4 |

First missed chance to catch it: the end of the docs edit pass, which ran no suite that reads the edited doc.

## 5 whys

1. The P3 full suite failed on item 14 of the flow doc.
2. The item held two sentences, and the suite allows one.
3. The docs edit pass added the second sentence to meet the writing standard.
4. The pass ended when the prose check exited 0.
5. The exit condition of the pass names no check of the shape of the edited doc.

**Gap:** the docs edit pass has no exit check for the suites that read an edited doc.

## Actions

| Type | Action | Status | Owner | Lives in | Verified by | Ref |
|------|--------|--------|-------|----------|-------------|-----|
| corrective | Join item 14 into one sentence and fit the word limit | done | ravintio-validate-and-accept | `docs/how-zero-works.md` | `test-0000646-req-001-how-zero-works.sh` and `docs-check.mjs check` | 019cbbd4 |
| preventive | Make the docs edit pass rerun the checks of each edited doc | filed | ravintio-validate-and-accept | `src/ravintio-zero/skills/ravintio-validate-and-accept/SKILL.md` | a suite for the new rule | 0000785 |
| detective | none, because the full suite and the commit hook found both faults before the pull request | none | none | none | none | none |
