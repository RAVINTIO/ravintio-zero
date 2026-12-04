---
title: "ADR 0378: Doc manifests and the docs check"
summary: "Each file in docs/ has a manifest in a strict YAML subset, and one rule module checks it."
status: "proposed"
component: "ravintio-zero"
version: "0.1.0"
---
# ADR-0378 - Doc manifests and the docs check

**Skill:** [plan](../../ravintio-zero/skills/ravintio-plan/SKILL.md)
**Feature:** 0000644-governed-living-docs
**Component:** ravintio-zero
**File:** `docs/adr/0378-doc-manifests-and-docs-check.md`
**Date:** 2026-12-04

## Context

Nothing limits what a file in `docs/` holds. The pack has no dependency except Node.js.

## Decision

- A manifest sits at `docs/manifest/{path under docs}.yml`. `docs/manifest/adr.yml` governs the whole `docs/adr/` folder.
- A manifest uses a strict YAML subset: scalar keys, lists of strings, and the `limits` map. `hooks/enforcement/docs-rules.mjs` parses it and holds every content rule.
- A repo turns the rules on with `docs/manifest/manifest.schema.json`.
- The rules skip frontmatter, fenced code, HTML comments, code spans, link targets, and link text that points into `adr/`.
- A `decision record` manifest turns the content rules off.
- A `mode: starter` manifest turns breaches into warnings.

## Alternatives Considered

| Alternative | Pros | Cons | Why Rejected |
|-------------|------|------|-------------|
| A YAML package | Full syntax | A new dependency in every consumer | The chart chose no package |
| JSON manifests | No parser | Harder to read and edit | The backlog entry names `.yml` |
| Fail consumers at once | Strict from day one | Every upgrade breaks consumer CI | Starter mode lets the owner rewrite first |

## Affected Components

| Component | Impact |
|-----------|--------|
| ravintio-zero | New rule module, script, and manifests |

## Consequences

**Positive:**
- A doc outside its scope fails at commit and in CI.

**Negative:**
- An author can hide a history marker in a code span.

**Risks:**
- The passive voice pattern can misread a sentence.

## Related ADRs

- ADR-0380 - related-to
