---
title: "Build Log - 0000750-ship-fails-weakened-manifest"
summary: "Working record of the pipeline run, maintained by the orchestrator."
---
# Build Log - 0000750-ship-fails-weakened-manifest

> Created at discovery (P0). Appended by the orchestrator at each phase boundary. Survives session changes.

## Header

| Field | Value |
|-------|-------|
| Feature ID | `0000750-ship-fails-weakened-manifest` |
| Pipeline start | `2026-12-06T02:20:30Z` |
| Tool | `claude-code` |
| Primary model | `claude-sonnet-5-5` |
| Cheaper model | `claude-haiku-5-5` |
| Run speed | `standard` |

---

## Phase Log

### P0: Discovery

| Field | Value |
|-------|-------|
| Start | `2026-12-06T02:20:30Z` |
| End | `2026-12-06T02:22:23Z` |
| Wall clock | `1` |
| Model tier | primary |
| Skills loaded | ravintio-orchestrator |
| Agents spawned | `0` |
| MCP calls | `0` |
| Parallel task batches | `0` |
| Notes | Initiative 0000733 step 17 |

Run mode: autonomous (2026-12-06T02:21:14Z)

- Decision applied (initiative chart): Confirmation: setup rerun at each `Setup:` stop
- Decision applied (initiative chart): The step PR conflicts after ship archived the run
- Decision applied (initiative chart): When to write `ready`
- Decision applied (initiative chart): A base merge brings an ADR number or backlog id that the step also took
- Decision applied (initiative chart): A test pins text that the step edits
- Decision applied (initiative chart): Pack edits
- Decision applied (initiative chart): Two or more units run in one inline batch with one `RED:` time
- Decision applied (initiative chart): A docs unit has no failing test, so `build-log-check.mjs` finds no `RED:` or `GREEN:` for it
- Decision applied (initiative chart): A build-log time
- Decision applied (initiative chart): A full local suite run passes the tool time limit
- Decision applied (initiative chart): `mktemp` fails or a suite workspace path is empty
- Decision applied (initiative chart): A hook blocks a command
- Decision applied (initiative chart): A pinned dependency

Baseline: started on base commit `dfa13bbf` at about 2026-12-06T02:20:40Z. Output: `/tmp/ravintio-0000750-1VJFKT/baseline.log`

Queue item docs-unit-red-without-failure: filed as backlog entry 0000806.

Queue item raise-0000714-priority: replaced the entry of 0000714 and rebuilt the backlog index.

Adoption mode: standard-iterative (signal: `plan/_archive/` and `docs/about.md` exist)

Version: 0.202.0 planned (minor from 0.201.0). The merge queue sets the released version.

Scope Lock (happy path): a branch that adds `mode: starter` to a base manifest fails ship, and ship prints each removed glob and raised limit. [source: draft-accepted (initiative)]

Scope Lock (first-run path): a repo that adds manifests with `init` on the branch passes. [source: draft-accepted (initiative)]

Scope Lock (error path): an invalid changed manifest at `HEAD` fails ship, and an unknown base ref exits 2. [source: draft-accepted (initiative)]

Scope Lock (cross-session continuity): ship reads commits only, so a rerun gives the same result. [source: draft-accepted (initiative)]

Design confirmation: draft-accepted (initiative) (2026-12-06T02:22:23Z)

Complete: P0 (2026-12-06T02:22:23Z)

---

### P1: Plan

| Field | Value |
|-------|-------|
| Start | `2026-12-06T02:23:22Z` |
| End | `2026-12-06T02:24:23Z` |
| Wall clock | `1` |
| Model tier | primary |
| Skills loaded | ravintio-plan |
| Agents spawned | `0` |
| MCP calls | `0` |
| Parallel task batches | `0` |
| Notes | No subagents, because the artifacts are short and depend on one another. The stack is unchanged, so no stack ADR. |

Complete: P1 (2026-12-06T02:24:23Z)

---

### P2: Implement

| Field | Value |
|-------|-------|
| Start | `2026-12-06T02:24:46Z` |
| End | `2026-12-06T03:29:59Z` |
| Wall clock | `65` |
| Model tier | primary |
| Skills loaded | ravintio-implement |
| Agents spawned | `4` |
| MCP calls | `0` |
| Parallel task batches | `0` |
| Notes | U-2 depends on U-1, so the two units run in order. |

- In progress: U-1 (2026-12-06T02:24:46Z)
- RED: U-1 (code, 2026-12-06T02:29:39Z)
- GREEN: U-1 (code, 2026-12-06T02:35:11Z)
- Rework: REQ-001: one fixture of the new suite could make two commits with one id (2026-12-06T02:35:17Z)
- Rework: REQ-003: ship turned itself off on an uncommitted delete of the schema (2026-12-06T02:35:17Z)
- Deviation: the agent fixed both inline, after the implementer report. The implementer found both.
- Deviation: the test-writer also edited `run-tests.sh` to list the new `.mjs` file. The execution plan now names it.
- Out of scope: the test-writer filed backlog entry 0000807, on triggers that ship reads from the working tree.
- Tests run: REQ-001: test-0000750-req-001-003-weakened-manifest.sh and 14 impact suites (2026-12-06T02:35:17Z)
- Tests run: REQ-003: test-0000750-req-001-003-weakened-manifest.sh and three ship suites (2026-12-06T02:35:17Z)
- Lint: U-1: prose-check.mjs check, pack-facts.mjs --check, sync-installed.mjs --check: clean (2026-12-06T02:35:17Z)
- Improve: REQ-001: cycle 1: no change worth making (2026-12-06T02:38:25Z)
- Done: U-1 (code, primary, high, 2026-12-06T02:38:25Z)
- RED: U-2 (docs, 2026-12-06T02:38:27Z)
- GREEN: U-2 (docs, 2026-12-06T02:39:50Z)
- Done: U-2 (docs, inline, none, 2026-12-06T02:39:50Z)
- Note: U-2 has no new test. Its `GREEN:` line follows passing runs of `docs-check.mjs check`, the prose check, and three docs suites.
- Note: before the U-2 commit, the docs checks found one change word, a word limit breach, and a two-sentence step. The agent fixed each one.
- Lint: U-2: prose-check.mjs check, pack-facts.mjs --check, sync-installed.mjs --check: clean (2026-12-06T02:39:50Z)
- P2 full suite: started in a clean clone (2026-12-06T02:40:11Z). The baseline run is still in progress beside it.
- Suite output: /private/tmp/claude-501/-Users-martinmayer-d-ravintio-zero-plan--initiative-worktrees-step-17/8d139422-6f4f-419f-b2e8-04763dad078b/tasks/bz61hclq6.output
- Baseline: 603 feature suites and 19 regression suites passed on \`dfa13bbf\`, with 0 failures.
- Tests run: full suite: 623 passed, 0 failed (2026-12-06T03:29:59Z)
- OS gap: local macos, CI ubuntu, windows
- Subagents: test-writer, implementer, refactor, and one improvement reviewer, each \`sonnet\`. Effort was high.

Complete: P2 (2026-12-06T03:29:59Z)

---

### P3: Validate and Accept

| Field | Value |
|-------|-------|
| Start | `2026-12-06T03:30:11Z` |
| End | `2026-12-06T04:12:40Z` |
| Wall clock | `42` |
| Model tier | primary |
| Skills loaded | ravintio-validate-and-accept |
| Agents spawned | `2` |
| MCP calls | `0` |
| Parallel task batches | `1` |
| Notes | The step reuses the P2 suite run if the check allows it. |
- Suite reuse: reuse: 8954419114ce0a530783ba4ce8bf312530a76fca (2026-12-06T03:34:14Z). P3 uses the P2 suite run, so the full suite does not run twice.
- Cycle 1: check `security review`. Error: a schema that the branch replaces with a dangling link has status T, so `ship` ignores it and `check` turns the rules off. Root cause: `runShip` fails only a schema with status D (finding S-001).
- In progress: P3 cycle 1 (2026-12-06T03:34:14Z)
- Cycle 1 fix: `runShip` now fails a schema with status T as well as D. A new world in the suite commits a dangling link in place of the schema. Result: the suite passes with 52 world checks and four related suites pass.
- Rework: REQ-003: ship ignored a schema that the branch replaced with a link (2026-12-06T03:35:50Z)
- Tests run: REQ-003: test-0000750-req-001-003-weakened-manifest.sh and four ship suites (2026-12-06T03:35:50Z)
- Done: P3 cycle 1 (code, primary, high, 2026-12-06T03:35:50Z)
- Lint: P3 cycle 1: prose-check.mjs check, docs-check.mjs check, sync-installed.mjs --check: clean (2026-12-06T03:35:50Z)
- P3 full suite: started in a clean clone (2026-12-06T03:35:50Z). The fix moved the tree, so the P2 run no longer applies.
- Postmortem: plan/postmortems/2026-12-06-guard-read-the-working-tree-for-its-schema.md REQ-001 REQ-003 (2026-12-06T03:37:26Z)
- Docs edit pass: one cycle, one subagent (`sonnet`). It changed the Manifest guard bullet of `docs/architecture-overview.md` in three places. It found nothing to change in `docs/how-zero-works.md` or the changelog. `prose-check.mjs` exit 0 (2026-12-06T03:37:46Z).
- Security review: one subagent (`sonnet`). No critical or high finding. Cycle 1 fixes S-001 (medium). S-002 to S-005 stay open at low severity, and S-006 and S-007 sit in backlog entries 0000807 and 0000808.
- Out of scope: the security review filed backlog entry 0000808, on a glob that skips file names with a newline.
- Hook block: `block-forced-add` blocked a commit call that passed a variable to `git add`. The agent read `hook-enforcement.md` and reran the call with literal paths.
- P3 full suite: clean clone of \`f272f9b2\`. 604 feature suites and 19 regression suites passed, 0 failed. \`baseline-failures.mjs check\` exit 0.
- OS gap: local macos, CI ubuntu, windows
- Tests run: full suite: 623 passed, 0 failed (2026-12-06T04:12:40Z)
- Later commits change only files under \`plan/\`.

Complete: P3 (2026-12-06T04:12:40Z)

---

### P4: Ship

| Field | Value |
|-------|-------|
| Start | `2026-12-06T04:14:10Z` |
| End | `2026-12-06T04:14:18Z` |
| Wall clock | `0` |
| Model tier | primary |
| Skills loaded | ravintio-ship |
| Agents spawned | `0` |
| MCP calls | `0` |
| Parallel task batches | `0` |
| Notes | Initiative step: the PR and CI wait come before the archive. The merge queue sets the version. |

- Queue: the agent committed both items for step 17. `docs-unit-red-without-failure` is backlog entry 0000806 after the renumber below.
- Base merge before the PR, because steps 4 and 16 merged. The conflicts were in the two id counters, the backlog index, and both `component.yml` copies. The agent kept the higher counters, rebuilt the index, and kept both manifest lines.
- Decision applied (initiative chart): A base merge brings an ADR number or backlog id that the step also took
- Id collisions: ADR 0389 became 0391, and backlog 0000794, 0000795, 0000796, and 0000802 became 0000806 to 0000809. `id-collisions.mjs` is a module with no command line. Its function failed on the manual ADR rename, so the agent renumbered by hand.
- The step follows the ship order: ADR 0391 entered the decisions index before the docs check.

Complete: P4 (2026-12-06T04:14:18Z)

---

## Summary (filled at ship, P4)

| Metric | Value |
|--------|-------|
| Total phases completed | `5` |
| Total wall clock | `113` |
| Total agents spawned | `6` |
| Total MCP calls | `0` |
| Phases using parallelism | `1` |
| Primary tier agent calls | `6` |
| Cheaper tier agent calls | `0` |
| Self-corrections | `3` |
| Phases skipped | `none` |
- PR 325: every check passed on head `1d2a0a82`.
CI duration: 373s (run 47607351609, 2026-12-06T04:22:37Z)
