---
title: "Feature Brief - gate-write accepts a bare root filename"
summary: "The gate-write hook accepts a root file in the design and resolves a path after a cd."
status: "approved"
version: "0.1.0"
---
# Feature Brief - gate-write accepts a bare root filename

**Feature ID:** 0000661-gate-write-bare-root-filename

## Business Goal

The `gate-write` hook drops each design path with no slash. A step that writes `product.yml` is then blocked. The hook also misreads a path after a `cd` in the same command. Each block costs one retry in a consumer step. This feature removes both blocks.

## Features

| Feature | User Stories | Priority | Wave |
|---------|-------------|----------|------|
| Root file entry | As a step agent, I list `product.yml` in the design, so that the hook allows a write to it. | must-have | 1 |
| Path after cd | As a step agent, I run `cd plan/current && cat > story-map.md`, so that the hook checks the real path. | must-have | 1 |

## Waves

One wave.

## Target Architecture

### Components

| Component | Type | New or Existing | Responsibility |
|-----------|------|-----------------|---------------|
| `ravintio-zero` hook `gate-write.mjs` | component-pack | existing | Blocks a write that the design does not cover. |

### Data Ownership

| Data Store | Owner Component | Shared With |
|------------|----------------|-------------|
| none | none | none |

### Integration Points

| From | To | Method | Contract |
|------|-----|--------|----------|
| Claude Code | `gate-write.mjs` | hook stdin JSON | Exit 2 blocks, exit 0 passes. |

## Stack

| Concern | Decision |
|---------|----------|
| Language | JavaScript (Node ES modules) |
| Testing | Shell wrappers that run `.mjs` tests |
| CI | GitHub Actions |
| Build target | local |

## Scope Boundaries

### In Scope
- Accept a design path entry with no `/` as a file at the repo root.
- Resolve a write target after a `cd` in the same Bash command.
- Tests for both, and doc updates.

### Out of Scope
- The sentinel and artifact in one command. Entries 0000587 and 0000588 cover that.
- Any change to the always-permitted list.

### Deferred
- Nothing deferred.

## Non-Functional Requirements

| NFR | Target | Measurement |
|-----|--------|-------------|
| Security | The hook allows only paths the design lists. | Tests that block an unlisted bare name. |

## Constraints and Assumptions

### Constraints
- The hook exits 0 on an unexpected error.
- The two pack trees stay identical.

### Assumptions
- A `cd` with a plain word argument sets the folder for later commands.

## Scenario Paths

**Happy path:** The design lists `product.yml`. A write to `product.yml` passes.

> The design lists `product.yml` under `## Component Paths`. A write to the root `product.yml` passes. A command `cd plan/current && cat > story-map.md` resolves to `plan/current/story-map.md` and passes.

**First-run path:** Not applicable.

> Not applicable. The hook holds no state.

**Error / sad path:** An unlisted bare name.

> A write to `other.yml`, which the design omits, blocks with exit 2. A `cd` with an unknown argument leaves later targets unchecked, as an unknown target does now.

**Cross-session continuity:** Not applicable.

> Not applicable. Each call reads the design afresh.

## Acceptance Criteria

- [ ] A design that lists `product.yml` lets a write to the root `product.yml` pass.
- [ ] A write to a bare root name that the design omits still blocks.
- [ ] A bare name in a subfolder, such as `plan/x/product.yml`, does not pass through the root entry.
- [ ] A Bash command `cd {dir} && cat > {file}` checks `{dir}/{file}`.
- [ ] A `cd` to a folder outside the design blocks the write that follows.
