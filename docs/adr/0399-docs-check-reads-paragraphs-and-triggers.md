---
title: "ADR 399: The docs check reads paragraph length, history words, and trigger reasons"
summary: "The manifest gains an optional paragraph limit and a no-trigger reason, and the check flags more history words."
status: "accepted"
component: "ravintio-zero"
version: "0.1.0"
---
# ADR-0399 - The docs check reads paragraph length, history words, and trigger reasons

**Feature:** 0000842-docs-current-guards-cover-writes
**Component:** ravintio-zero
**File:** `docs/adr/0399-docs-check-reads-paragraphs-and-triggers.md`
**Date:** 2026-12-09

## Context

Steps add sentences to `docs/architecture-overview.md` and seldom rewrite a section. Paragraphs run to several hundred words and some lines describe history. Four manifests hold `update_when: []`, so no branch is ever asked to update those docs.

## Decision

The manifest schema gains `limits.paragraph_words` and `no_trigger_reason`, both optional. `docs-check.mjs check` fails a paragraph over the limit. It fails an empty `update_when` with no reason, and it fails a non-empty `update_when` that also holds a reason. The change-word rule adds `used to`, `formerly`, `anymore`, and `once` as a past-time word. A manifest with neither new key behaves as before.

## Alternatives Considered

| Alternative | Pros | Cons | Why Rejected |
|-------------|------|------|-------------|
| A required `paragraph_words` for every manifest | Same limit for every doc | Breaks each doc that has a long paragraph today | The overview is the one doc that needs it now. |
| Flag every `once` | Simple rule | Flags `once the file exists` | The condition form is correct prose. |
| A script that guesses triggers | No manual list | Hides which docs a change affects | Each doc owner knows its triggers. |

## Affected Components

| Component | Impact |
|-----------|--------|
| ravintio-zero | `docs-rules.mjs`, the schema, the manifest README, the manifests, and their suites change. |

## Consequences

**Positive:**
- A doc cannot grow by addition without a check noticing.
- Every manifest states its triggers or its reason.

**Negative:**
- A contributor must set a reason when a doc has no trigger.
- The `once` rule has false positives that a rewrite fixes.

**Risks:**
- A consumer repo with its own manifests meets the new empty-trigger failure. The manifest README documents the field.

## Related ADRs

- ADR-0378 - extends (the docs check)
- ADR-0380 - extends (the manifest schema)

## Supersedes

- None.

## Superseded By

- None.
