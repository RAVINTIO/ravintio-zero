---
title: "Security Report - Prose check friction"
summary: "Security findings for the shared prose rules and the added text."
status: "active"
version: "0.1.0"
---
# Security Report - Prose check friction

**Feature:** 0000896-prose-check-friction
**Overall risk rating:** low

## Findings

| Finding | Location | Severity | Mitigation |
|---------|----------|----------|-----------|
| The passive patterns run on repo text. A pattern with nested repeats could stall on long input. | `src/ravintio-zero/hooks/enforcement/prose-rules.mjs`, `PASSIVE` | Low | Each pattern uses single, bounded repeats and no nested group. The old patterns had the same shape. |
| `docs-rules.mjs` now imports `prose-rules.mjs`. A missing file stops `gate-write.mjs` at load. | `src/ravintio-zero/hooks/enforcement/docs-rules.mjs:8` | Low | Setup copies the whole `hooks/enforcement/` folder. A suite loads both from the installed copy. The load failure blocks, so the guard fails closed. |
| No guard passes more than before. | `prose-rules.mjs`, `docs-rules.mjs` | none | Each profile keeps its old pattern. The prose check still rejects a passive `Decision applied` line. |

## Credential handling

The step adds no secret, no environment read, and no network call.

## Path traversal and injection

The step adds no file read built from input.

## Dependency risk

The step adds no dependency.

## Top actions before production

None.
