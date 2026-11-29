---
title: "Discovery - 0000626-background-suite-timeout"
summary: "Raw discovery-pass findings: what the orchestrator knew before coaching began."
---
# Discovery - 0000626-background-suite-timeout

> Created at the start of discovery (P0), before the first coaching question, in every adoption mode.
> Raw findings only. Decisions belong in `design.md`, the Q&A audit trail in `build-log.md`.
> Unreadable signal: say so, and coaching proceeds.

## Header (all modes)

| Field | Value |
|-------|-------|
| Adoption mode detected | `standard-iterative` |
| Detection signal | `plan/_archive/` holds prior runs beside source in `src/` |
| Git pre-flight | `feat/0000626-background-suite-timeout`, cut by the driver from `initiative/0000613-full-backlog`. No pre-flight question in an initiative step. |
| Skills inbox | `empty` |
| Track | `full` |

## Mode Findings

### Standard Iterative

- Current version (`docs/about.md`): `0.152.0`
- Prior features (`plan/_archive/`): latest is 0000583-step-temp-cleanup-after-merge (2026-11-26)
- Constraining ADRs (unless superseded): none found for suite timeouts
- Component / data-ownership map (`docs/`): one component, `ravintio-zero`, which owns the pack in `src/ravintio-zero/` and its mirror in `ravintio-zero/`
