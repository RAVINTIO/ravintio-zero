---
title: "ADR 409: The forced-add guard skips inert quotes in gh pr and gh issue calls"
summary: "block-forced-add removes inert quoted text from a gh pr or gh issue segment, and a scratch repo helper gives units a supported fixture route."
status: "proposed"
component: "ravintio-zero"
version: "0.1.0"
---
# ADR-0409 - The forced-add guard skips inert quotes in gh pr and gh issue calls

**Skill:** [plan](../../ravintio-zero/skills/ravintio-plan/SKILL.md)
**Feature:** 0000886-guard-advice-and-hook-false-positives
**Component:** ravintio-zero
**File:** `docs/adr/0409-forced-add-guard-skips-inert-quotes-in-gh-calls.md`
**Date:** 2026-12-15

## Context

A `gh pr create` call blocked because its quoted title held the words `git add` and its body path was a variable (0000683). Four dispatched units also lost probes because each built a scratch repo with a variable in an add command (0000779).

The chart row for step 10 says to keep `block-forced-add` and `gate-write` as strict as today. It allows advice text and a fixture helper in the suite scratch folder. It still blocks `sh -c` and `eval`.

## Decision

`block-forced-add.mjs` removes each inert quoted span from a segment that starts with `gh pr` or `gh issue`. A span is inert when it holds no `$(` and no backtick. No other first word gets the skip. Every other check runs on the rest of the segment.

`ravintio-zero/tests/helpers/scratch-repo.sh` builds a scratch repo with literal file names under an allowed scratch root. It refuses any other target and passes no force flag. The dispatch standard names it.

`gate-write` stays unchanged. Start action 4 moves the baseline output to a `mktemp -d` folder in `$TMPDIR`.

## Alternatives Considered

| Alternative | Pros | Cons | Why Rejected |
|-------------|------|------|-------------|
| Skip quoted text for every command that is not `git` | Fixes more false positives. | `sh -c`, `eval`, and `xargs` run quoted text as a command. | It widens the guard. |
| Allow `RAVINTIO_STEP_TMP` in `gate-write` before a design | The baseline output keeps its folder. | It widens a fail-closed hook. | The chart row forbids it. |
| Tell units to put the scratch repo command in a script | No hook change. | A script is a way round a guard. | It repeats the problem of entry 0000766. |

## Affected Components

| Component | Impact |
|-----------|--------|
| ravintio-zero | One hook, one helper, and three text rules change. |

## Consequences

**Positive:**
- A PR title that names `git add` no longer blocks the call.
- A unit builds a scratch repo with no probe lost to the guard.

**Negative:**
- A quoted title that holds `;` or `&&` still splits into segments and can block.
- The hook gains a quote scanner that a future edit must keep strict.

**Risks:**
- A form that the scanner misreads passes the guard. REQ-006 to REQ-009 pin the known forms.

## Related ADRs

- ADR-0398 - related-to (`gate-write` keeps steps in their worktree)

## Supersedes

- None.

## Superseded By

- None.
