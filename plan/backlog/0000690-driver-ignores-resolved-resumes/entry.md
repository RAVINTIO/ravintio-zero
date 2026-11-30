---
title: "Backlog Entry: 0000690 - The driver does not count a Resolved stop as a resume"
summary: "A step that ends on a Resolved line uses up a resume, so a later missed ready file has no retry left."
status: "open"
priority: "high"
theme: "initiative"
---
# Backlog Entry: 0000690 - The driver does not count a Resolved stop as a resume

**Source feature:** 0000657-retrospective-in-every-step

**Source phase:** P0

**Deferral source:** deliberate scope decision

**Date filed:** 2026-11-30

---

## Problem

On 2026-11-29, step 2 of initiative 0000613 used both of its resumes on the human's decisions. Each resume followed a block that the coordinator resolved from a queue item. When the session later missed its `ready` file, the driver had no resume left and stopped all new starts.

## Wanted outcome

- The driver does not count a session that ends on a `Resolved:` line as one of the resumes.
- A fixture step with two resolved blocks still gets two resumes for a later miss.

## Suggested Action

Change the resume count in `initiative-run.mjs` to skip a session whose last line is `Resolved:`. Add a driver test for the fixture.

## Why Deferred

The change belongs to the driver lane, and step 35 runs in the ship lane. Entry 0000686 named it, and step 35 pulled that entry in.
