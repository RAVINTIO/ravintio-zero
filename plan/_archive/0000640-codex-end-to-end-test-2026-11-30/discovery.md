---
title: "Discovery - 0000640-codex-end-to-end-test"
summary: "Raw discovery-pass findings: what the orchestrator knew before coaching began."
---
# Discovery - 0000640-codex-end-to-end-test

> Created at the start of discovery (P0), before the first coaching question, in every adoption mode.
> Raw findings only. Decisions belong in `design.md`, the Q&A audit trail in `build-log.md`.
> Unreadable signal: say so, and coaching proceeds.

## Header (all modes)

| Field | Value |
|-------|-------|
| Adoption mode detected | `standard-iterative` |
| Detection signal | `Source in src/ beside a plan/_archive/ with 213 entries` |
| Git pre-flight | `Branch feat/0000640-codex-end-to-end-test in worktree step-27, cut from initiative/0000613-full-backlog at 799206f8. Clean.` |
| Skills inbox | `empty` |
| Track | `full` |

## Mode Findings

### Standard Iterative

- Current version (`docs/about.md`): `0.182.0`
- Prior features (`plan/_archive/`): 213 entries. The newest is 0000659-activate-waits-for-first-check (2026-11-30). The Codex target came from 0000207-codex-support and 0000357-guard-gaps-closed.
- Constraining ADRs (unless superseded): ADR-0221 wires only hooks with a confirmed Codex contract. ADR-0256 makes the forced-add guard block what it cannot read.
- Component and data-ownership map (`docs/`): one component, `ravintio-zero`, a component pack. It owns no data store. The pack source lives in `src/ravintio-zero/` and mirrors to `ravintio-zero/`. Both test trees hold every test.

## Step findings

- Initiative step: 27 of initiative 0000613. Backlog entry: 0000221. Bump: minor, so the planned version is 0.183.0.
- Installed `codex`: 0.163.0 at `/opt/homebrew/bin/codex`. `codex exec` has `--ephemeral`, `--ignore-user-config`, `--json`, and `--dangerously-bypass-hook-trust`. The test must not use the last flag.
- Codex stores hook trust as `[hooks.state."{key}"]` tables with a `trusted_hash` in `$CODEX_HOME/config.toml`.
- `setup.sh codex` prints that Codex skips the project hooks until a person trusts them with `/hooks`.
- `ravintio-zero/tests/` has no `e2e/` folder. `run-tests.sh` finds `test-*.sh` in the top folder only.
- Chart decision for step 27: the step waits at P3 for the human to create the trust record and approve the model calls.
- Chart P1 skips: no skip for step 27.
