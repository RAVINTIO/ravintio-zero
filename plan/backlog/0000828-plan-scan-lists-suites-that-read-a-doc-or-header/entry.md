---
title: "Backlog Entry: 0000828 - The plan scan lists suites that read a doc's limits or a script header"
summary: "Step 7 passed 51 named suites and failed two in CI, because the scan names suites by file name and not by the text the run edits."
status: "open"
priority: "medium"
theme: "plan"
---
# Backlog Entry: 0000828 - The plan scan lists suites that read a doc's limits or a script header

**Source feature:** 0000740-restart-merges-initiative-tip

**Source phase:** P4

**Deferral source:** postmortem 2026-12-06-edit-broke-doc-limit-and-header-pins and retrospective 0000740-restart-merges-initiative-tip-2026-12-06

---

## Problem

Step 7 edited `docs/how-zero-works.md` and the header comment of `initiative-run.mjs`. Two suites failed in CI. `test-0000646-req-001-how-zero-works.sh` reads the doc limits of one sentence for each item. `test-0000511-req-001-003-stop-summary.sh` reads the first 200 lines of the driver. The Test impact scan listed neither, because it greps tests for the names `roadmap-standards`, `architecture-overview`, and `dependency-graph`.

## Wanted outcome

- The scan has a cause for an edit to a doc under `docs/` that has a manifest. It lists each suite that names the doc.
- The scan has a cause for an edit to a script header. It lists each suite that reads the script with `sed -n` or `head`.
- The cause list names the manifest limits, which are words, list items, and sentence length.

## Tests

- A plan skill text suite checks that the causes file holds both new causes.

## Why Deferred

The step fixed its own failures. The plan skill belongs to another lane.
