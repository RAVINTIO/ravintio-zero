---
title: "Backlog Entry: 0000834 - The registry and dependency graph docs get update triggers"
summary: "docs/component-registry.md and docs/dependency-graph.md have empty update_when lists, so no run is ever asked to update them."
status: "open"
priority: "medium"
theme: "docs"
---
# Backlog Entry: 0000834 - The registry and dependency graph docs get update triggers

**Source feature:** 0000733-high-and-medium-backlog

**Source phase:** I-C Run

**Deferral source:** coordinator finding on 2026-12-05, initiative 0000733

---

## Problem

The manifests of `docs/component-registry.md`, `docs/dependency-graph.md`, `docs/about.md`, and `docs/adr/` hold `update_when: []`. `docs-check.mjs ship` flags only a doc whose triggers match the diff. On 2026-12-05, no step of initiative 0000733 had touched the registry or the graph, and neither had changed since 2026-12-04.

## Wanted outcome

- The registry manifest triggers on `src/*/component.yml`.
- The graph manifest triggers on the dependency fields of `src/*/component.yml` and on new script or hook folders.
- A doc that has no trigger states why in its manifest.
- One pass checks that the graph matches the code today.

## Tests

- A suite checks that each manifest has a trigger or a stated reason.
- A suite changes a fixture `component.yml` and checks that `docs-check.mjs ship` names the registry.

## Why Deferred

The coordinator found it while answering a question about living docs.
