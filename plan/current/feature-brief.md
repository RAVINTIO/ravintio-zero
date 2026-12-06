---
title: "Feature Brief - Ship fails a weakened doc manifest"
summary: "Ship fails or reports a branch that weakens a doc manifest of the base."
status: "approved"
version: "0.1.0"
---
# Feature Brief - Ship fails a weakened doc manifest

**Feature ID:** 0000750-ship-fails-weakened-manifest

## Business goal

An agent can edit a manifest on its own branch to pass the docs checks. Today only the PR review sees the edit. Ship must fail or report it. Source: backlog entry 0000725.

## Features

| Feature | User story | Priority | Wave |
|---------|------------|----------|------|
| starter-mode-fails | As a reviewer, I get a ship failure when a branch adds `mode: starter` to a base manifest, so that no doc rule turns into a warning | must-have | 1 |
| weakening-report | As a reviewer, I get one ship line for each removed `update_when` glob and raised limit, so that I can judge each one | must-have | 1 |

## Scope boundaries

- In: `docs-check.mjs ship`, the ship skill rule, living docs, and tests.
- Out: `docs-check.mjs check`, the write hook, and changes to `sections`, `out_of_scope`, `type`, or `scope`.
- Deferred: nothing.

## Acceptance criteria

- [ ] A branch that adds `mode: starter` to a manifest of the base fails ship.
- [ ] A branch that adds a manifest in starter mode through `init` passes.
- [ ] Ship prints one line for each removed `update_when` glob.
- [ ] Ship prints one line for each raised limit.
