---
title: "ADR 0410: Docs check imports the prose sentence rules"
summary: "docs-rules.mjs imports one sentence-length function and one passive function from prose-rules.mjs, so both checks agree."
status: "proposed"
component: "ravintio-zero"
version: "0.1.0"
---
# ADR-0410 - Docs check imports the prose sentence rules

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000896-prose-check-friction
**Component:** ravintio-zero
**File:** `docs/adr/0410-docs-check-imports-prose-sentence-rules.md`
**Date:** 2026-12-15T19:22:55Z

## Context

`docs-rules.mjs` and `prose-rules.mjs` each split sentences and find passive voice with separate code. A doc can pass one check and fail the other. The patterns differ in the verb forms, the participle lists, and the sentence splitter.

## Decision

`prose-rules.mjs` exports one function for sentence splitting, one for word count against a limit, and one for passive voice. `docs-rules.mjs` imports them. The passive pattern takes the union of both old patterns, so neither check passes a sentence that it blocks today. The docs check passes its own limit of 20 words for an ordered list item. Both modules install in `hooks/enforcement/`, so the import needs no new install entry.

## Alternatives Considered

| Alternative | Pros | Cons | Why Rejected |
|-------------|------|------|-------------|
| A third shared module | Neither rules file depends on the other | A new file in each install list and test list | The two files already install together |
| Keep two copies and add a parity test | No code change | The copies drift again | The parity test carries the cost forever |
| Use the pattern of one check only | Smaller change | One check gets weaker | The chart row bars any weaker rule |

## Affected Components

| Component | Impact |
|-----------|--------|
| ravintio-zero | `docs-rules.mjs` gains an import. `gate-write.mjs` loads `prose-rules.mjs` through it. |

## Consequences

**Positive:**
- The docs check and the prose check agree on sentence length and passive voice.
- One place holds each rule.

**Negative:**
- The union pattern can find breaches that one check missed before.
- `gate-write.mjs` now fails to load if `prose-rules.mjs` is absent.

**Risks:**
- A prose baseline count rises. P2 measures the repo before it commits.

## Related ADRs

- ADR-0288 - extends: the shared prose rules module

## Supersedes

- None.

## Superseded By

- None.
