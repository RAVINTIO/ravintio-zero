---
title: "Backlog Entry: 0000649 - gate-write ignores a bare root filename in the design"
summary: "The gate-write hook drops each component path entry with no slash, so a root file such as product.yml never passes."
status: "open"
priority: "medium"
theme: "pipeline"
---
# Backlog Entry: 0000649 - gate-write ignores a bare root filename in the design

**Source feature:** none (human request)

**Source phase:** none (human request)

**Deferral source:** human request

**Date filed:** 2026-11-28

---

## Problem

`ravintio-zero/hooks/enforcement/gate-write.mjs` reads the component paths list of `plan/current/design.md`. It keeps an entry only when the entry holds a `/` (line 87, `m[1].includes("/")`). A bare root filename such as `product.yml` never reaches the list, so the hook blocks every write to that file.

In the consumer `claude-code-launcher`, step 3 of initiative 0000041 hit this block on 2026-11-28. The step had to list `./product.yml` in place of `product.yml`. Its build log records the departure in `plan/_archive/0000051-remove-repo-search-2026-11-28/build-log.md`.

The consumer's backlog entry 0000057 names two more `gate-write` blocks from step 1 of the same initiative:

- A Bash command wrote `plan/.orchestrator-active` and a plan artifact together. The hook failed it with "No orchestrator sentinel", because the sentinel did not exist before the command ran.
- A command ran `cd plan/current && cat > story-map.md`. The hook read `story-map.md` without the `cd`, so it treated the path as outside the design.

Each block cost one retry. Pack entries 0000587 and 0000588 ask the P0 start actions to name both cases. Neither asks the hook to change.

## Suggested Action

- `gate-write` accepts a component path entry with no `/` as a file at the repo root.
- Later, the hook resolves a relative path after a `cd` in the same command.

A test lists `product.yml` in a fixture design and writes to it. The hook allows the write.

## Why Deferred

Found in a consumer repo during an initiative run. The fix belongs to the pack, not the consumer.
