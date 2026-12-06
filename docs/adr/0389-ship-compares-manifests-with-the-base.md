---
title: "ADR 0389: Ship compares doc manifests with the base"
summary: "Ship fails starter mode on a base manifest and reports removed globs and raised limits."
status: "proposed"
component: "ravintio-zero"
version: "0.1.0"
---
# ADR-0389 - Ship compares doc manifests with the base

**Skill:** [plan](../../ravintio-zero/skills/ravintio-plan/SKILL.md)
**Feature:** 0000750-ship-fails-weakened-manifest
**Component:** ravintio-zero
**File:** `docs/adr/0389-ship-compares-manifests-with-the-base.md`
**Date:** 2026-12-06

## Context

A branch can edit a manifest to pass the docs checks. Only the PR review sees the edit.

## Decision

- `docs-check.mjs ship` reads each changed manifest at the merge base and at `HEAD`.
- A base manifest that gains `mode: starter` fails ship. So does a changed manifest that is invalid at `HEAD`.
- A removed `update_when` glob and a raised limit each print one `weakened:` line. Neither fails ship.
- The ship skill copies each such line into the PR body.

## Alternatives Considered

| Alternative | Pros | Cons | Why Rejected |
|-------------|------|------|-------------|
| Fail every weakening | No judgement left to a reader | Stops a true limit raise or a moved path | A run has no way to approve one |
| Compare the working tree | Matches the other manifest reads | An uncommitted edit hides a commit | The PR holds commits |

## Affected Components

| Component | Impact |
|-----------|--------|
| ravintio-zero | Ship compares manifests and the ship skill gains one sentence |

## Consequences

**Positive:**
- A branch cannot turn a doc rule into a warning without a ship failure.

**Negative:**
- A reviewer must still judge each removed glob and raised limit.

**Risks:**
- A renamed doc gets a new manifest, which may start in starter mode.

## Related ADRs

- ADR-0380 - extends
