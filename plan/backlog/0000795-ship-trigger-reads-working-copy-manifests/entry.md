---
title: "Backlog Entry: 0000795 - Ship triggers read uncommitted manifests"
summary: "An uncommitted manifest edit removes a doc trigger, so ship passes a stale doc."
status: "open"
priority: "medium"
theme: "docs-checks"
---
# Backlog Entry: 0000795 - Ship triggers read uncommitted manifests

**Source feature:** 0000750-ship-fails-weakened-manifest

**Source phase:** P2

**Deferral source:** discovered mid-flight

**Date filed:** 2026-12-06

---

## Problem

`runShip` in `ravintio-zero/scripts/docs-check.mjs` reads the changed files from commits. It reads `update_when` through `loadManifests(root)`, which reads the working tree.

A scratch repo shows the effect:

1. A branch commits a change that matches a glob of `docs/manifest/a.md.yml`, and leaves `docs/a.md` unchanged.
2. `ship` exits 1 with `NOT updated`.
3. An uncommitted edit sets `update_when: []` in that manifest.
4. `ship` exits 0 with `no doc is triggered`.

An uncommitted delete of the manifest can have the same effect, because `loadManifests` walks the working tree. Step 0000750 compares the committed manifest versions, and its design does not change the trigger read.

## Suggested Action

Make `ship` read the trigger manifests from `HEAD`. Add a test with an uncommitted glob removal and one with an uncommitted manifest delete.

## Why Deferred

The design of 0000750 covers the manifest compare only. A change to the trigger read needs its own acceptance criteria.
