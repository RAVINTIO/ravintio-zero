---
title: "Security Report - 0000884-adr-renumber-covers-every-reference"
summary: "Security review of the renumber script and the queue change."
status: "active"
version: "0.1.0"
---
# Security Report - 0000884-adr-renumber-covers-every-reference

**Feature:** 0000884-adr-renumber-covers-every-reference
**Overall risk rating:** low

## Findings

| Finding | Location | Severity | Mitigation |
|---------|----------|----------|------------|
| A file name in the PR reaches `git mv` | `src/ravintio-zero/scripts/id-collisions.mjs`, the ADR and backlog loops | Low | Every git call uses an argument array and `--literal-pathspecs`. The change keeps that and adds a `try` around `git mv`. |
| The new id pattern is built from file names | `id-collisions.mjs`, `numRef` and `missRe` | Low | The pattern holds only digits that match `\d{4,7}` from the file name pattern. No other text enters a regular expression. |
| The unresolved reason holds git output | `id-collisions.mjs` `unresolved` items, `merge-queue.mjs` `Stop` message | Low | The text comes from git on the repo. It holds file paths and no secrets. |
| The module rewrites Markdown lines only | `id-collisions.mjs`, `changed` filter | Low | The change keeps the `.md` filter, so source files never change. |

## Credential handling

The change reads and writes no credential.

## Path traversal

Paths come from `git diff --name-only`, and the code matches them against fixed patterns before use. The change adds no path built from input.

## Dependency risk

None. The change adds no dependency.

## Data exposure

The new lines name files and ids that the PR already holds.

## Risk register cross-check

| Risk | Status |
|------|--------|
| R-001 spaced rewrite changes a different number | Mitigated. The rewrite stays on added Markdown lines. |
| R-002 queue stops on an unresolved collision | Accepted. The stop names the collision. |
| R-003 skip hides a collision | Mitigated. The skip needs the PR file absent from the index, and a suite pins the present case. |
| R-004 trees differ | Mitigated. `sync-installed.mjs --check` passes. |
| R-005 trace goes stale | Mitigated. `process-trace.mjs check` passes. |

## Top actions before production

None.
