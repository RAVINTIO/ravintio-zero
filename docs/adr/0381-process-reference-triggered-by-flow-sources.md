---
title: "ADR 0381: A process reference that the flow sources trigger"
summary: "docs/how-zero-works.md is a governed reference doc. A change to a flow skill or to roadmap-standards.md requires a doc update in the same PR."
status: "proposed"
component: "ravintio-zero"
version: "0.1.0"
---
# ADR-0381 - A process reference that the flow sources trigger

**Skill:** [plan](../../ravintio-zero/skills/ravintio-plan/SKILL.md)
**Feature:** 0000646-how-zero-works
**Component:** ravintio-zero
**File:** `docs/adr/0381-process-reference-triggered-by-flow-sources.md`
**Date:** 2026-12-04

## Context

No doc lists the flow that a person follows. The flow lives in several skills and in `roadmap-standards.md`.

## Decision

`docs/how-zero-works.md` holds two numbered lists and nothing else. Its manifest sets the type `reference`. The `update_when` globs cover these sources under `src/ravintio-zero/`:

- `skills/ravintio-orchestrator/**`
- `skills/ravintio-plan/**`
- `skills/ravintio-implement/**`
- `skills/ravintio-validate-and-accept/**`
- `skills/ravintio-ship/**`
- `skills/ravintio-initiative/**`
- `standards/roadmap-standards.md`

The stack is Markdown, a YAML manifest, and a Bash test. The step adds no dependency.

## Alternatives Considered

| Alternative | Pros | Cons | Why Rejected |
|-------------|------|------|-------------|
| A section in `docs/architecture-overview.md` | No extra file | Mixes explanation with reference | The entry asks for a reference doc |
| Globs over `SKILL.md` files only | Fewer forced edits | Misses flow changes in reference files | Reference files hold flow rules |

## Affected Components

| Component | Impact |
|-----------|--------|
| ravintio-zero | A change to a flow source also edits the reference |

## Consequences

**Positive:**
- A reader learns the flow from one page.

**Negative:**
- A change that leaves the flow alone still needs a doc edit.

**Risks:**
- An author makes an empty edit to pass the ship check.

## Related ADRs

- ADR-0378 - depends-on
- ADR-0380 - depends-on

## Supersedes

- None
