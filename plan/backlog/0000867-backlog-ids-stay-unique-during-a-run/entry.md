---
title: "Backlog Entry: 0000867 - Backlog ids and entries stay unique during a run"
summary: "Two sessions took id 0000856, and a step refiled two entries that already existed."
status: "open"
priority: "medium"
theme: "ids"
---
# Backlog Entry: 0000867 - Backlog ids and entries stay unique during a run

**Source feature:** 0000733-high-and-medium-backlog

**Source phase:** I-C Run

**Deferral source:** discovered mid-flight

**Date filed:** 2026-12-09

**Source retrospective:** `plan/retrospectives/0000733-high-and-medium-backlog-initiative-2026-12-09.md`

---

## Problem

Two gaps showed up in the run of initiative 0000733:

- On 2026-12-09, a session filed `0000856-phase-wall-clock-from-markers` uncommitted in the main tree from a claude-code-launcher run. Step 21 also took 0000856 for its own entry. The status script warned, but the clash still landed. The coordinator refiled the entry as 0000857 in PR #334.
- Step 19 (PR #330) filed `0000847-proposals-cite-the-archived-chart` and `0000848-renumber-misses-the-padded-adr-title`. They repeat entries 0000835 and 0000836, which PR #328 had filed.

## Wanted outcome

- The file-backlog skill reserves its id against the initiative tip while a run is active, not only the main tree counter.
- A filing check refuses a new entry whose slug matches an open entry, and names that entry.

## Tests

- A suite files an entry with the slug of an open entry and checks the refusal.
- A suite reserves an id in the main tree while a step worktree holds a higher counter, and checks that the ids differ.

## Why Deferred

The coordinator found it at I-E Delivery of initiative 0000733.
