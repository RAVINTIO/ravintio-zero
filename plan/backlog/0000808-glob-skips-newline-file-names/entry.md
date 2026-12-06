---
title: "Backlog Entry: 0000808 - Doc globs skip file names with a newline"
summary: "globToRegex has no s flag, so a changed file with a newline in its name never triggers a doc update."
status: "open"
priority: "low"
theme: "docs-checks"
---
# Backlog Entry: 0000808 - Doc globs skip file names with a newline

**Source feature:** 0000750-ship-fails-weakened-manifest

**Source phase:** P3

**Deferral source:** discovered mid-flight

**Date filed:** 2026-12-06

---

## Problem

`globToRegex` in `ravintio-zero/hooks/enforcement/docs-rules.mjs` builds `^...$` with no `s` flag. The `**` part becomes `.*`, which does not match a newline.

A scratch repo shows the effect:

1. A manifest holds `update_when: ["src/**"]`, and the doc stays as it was.
2. A branch commits only `src/evil` + newline + `.ts`.
3. `docs-check.mjs ship` prints `no doc is triggered` and exits 0.
4. A branch that commits `src/ok.ts` exits 1 with `NOT updated`.

A branch can hide a change from the doc trigger by naming each file with a newline. The code predates 0000750.

## Suggested Action

Add the `s` flag to the `RegExp` in `globToRegex`, and let `*` exclude only `/`. Add a ship test with a newline file name. Check the `src/ravintio-zero` copy as well.

## Why Deferred

The glob matcher is outside the 0000750 design, which compares manifests at the merge base.
