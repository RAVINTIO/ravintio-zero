---
title: "Backlog Entry: 0000819 - Chart checks that a pre-approved target holds the cited content"
summary: "A chart pre-approved a link target that did not hold the cited content, so the step stopped."
status: "open"
priority: "medium"
theme: "chart-checks"
---
# Backlog Entry: 0000819 - Chart checks that a pre-approved target holds the cited content

**Source feature:** none (human request)

**Source phase:** none (human request)

**Deferral source:** human request

**Date filed:** 2026-12-06

---

## Problem

I-A Chart records pre-approved answers in the `## Decisions` table of `initiative.md`. No chart rule checks that a path in an answer holds what the answer assumes.

In the `ccl` repo, step 0000093 had a pre-approved link target. The target was the archived chart of one initiative. The cited schema row was in the archived chart of another. The step stopped at P0 on 2026-12-05, and the human approved the corrected path about 17 minutes later. The backlog entry behind the step named the same wrong archive. The `ccl` records are `plan/postmortems/2026-12-05-wrong-link-target-stop-in-step-4.md` and `plan/retrospectives/0000093-fix-the-stale-initiative-link-2026-12-06.md`.

## Suggested Action

In Chart-time decisions in `ravintio-zero/standards/roadmap-standards.md`, add a check. If an answer names a file path, Chart opens the file and confirms the cited content. Chart records the match in the row.

## Why Deferred

The gap is in the pack, and the `ccl` initiative changes no pack files.
