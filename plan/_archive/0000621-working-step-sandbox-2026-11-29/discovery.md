---
title: "Discovery - 0000621-working-step-sandbox"
summary: "Raw discovery-pass findings: what the orchestrator knew before coaching began."
---
# Discovery - 0000621-working-step-sandbox

> Created at the start of discovery (P0), before the first coaching question, in every adoption mode.
> Raw findings only. Decisions belong in `design.md`, the Q&A audit trail in `build-log.md`.
> Unreadable signal: say so, and coaching proceeds.

## Header (all modes)

| Field | Value |
|-------|-------|
| Adoption mode detected | `standard-iterative` |
| Detection signal | `plan/_archive/` holds prior runs and `src/ravintio-zero/` holds the source beside it |
| Git pre-flight | `feat/0000621-working-step-sandbox`, cut by the driver from `initiative/0000613-full-backlog`. Initiative step, so no human confirmation applies. |
| Skills inbox | empty |
| Track | `full` |

## Mode Findings

### Standard Iterative

- Current version (`docs/about.md`): `0.155.0`
- Prior features (`plan/_archive/`): `0000614-step-temp-variable` (2026-11-29, step scratch uses `RAVINTIO_STEP_TMP`), `0000617-build-log-marker-order`, `0000626-background-suite-timeout`
- Constraining ADRs: ADR-0352 (private step temp folder, revised 2026-11-26 to drop the sandbox and 2026-11-29 for `RAVINTIO_STEP_TMP`), ADR-0326, ADR-0340
- Component and data ownership: one component, `ravintio-zero`. It owns the driver `ravintio-zero/scripts/initiative-run.mjs` and its tests. No data store.

## Step facts

- Entry: `0000611-working-step-sandbox`. Chart row: step 8, bump `minor`, lane `driver`, after step 1.
- Step 1 (0000614) merged. Its `RAVINTIO_STEP_TMP` is the temp folder that the entry needs.
- Commit `e617774b` added `sandboxSettings()` to the driver. Commit `bf8000bc` (PR #256) removed it, with the `--settings` argument and the `writeDirs` option.
- The driver spawns `claude -p` in `runStep` of `ravintio-zero/scripts/initiative-run.mjs`. It passes `--permission-mode auto` and no `--settings`.
- Installed Claude Code: `2.1.332`.
- Failures that the sandbox caused in steps 36 and 37: `git push` over SSH denied, `mktemp -d` denied, suites committed fixtures after an empty workspace path.
- `## Decisions` rows for step 8: if the live probe fails, ship the sandbox behind `RAVINTIO_STEP_SANDBOX=1`, off by default. If the probe needs a real push, push `probe/{feature-id}` and delete it in the same run.
- The queue holds no item that names step 8.
- Baseline suite started in a clean clone at 2026-11-29T10:47:30Z. The Decisions rows list three known baseline failures.
- Repo instructions: four files in `ravintio-overrides/instructions/` (local git only, subagent decomposition, ship push and PR, standing setup refresh approval).
