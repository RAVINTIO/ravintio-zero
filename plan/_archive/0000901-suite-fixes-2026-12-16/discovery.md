---
title: "Discovery - 0000901-suite-fixes"
summary: "Raw discovery-pass findings for initiative 0000876 step 25."
---
# Discovery - 0000901-suite-fixes

## Header

| Field | Value |
|-------|-------|
| Adoption mode detected | standard-iterative |
| Detection signal | prior runs under `plan/_archive/` |
| Git pre-flight | `feat/0000901-suite-fixes`, cut by the driver |
| Skills inbox | empty |
| Track | full |

## Mode Findings

### Standard Iterative

- Current version (`docs/about.md`): `0.228.0`
- Prior features (`plan/_archive/`): steps of initiative 0000876, the latest being `0000900-doc-trigger-guards`
- Constraining ADRs: ADR-0352 (private temp folder per step), ADR-0398 (`gate-write` keeps a step in its worktree)
- Component map: one component, `ravintio-zero`
- Each suite lives in `src/ravintio-zero/tests/` and in `ravintio-zero/tests/`. The two folders match today.

### Entry checks

| Entry | Finding |
|-------|---------|
| 0000760, 0000767 | Open. The rename suite runs `grep -rn` on the repo and does not skip `.t/`. |
| 0000761 | Open and reproduced: 39 passed, 3 failed. The two direct driver calls lack `RAVINTIO_TEMP_PATH_LIMIT`, which `run_sched` sets. |
| 0000663 | Open. Suites under `src/` still set a repo root by depth. |
| 0000666 | Open. Seven suites hold the literal `-le 25`. |
| 0000875 | Open. The suite builds its fixture under the repo `_temp/`, which can sit under a system temp folder. |
| 0000797 | Open. No test impact cause asks for a template fixture or one case for each decision path. The scan has no spare line. |
