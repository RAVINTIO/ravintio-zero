---
title: "ADR 0376: Hand-made trust record and a copied sign-in in a temp CODEX_HOME"
summary: "The test reaches the trusted state with a trust record the person makes once, and it copies the sign-in into a temp CODEX_HOME."
status: "proposed"
component: "ravintio-zero"
version: "0.1.0"
---
# ADR-0376 - Hand-made trust record and a copied sign-in in a temp CODEX_HOME

**Skill:** [plan](../../ravintio-zero/skills/ravintio-plan/SKILL.md)
**Feature:** 0000640-codex-end-to-end-test
**Component:** ravintio-zero
**File:** `docs/adr/0376-codex-e2e-trust-record-and-auth-copy.md`
**Date:** 2026-11-30

## Context

Codex 0.163.0 skips project hooks until a person trusts them. The flag `--dangerously-bypass-hook-trust` skips that check, so a test that uses it proves nothing about trust. The test also must not write trust settings into the person's Codex home. A run needs a sign-in for model calls.

## Decision

The person creates a trust record once, in a hand-run Codex session in the fixed workspace path. The script appends that file to the `config.toml` of a temp `CODEX_HOME`. It copies `auth.json` into the temp folder with mode 600 and deletes it on exit. With no record, the script checks the untrusted state. The script compares checksums of the person's Codex home before and after the run.

## Alternatives Considered

| Alternative | Pros | Cons | Why Rejected |
|-------------|------|------|-------------|
| `--dangerously-bypass-hook-trust` | No hand step | Skips the thing under test | The entry forbids it |
| Write trust into the person's Codex home | Runs `codex` as is | Changes the person's settings | The entry forbids it |
| Test the untrusted state only | No hand step | Never proves the block | Kept as the fallback state |

## Affected Components

| Component | Impact |
|-----------|--------|
| ravintio-zero | The script holds the trust and sign-in handling |

## Consequences

**Positive:**
- The trusted state proves the block with Codex's own trust check.
- The person's Codex home stays unchanged.

**Negative:**
- A person makes the trust record once, and again after a Codex format change.
- A copy of `auth.json` exists in a temp folder during a run.

**Risks:**
- A killed process leaves the copy behind. A trap on exit and on stop signals deletes it, and mode 600 limits who reads it.

## Related ADRs

- ADR-0375 - related-to
- ADR-0221 - depends-on

## Supersedes

- None.
