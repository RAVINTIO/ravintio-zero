---
title: "Scope - Guard advice and hook false positives"
summary: "Defines explicit boundaries of what is in scope and out of scope."
status: "active"
version: "0.1.0"
---
# Scope - Guard advice and hook false positives

**Skill:** [plan](../../ravintio-zero/skills/ravintio-plan/SKILL.md)
**Feature:** 0000886-guard-advice-and-hook-false-positives
**Version:** 0.221.0

> All three sections must be present. If "Deferred" is empty, state "Nothing deferred."

## In Scope

- Narrow rule `rm-shell-guards` in `roadmap-standards.md`.
- A helper `scratch-repo.sh` in `ravintio-zero/tests/helpers/`, named in the dispatch standard.
- Start action 4 names a `$TMPDIR` folder for the baseline output.
- `block-forced-add` skips quoted text in a `gh pr` or `gh issue` call.
- A suite for each change, in both test trees.

## Out of Scope

- A `gate-write` allowance for `RAVINTIO_STEP_TMP` before a design exists.
- Any change to how the guard treats `sh -c`, `eval`, or a real add segment.
- A helper that adds files to the real repo.

## Deferred

Nothing deferred.
