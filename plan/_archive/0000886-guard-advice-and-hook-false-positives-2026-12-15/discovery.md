---
title: "Discovery - 0000886-guard-advice-and-hook-false-positives"
summary: "Raw discovery-pass findings: what the orchestrator knew before coaching began."
---
# Discovery - 0000886-guard-advice-and-hook-false-positives

> Created at the start of discovery (P0), before the first coaching question, in every adoption mode.
> Raw findings only. Decisions belong in `design.md`, the Q&A audit trail in `build-log.md`.
> Unreadable signal: say so, and coaching proceeds.

## Header (all modes)

| Field | Value |
|-------|-------|
| Adoption mode detected | `standard-iterative` |
| Detection signal | `plan/_archive/` holds prior runs and `src/` holds source |
| Git pre-flight | `feat/0000886-guard-advice-and-hook-false-positives`, cut by the driver from the initiative branch |
| Skills inbox | empty |
| Track | `full` |

## Mode Findings

### Standard Iterative

- Current version (`docs/about.md`): `0.220.0`
- Prior features (`plan/_archive/`): the latest is 0000884 (ADR renumber covers every reference).
- Constraining ADRs: ADR-0398 (`gate-write` keeps steps in their worktree).
- Component / data-ownership map: one component, `ravintio-zero`, with the source in `src/ravintio-zero/` mirrored to `ravintio-zero/`.

## Step findings

- Entry 0000766: rule `rm-shell-guards` in `roadmap-standards.md` ends "Put such a command in a script instead". It can read as a way round a guard.
- Entry 0000779: no fixture helper for a scratch repo exists in `ravintio-zero/tests/helpers/`. The dispatch template does not name one.
- Entry 0000682: `gate-write` allows `/tmp` and `RAVINTIO_STEP_TMP` only as step-session refusals. A target inside the worktree, such as `.t/baseline.out`, needs a design first. Start action 4 already says to save the output outside the repo.
- Entry 0000683: `block-forced-add.mjs` reads the words of each segment. A `gh pr create` call with `git add` in a quoted title and a variable in `--body-file` gives subcommand `add` and blocks.
- Decision row for step 10: keep `block-forced-add` and `gate-write` as strict as today. Add advice text and a fixture helper scoped to the suite scratch folder. Still block `sh -c` and `eval`.
- Baseline run: started in a clean clone at 2026-12-15T13:00:20Z. Output in `/tmp/claude-zero-s10-yMnWEp/baseline.out`.
