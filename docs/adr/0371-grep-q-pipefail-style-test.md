---
title: "ADR 0371: Style test for grep -q under pipefail"
summary: "A style test fails on a pipe into grep -q in a suite that sets pipefail, and the suites read all pipe input."
status: "proposed"
component: "ravintio-zero"
version: "0.1.0"
feature: "0000639-grep-q-pipefail-check"
---
# ADR-0371 - Style test for grep -q under pipefail

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000639-grep-q-pipefail-check
**Component:** ravintio-zero
**File:** `docs/adr/0371-grep-q-pipefail-style-test.md`.
**Date:** 2026-11-30

## Context

`grep -q` exits at its first match. Under `set -o pipefail`, the writer in `printf ... | grep -q ...` can then end on SIGPIPE, and the pipeline reports failure. This made the old-name guard fail at random in 0000561. A scan finds 122 such pipes in 64 files under `tests/`.

## Decision

A style test scans every `*.sh` file under `tests/` that sets `pipefail`. It fails on a pipe into `grep` with a quiet option, unless a reviewed row in the test lists the line with a reason. The suites drop `q` and send the output of `grep` to `/dev/null`, so `grep` reads all its input. A reviewed row keys on the file and the line text, and a row with no matching line fails the test.

## Alternatives Considered

| Alternative | Pros | Cons | Why Rejected |
|-------------|------|------|-------------|
| Fix only the suites that flake | Small change | The next suite repeats the defect | The entry asks for a guard |
| Match in Bash with `[[ ... == *x* ]]` | No pipe | Each hit needs a hand edit and loses regex flags | A redirect keeps each flag |
| Drop `pipefail` from the suites | No SIGPIPE failures | Hides real pipe failures | It weakens every suite |

## Affected Components

| Component | Impact |
|-----------|--------|
| ravintio-zero | 64 test files change, and one style test is new. |

## Consequences

**Positive:**
- A new hit fails the suite at once.
- A suite gives the same result in a solo run and a full run.

**Negative:**
- Each converted line reads more input than before.

**Risks:**
- A converted line changes an assertion. The solo runs and CI show it.

## Related ADRs

- None.

## Supersedes

- None.

## Superseded By

- None.
