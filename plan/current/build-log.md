---
title: "Build Log - 0000618-cleanup-keeps-dirty-worktrees"
summary: "Working record of the pipeline run, maintained by the orchestrator."
---
# Build Log - 0000618-cleanup-keeps-dirty-worktrees

> Created at discovery (P0). Appended by the orchestrator at each phase boundary. Survives session changes.

## Header

| Field | Value |
|-------|-------|
| Feature ID | `0000618-cleanup-keeps-dirty-worktrees` |
| Pipeline start | `2026-11-29T19:26:11Z` |
| Tool | `claude-code` |
| Primary model | `claude-sonnet-5-5` |
| Cheaper model | `claude-haiku-5-5` |
| Run speed | `standard` |

---

## Phase Log

### P0: Discovery

| Field | Value |
|-------|-------|
| Start | `2026-11-29T19:26:11Z` |
| End | `` |
| Wall clock | `` |
| Model tier | primary |
| Skills loaded | ravintio-orchestrator |
| Agents spawned | `0` |
| MCP calls | `0` |
| Parallel task batches | `0` |
| Notes | initiative 0000613 step 5, entry 0000610 |

- Run mode: autonomous (2026-11-29T19:26:11Z, initiative step)
- Run speed: standard (2026-11-29T19:26:11Z, initiative step)
- Decision applied (initiative chart): Confirmation: setup rerun at each `Setup:` stop
- Decision applied (initiative chart): The step PR conflicts after ship archived the run
- Decision applied (initiative chart): When to write `ready`
- Decision applied (initiative chart): A test pins text that the step edits
- Decision applied (initiative chart): Pack edits
- Decision applied (initiative chart): Known baseline failures
- Decision applied (initiative chart): A docs unit has no failing test, so `build-log-check.mjs` finds no `RED:` or `GREEN:` for it
- Decision applied (initiative chart): A full local suite run passes the tool time limit
- Decision applied (initiative chart): `mktemp` fails or a suite workspace path is empty
- Baseline run started after 2026-11-29T19:26:11Z, output at `/tmp/claude-step5/baseline.out` (Bash forces `TMPDIR=/tmp/claude-<uid>`, so the private `.t` folder is not used)
- Sentinel `plan/.orchestrator-active` written alone.
