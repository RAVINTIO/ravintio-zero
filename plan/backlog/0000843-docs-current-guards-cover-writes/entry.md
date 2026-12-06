---
title: "Backlog Entry: 0000843 - Docs stay current and guards cover step writes"
summary: "Step 22 of initiative 0000733 groups the living-doc gaps and the step write gaps that the run exposed."
status: "open"
priority: "medium"
theme: "docs"
---
# Backlog Entry: 0000843 - Docs stay current and guards cover step writes

**Source feature:** 0000842-docs-current-guards-cover-writes
**Source phase:** I-C Run
**Deferral source:** add-step helper
**Date filed:** 2026-12-06

---

## Problem

On 2026-12-05 the human asked whether every doc in `docs/` shows the current state after each feature and initiative. Four doc gaps came out of that review. The run also showed gaps in how steps write and stage files.

| Entry | Gap |
|-------|-----|
| 0000829 | `docs/about.md` keeps an old feature id and date. |
| 0000834 | The registry and dependency graph manifests have no update triggers. |
| 0000830 | The architecture overview grows by addition and holds history lines. |
| 0000833 | I-E Delivery runs no docs check. |
| 0000831 | An archive commit can remove `plan/current/` and add no archive file. |
| 0000806 | A docs unit logs `RED:` with no failing check. |
| 0000832 | The commit guidance does not say that `git add` paths are literal. |
| 0000839 | A step can write into the main working tree through an absolute path. |

## Wanted outcome

Each entry's wanted outcome holds. Entry 0000839 narrows `gate-write`, and the chart forbids any change that lets more writes through.

## Tests

Each entry names its own suites.
