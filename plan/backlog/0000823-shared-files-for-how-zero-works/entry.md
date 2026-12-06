---
title: "Backlog Entry: 0000823 - The merge queue resolves conflicts in docs that every step edits"
summary: "Step 4's PR conflicted in docs/how-zero-works.md and both component.yml copies. The shared file list holds none of them, so the step stopped."
status: "open"
priority: "medium"
theme: "initiative"
---
# Backlog Entry: 0000823 - The merge queue resolves conflicts in docs that every step edits

**Source feature:** 0000733-high-and-medium-backlog

**Source phase:** I-C Run

**Deferral source:** coordinator finding on 2026-12-05, initiative 0000733

---

## Problem

At 10:12 on 2026-12-05, step 4's PR #319 conflicted with the initiative branch in `docs/how-zero-works.md` and both copies of `component.yml`. The step stopped for 10 hours until the human answered. The ship docs check asks nearly every step to edit `docs/how-zero-works.md`, so the conflict will repeat.

## Guard check

This entry widens the conflict allowlist in `scripts/shared-files.mjs`. Today any conflict outside that list stops the step. The change lets the queue resolve more files without a stop. The chart must ask the human for a separate approval of each file added.

## Wanted outcome

- The plan lists the forms a new resolver accepts and the forms it still stops on.
- The resolver keeps the lines of both sides in a doc section, and stops when both sides edit the same line.
- For `component.yml`, the resolver handles only the version and list fields, and stops on any other field.

## Tests

- A suite merges two fixture branches that add lines to one doc section and checks both sets of lines.
- A suite checks that an edit to the same line still stops.

## Why Deferred

The change widens a guard and needs its own approval.
