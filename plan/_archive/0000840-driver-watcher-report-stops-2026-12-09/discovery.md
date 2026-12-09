---
title: "Discovery - 0000840-driver-watcher-report-stops"
summary: "Raw discovery-pass findings: what the orchestrator knew before coaching began."
---
# Discovery - 0000840-driver-watcher-report-stops

> Created at the start of discovery (P0), before the first coaching question, in every adoption mode.
> Raw findings only. Decisions belong in `design.md`, the Q&A audit trail in `build-log.md`.
> Unreadable signal: say so, and coaching proceeds.

## Header (all modes)

| Field | Value |
|-------|-------|
| Adoption mode detected | `standard-iterative` |
| Detection signal | `plan/_archive/` holds prior runs and `src/` holds source. This is the only signal, so the mode is assumed. |
| Git pre-flight | `feat/0000840-driver-watcher-report-stops`, cut by the driver from the initiative branch. The pre-flight question is skipped in an initiative step. |
| Skills inbox | empty |
| Track | full |

## Mode Findings

### Standard Iterative

- Current version (`docs/about.md`): `0.209.0`. The step bump is minor, so the plan version is `0.210.0`.
- Prior features (`plan/_archive/`): the latest are 0000751 to 0000753 from 2026-12-06. Feature 0000737 built `step-stops.mjs`.
- Constraining ADRs: the ADR counter holds 0395.
- Component map: one component, `ravintio-zero`. The pack holds two identical trees, `src/ravintio-zero/` and `ravintio-zero/`.
- Repo instructions (`ravintio-overrides/instructions/`): four files. They cover local git only, subagent decomposition, ship push and PR, and the standing setup refresh approval.
- Backlog entries: 0000841 (group), 0000794, 0000798, 0000818, 0000823, 0000824, 0000825, 0000826, 0000837, 0000838.
- Files in scope: `initiative-status.mjs`, `initiative-watch.mjs`, `initiative-run.mjs`, `step-stops.mjs`, `pipeline-wait.mjs`, `shared-files.mjs`, `initiative-pause.mjs`, and the roadmap standards and ship skill text.
- Decisions rows: one row names step 21 (0000823). It sets a human stop before any file joins `shared-files.mjs`.
- Queue: `plan/.initiative-queue/` is absent.
- Baseline run: started 2026-12-06T15:49:00Z in a clean clone, output at `/tmp/step21-baseline/out.txt`.
