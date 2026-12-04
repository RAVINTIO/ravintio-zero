---
title: "Discovery - 0000643-langfuse-skill-evaluation"
summary: "Raw discovery-pass findings: what the orchestrator knew before coaching began."
---
# Discovery - 0000643-langfuse-skill-evaluation

> Created at the start of discovery (P0), before the first coaching question, in every adoption mode.
> Raw findings only. Decisions belong in `design.md`, the Q&A audit trail in `build-log.md`.

## Header (all modes)

| Field | Value |
|-------|-------|
| Adoption mode detected | `standard-iterative` |
| Detection signal | `plan/_archive/` holds prior runs and `docs/about.md` names version 0.185.0 |
| Git pre-flight | `feat/0000643-langfuse-skill-evaluation` in the step worktree, cut by the driver from the initiative branch |
| Skills inbox | empty |
| Track | full |

## Mode Findings

### Standard Iterative

- Current version (`docs/about.md`): `0.185.0`. The step bump is minor, so the plan version is 0.186.0. The merge queue sets the released version.
- Prior features (`plan/_archive/`): the newest is `0000642-skill-evaluation-suite` (2026-11-30). It added `ravintio-zero/scripts/eval-run.mjs`, three briefs, and `skill-evaluation-standards.md`.
- Constraining ADRs: ADR-0374 (local skill evaluation suite, local only, never in CI). ADR-0372 (`gate-write` root file and `cd`).
- Component and data-ownership map: one component, `ravintio-zero`. It owns the pack in `ravintio-zero/` and its mirror in `src/ravintio-zero/`.
- Backlog entry: 0000254. It depends on the runner from 0000174.
- Queue items for step 30: `flaky-late-reply-wait` and `step-guard-evasion` become backlog entries 0000718 and 0000700, already committed. `gate-write-subshell-cd` and `langfuse-install-doc` become requirements of this step.
- Dependencies from the chart: the `langfuse` npm package and the self-hosted Langfuse v3 images. The package at the latest release (3.39.2) reads `LANGFUSE_PUBLIC_KEY`, `LANGFUSE_SECRET_KEY`, and `LANGFUSE_BASEURL`. It reads no `LANGFUSE_HOST`.
- Repo scripts use Node built-ins only. The `langfuse` package needs its own `package.json` folder.
- Human stop: the step waits at P3 for the human to set the keys and approve the paid model calls.
