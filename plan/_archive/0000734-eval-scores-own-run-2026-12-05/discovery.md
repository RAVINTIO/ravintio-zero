---
title: "Discovery - 0000734-eval-scores-own-run"
summary: "Raw discovery-pass findings for initiative 0000733 step 1."
---
# Discovery - 0000734-eval-scores-own-run

## Header (all modes)

| Field | Value |
|-------|-------|
| Adoption mode detected | `standard-iterative` |
| Detection signal | `plan/_archive/` holds prior runs and `docs/about.md` names version 0.189.0 |
| Git pre-flight | branch `feat/0000734-eval-scores-own-run`, cut by the driver from the initiative branch |
| Skills inbox | folders from earlier runs only, with no `SKILL.md` to process |
| Track | light |

## Mode Findings

### Standard Iterative

- Current version (`docs/about.md`): `0.189.0`
- Prior features (`plan/_archive/`): 0000642-skill-evaluation-suite added the runner. 0000643-langfuse-skill-evaluation added the options and the Langfuse report.
- Constraining ADRs (unless superseded): ADR-0374 keeps the suite local and outside CI.
- Component / data-ownership map: `ravintio-zero` owns the runner, its output folder, and `results.json`.

## Code findings

- `findRunFolder` in `ravintio-zero/scripts/eval-run.mjs` falls back to `plan/current/` and never checks who wrote it.
- Each clone keeps `origin`, which points at the source repo.
- The runner passes no permission or sandbox setting to `claude`.
- The child environment keeps `RAVINTIO_INITIATIVE_ROOT`, which names the main working tree when a step starts the runner.
- Git ignores `.claude/` and `CLAUDE.md` in this repo, so a clone holds no installed skill or hook. Backlog entry 0000766 records it.
- Claude Code docs: `Edit` and `Write` follow permission rules and the Bash sandbox does not cover them. `sandbox.failIfUnavailable` stops a start with no sandbox.
- Local tools: Claude Code 2.1.332, and `/usr/bin/sandbox-exec` exists.
