---
title: "Discovery - 0000614-step-temp-variable"
summary: "Raw discovery-pass findings: what the orchestrator knew before coaching began."
---
# Discovery - 0000614-step-temp-variable

## Header (all modes)

| Field | Value |
|-------|-------|
| Adoption mode detected | `standard-iterative` |
| Detection signal | Source in `src/` beside an archive in `plan/_archive/` |
| Git pre-flight | Branch `feat/0000614-step-temp-variable`, cut by the driver from `initiative/0000613-full-backlog`. Pre-flight questions do not apply to an initiative step. |
| Skills inbox | empty |
| Track | full |

## Mode Findings

### Standard Iterative

- Current version (`product.yml`): `0.152.0`. The step bump is `minor`, so the plan version is `0.153.0`. The merge queue sets the released version.
- Prior features (`plan/_archive/`): the latest related feature is 0000583-step-temp-cleanup-after-merge (ADR-0352), which created the `{worktree}/.t` folder.
- Constraining ADRs: ADR-0352 (step sessions use a private temp folder). This step adds a revision to it.
- Component map: one component, `ravintio-zero`. Source of truth is `src/ravintio-zero/`. Each edit mirrors to `ravintio-zero/`.
- Backlog entry: 0000608 (Step scratch uses RAVINTIO_STEP_TMP).
- Queue items for step 1: none (`plan/.initiative-queue/` does not exist).
- Repo instructions (`ravintio-overrides/instructions/`): custom-001 local git only, custom-002 prefer subagent decomposition, custom-004 ship push and raise PR, custom-006 standing setup refresh approval.
- Environment: the Bash tool of this session reports `TMPDIR` as the step `.t` folder. The driver sets `TMPDIR` and `GIT_CEILING_DIRECTORIES`. It sets no `RAVINTIO_STEP_TMP`.
- Migrations: none pending that apply.
