---
title: "ADR 371: gate-write accepts a root file and resolves a path after cd"
summary: "A bare design entry names a root file, and a cd sets the folder for later targets."
status: "proposed"
version: "0.1.0"
component: "ravintio-zero"
feature: "0000661-gate-write-bare-root-filename"
---
# ADR-0371 - gate-write accepts a root file and resolves a path after cd

**Status:** proposed
**Component:** ravintio-zero
**Feature:** 0000661-gate-write-bare-root-filename
**File:** `docs/adr/0371-gate-write-root-file-and-cd.md`
**Date:** 2026-11-30

## Context

`gate-write` drops a design path with no `/`, so a root file such as `product.yml` never passes. It also reads a target after `cd` without the `cd`, so `cd plan/current && cat > story-map.md` looks like a write outside the design. Each block cost a consumer step one retry. The human approved this widening in initiative 0000613 on 2026-11-29.

## Decision

An entry with no `/` matches the file of that name at the repo root and nothing else. `shellTargets` tracks the folder set by `cd` with a plain word argument and resolves later targets against it. A `cd` with an expansion, no argument, or `-` leaves later targets unchecked. The hook still allows only paths the design lists.

## Alternatives Considered

| Alternative | Pros | Cons | Why Rejected |
|-------------|------|------|-------------|
| Keep the rule and ask for `./product.yml` | No code change | Each consumer step loses a retry | The block repeats |
| Match a bare name anywhere | Short code | Allows `plan2/product.yml` | Widens the guard past the approval |

## Affected Components

| Component | Impact |
|-----------|--------|
| ravintio-zero | `gate-write.mjs` and its tests in both trees |

## Consequences

**Positive:**
- A root file in the design passes with no workaround.
- A `cd` command checks the real path.

**Negative:**
- A `cd` inside a subshell changes the folder for later commands in the hook only.
- The hook parses one more command word.
