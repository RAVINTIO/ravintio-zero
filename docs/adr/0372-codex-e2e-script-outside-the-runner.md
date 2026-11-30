---
title: "ADR 0372: The Codex end-to-end script sits outside the runner glob"
summary: "The script lives in tests/e2e/ so run-tests.sh and CI never find it, and a CI suite guards that."
status: "proposed"
component: "ravintio-zero"
version: "0.1.0"
---
# ADR-0372 - The Codex end-to-end script sits outside the runner glob

**Skill:** [plan](../../ravintio-zero/skills/ravintio-plan/SKILL.md)
**Feature:** 0000640-codex-end-to-end-test
**Component:** ravintio-zero
**File:** `docs/adr/0372-codex-e2e-script-outside-the-runner.md`
**Date:** 2026-11-30

## Context

The script makes model calls on the person's OpenAI account. `run-tests.sh` runs every `test-*.sh` in the top of the tests folder, and CI runs that runner. The backlog entry says the test stays out of CI unless the human approves the cost.

## Decision

Place the script at `tests/e2e/test-codex-setup.sh` in both test trees. The runner glob does not reach a subfolder. A CI suite checks that no workflow or runner names the script.

## Alternatives Considered

| Alternative | Pros | Cons | Why Rejected |
|-------------|------|------|-------------|
| Top-level `test-*.sh` with an opt-in env var | One folder | A mistake in the guard makes CI spend money | A skip guard fails open |
| A script outside `tests/` | Clear separation | The pack has no other home for on-demand checks | The entry names `tests/e2e/` |

## Affected Components

| Component | Impact |
|-----------|--------|
| ravintio-zero | Gains one script and one guard suite |

## Consequences

**Positive:**
- CI cannot run the script by accident.
- The folder name tells a reader the test is not a unit test.

**Negative:**
- The runner never runs the script, so a maintainer must remember to run it.

**Risks:**
- A later runner change that recurses into subfolders would run it. The guard suite fails in that case.

## Related ADRs

- ADR-0373 - related-to

## Supersedes

- None.
