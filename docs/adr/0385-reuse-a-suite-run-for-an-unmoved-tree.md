---
title: "ADR 0385: Reuse a suite run for an unmoved tree"
summary: "P3 reuses the P2 full suite run when a script confirms that the tested tree has not moved."
status: "proposed"
component: "ravintio-zero"
version: "0.1.0"
---
# ADR-0385 - Reuse a suite run for an unmoved tree

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000747-ship-order-and-suite-reuse
**Component:** ravintio-zero
**File:** `docs/adr/0385-reuse-a-suite-run-for-an-unmoved-tree.md`
**Date:** 2026-12-05

## Context

A step runs the full suite for its baseline, in P2, and in P3. Each run takes about 30 minutes. P3 often tests the same tree that P2 tested.

## Decision

P2 runs the full suite in a clean clone. The clone script records the commit, the command, and the exit code. P3 reuses that output only if `suite-reuse.mjs` exits 0. The script compares the working tree with the commit and skips `plan/current/`. Any doubt exits 1.

## Alternatives Considered

| Alternative | Pros | Cons | Why Rejected |
|-------------|------|------|-------------|
| The agent compares commits by hand | No new script | No test can check the judgement | A script fails closed and has tests |
| Compare the whole tree | Strictest match | The build log moves the tree after every run | Reuse would never happen |
| Drop the P3 run and trust CI | Saves the most time | P3 would accept work with no local result | Weakens the P3 gate |

## Affected Components

| Component | Impact |
|-----------|--------|
| ravintio-zero | One new script, two new output lines, and changed P2 and P3 rules |

## Consequences

**Positive:**
- A step saves one full suite run when the tree has not moved.

**Negative:**
- P2 must commit before its suite run.

**Risks:**
- A suite that reads `plan/current/` could give a stale result. CI runs the full suite on the pull request head.

## Related ADRs

- ADR-0365 - extends: the check reads the command from `baseline-command.mjs`

## Supersedes

- none

## Superseded By

- none
