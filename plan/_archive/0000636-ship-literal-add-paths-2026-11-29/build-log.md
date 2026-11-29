---
title: "Build Log - 0000636-ship-literal-add-paths"
summary: "Working record of the pipeline run, maintained by the orchestrator."
---
# Build Log - 0000636-ship-literal-add-paths

> Created at discovery (P0). Appended by the orchestrator at each phase boundary. Survives session changes.

## Header

| Field | Value |
|-------|-------|
| Feature ID | `0000636-ship-literal-add-paths` |
| Pipeline start | `2026-11-29T22:42:32Z` |
| Tool | `claude-code` |
| Primary model | `claude-sonnet-5-5` |
| Cheaper model | `claude-haiku-5-5` |
| Run speed | `standard` |

---

## Phase Log

### P0: Discovery

| Field | Value |
|-------|-------|
| Start | `2026-11-29T22:42:32Z` |
| End | `2026-11-29T22:43:36Z` |
| Wall clock | `1` |
| Model tier | primary |
| Skills loaded | ravintio-orchestrator |
| Agents spawned | `0` |
| MCP calls | `0` |
| Parallel task batches | `0` |
| Notes | initiative 0000613 step 23, entry 0000589 |

- Run mode: autonomous (2026-11-29T22:42:32Z, initiative step)
- Run speed: standard (2026-11-29T22:42:32Z, initiative step)
- Baseline run started 2026-11-29T22:42:32Z, output at `$RAVINTIO_STEP_TMP/base/out.txt` (`plan/.initiative-worktrees/step-23/.t/base/out.txt`)
- Sentinel `plan/.orchestrator-active` written alone.
- Decision applied (initiative chart): Confirmation: setup rerun at each `Setup:` stop
- Decision applied (initiative chart): The step PR conflicts after ship archived the run
- Decision applied (initiative chart): When to write `ready`
- Decision applied (initiative chart): A test pins text that the step edits
- Decision applied (initiative chart): Pack edits
- Decision applied (initiative chart): A docs unit has no failing test, so `build-log-check.mjs` finds no `RED:` or `GREEN:` for it
- Decision applied (initiative chart): A full local suite run passes the tool time limit
- Decision applied (initiative chart): `mktemp` fails or a suite workspace path is empty
- Queue: no item names step 23.
- Scope Lock (happy path): The ship skill says each `git add` path is a literal, and the archive commit runs with no blocked call. [source: draft-accepted (initiative)]
- Scope Lock (first-run path): A consumer repo with no prior run reads the same sentence. [source: draft-accepted (initiative)]
- Scope Lock (error path): A variable path reaches `git add`, the guard blocks it, and the agent rewrites the call with the literal path. [source: draft-accepted (initiative)]
- Scope Lock (cross-session continuity): The rule holds no state, so a resumed session reads the same text. [source: draft-accepted (initiative)]
- Scope Lock complete. All four scenario paths captured.
- Backlog 0000589 pulled in and its folder deleted with the index regenerated.
- Design confirmed: draft-accepted (initiative) (2026-11-29T22:43:36Z)
- Complete: P0 (2026-11-29T22:43:36Z)

### P1: Plan

| Field | Value |
|-------|-------|
| Start | `2026-11-29T22:44:06Z` |
| End | `2026-11-29T22:44:37Z` |
| Wall clock | `1` |
| Model tier | primary |
| Skills loaded | ravintio-plan |
| Agents spawned | `0` |
| MCP calls | `0` |
| Parallel task batches | `0` |
| Notes | one requirement, units run inline |

- Complete: P1 (2026-11-29T22:44:37Z)

### P2: Implement

| Field | Value |
|-------|-------|
| Start | `2026-11-29T22:44:48Z` |
| End | `2026-11-29T23:13:07Z` |
| Wall clock | `29` |
| Model tier | primary |
| Skills loaded | ravintio-implement |
| Agents spawned | `0` |
| MCP calls | `0` |
| Parallel task batches | `0` |
| Notes | U-001 inline, U-002 docs |
- RED: REQ-001 literal-add-paths (U-001) (2026-11-29T22:44:48Z)
- GREEN: REQ-001 literal-add-paths (U-001) (2026-11-29T22:44:57Z)
- Done: REQ-001 literal-add-paths (U-001) (content, inline, none, 2026-11-29T22:45:17Z)
- RED: living docs (U-002) (docs, 2026-11-29T22:45:27Z)
- GREEN: living docs (U-002) (docs, 2026-11-29T22:45:27Z)
- Done: living docs (U-002) (docs, primary, standard, 2026-11-29T22:45:27Z)

- Tests run: REQ-001: test-0000636-req-001-literal-add-paths.sh and 12 impact suites, all passed (2026-11-29T23:13:07Z)
- Baseline recorded: 3 known failures, none new (2026-11-29T23:13:07Z)
- Tests run: full suite: left to CI per the chart decision, 13 suites passed (2026-11-29T23:13:07Z)
- Complete: P2 (2026-11-29T23:13:07Z)

### P3: Validate and Accept

| Field | Value |
|-------|-------|
| Start | `2026-11-29T23:13:52Z` |
| End | `2026-11-29T23:14:30Z` |
| Wall clock | `1` |
| Model tier | primary |
| Skills loaded | ravintio-validate-and-accept |
| Agents spawned | `1` |
| MCP calls | `0` |
| Parallel task batches | `1` |
| Notes | full suite left to CI per the chart decision |

- Docs edit pass: 1 cycle, 2 changes (changelog sentence split, pronoun fix in the architecture overview), `prose-check.mjs` exit 0 (2026-11-29T23:14:30Z)
- Tests run: full suite: left to CI per the chart decision, 13 suites passed (2026-11-29T23:14:30Z)
- Self-corrections: 0
- Complete: P3 (2026-11-29T23:14:30Z)

### P4: Ship

| Field | Value |
|-------|-------|
| Start | `2026-11-29T23:14:42Z` |
| End | `2026-11-29T23:14:42Z` |
| Wall clock | `1` |
| Model tier | primary |
| Skills loaded | ravintio-ship |
| Agents spawned | `0` |
| MCP calls | `0` |
| Parallel task batches | `0` |
| Notes | initiative step, PR then CI wait then archive |

- Complete: P4 (2026-11-29T23:14:42Z)

- Merge note: a conflict on `docs/architecture-overview.md` and `plan/backlog/index.md` cleared by `shared-files.mjs` (2026-11-29T23:22:08Z)
- CI duration: 355s (run 46322352178, 2026-11-29T23:22:08Z)

---

## Summary (filled at ship, P4)

| Metric | Value |
|--------|-------|
| Total phases completed | `5` |
| Total wall clock | `32` |
| Total agents spawned | `1` |
| Total MCP calls | `0` |
| Phases using parallelism | `1` |
| Primary tier agent calls | `1` |
| Cheaper tier agent calls | `0` |
| Self-corrections | `0` |
| Phases skipped | `none` |
