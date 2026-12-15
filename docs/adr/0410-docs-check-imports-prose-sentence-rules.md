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

`docs-rules.mjs` and `prose-rules.mjs` each split sentences and find passive voice with separate code. A doc can pass one check and fail the other. The passive patterns differ in the verb forms and the participle lists. The sentence splitters also differ.

## Decision

`prose-rules.mjs` exports three functions, and `docs-rules.mjs` imports them.

- `splitSentences` splits text into sentences.
- `overLimit` checks a sentence against a word limit.
- `passiveIn` finds passive voice.

The passive function builds its pattern from a profile. The profile `standard` holds what the prose check matched before. The profile `extended` holds what the docs check matched before. Neither check gets stricter or weaker. The docs check passes its own limit of 20 words for an ordered list item. Both modules install in `hooks/enforcement/`, so the import needs no new install entry.

## Alternatives Considered

| Alternative | Pros | Cons | Why Rejected |
|-------------|------|------|-------------|
| A third shared module | Neither rules file depends on the other | A new file in each install list and test list | The two files already install together |
| Keep two copies and add a parity test | No code change | The copies drift again | The parity test carries the cost forever |
| Use one union pattern | One profile | The prose check finds 161 files with new breaches, so a baseline count rises | The chart row bars a rising count |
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
- The two profiles still differ, so a form such as "has been written" fails the docs check only.
- `gate-write.mjs` now fails to load if `prose-rules.mjs` is absent.

**Risks:**
- A later edit to one profile makes the checks drift again. The fixture suite pins the forms that differ.

## Related ADRs

- ADR-0288 - extends: the shared prose rules module

## Supersedes

- None.

## Superseded By

- None.
