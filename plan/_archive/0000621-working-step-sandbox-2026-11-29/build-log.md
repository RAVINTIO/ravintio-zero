---
title: "Build Log - 0000621-working-step-sandbox"
summary: "Working record of the pipeline run, maintained by the orchestrator."
---
# Build Log - 0000621-working-step-sandbox

> Created at discovery (P0). Appended by the orchestrator at each phase boundary. Survives session changes.

## Header

| Field | Value |
|-------|-------|
| Feature ID | `0000621-working-step-sandbox` |
| Pipeline start | `2026-11-29T10:47:44Z` |
| Tool | `claude-code` |
| Primary model | `claude-sonnet-5-5` |
| Cheaper model | `claude-haiku-5-5` |
| Run speed | `standard` |

---

## Phase Log

### P0: Discovery

| Field | Value |
|-------|-------|
| Start | `2026-11-29T10:47:44Z` |
| End | `2026-11-29T10:49:35Z` |
| Wall clock | `2` |
| Model tier | primary |
| Skills loaded | ravintio-orchestrator |
| Agents spawned | `0` |
| MCP calls | `0` |
| Parallel task batches | `0` |
| Notes | Initiative 0000613 step 8. Entry 0000611. Branch history: 0 commits before P0. |

- Run mode: autonomous (2026-11-29T10:47:44Z)
- Baseline suite: started 2026-11-29T10:47:30Z. Output is in the step temp folder as `baseline.out`.
- Decision applied (initiative chart): Confirmation: setup rerun at each `Setup:` stop
- Decision applied (initiative chart): The step PR conflicts after ship archived the run
- Decision applied (initiative chart): When to write `ready`
- Decision applied (initiative chart): A test pins text that the step edits
- Decision applied (initiative chart): Pack edits
- Decision applied (initiative chart): Known baseline failures
- Decision applied (initiative chart): A docs unit has no failing test, so `build-log-check.mjs` finds no `RED:` or `GREEN:` for it
- Decision applied (initiative chart): A full local suite run passes the tool time limit
- Decision applied (initiative chart): `mktemp` fails or a suite workspace path is empty
- Decision applied (initiative chart): The live probe fails on the installed Claude Code version
- Decision applied (initiative chart): The live probe needs a real push
- Adoption mode: standard-iterative, assumed from the signal `plan/_archive/` beside `src/` (2026-11-29T10:49:12Z)
- Version: 0.156.0 planned from 0.155.0 with the chart bump `minor`
- Scope Lock (happy path): the maintainer sets `RAVINTIO_STEP_SANDBOX=1` and each step pushes, makes temp folders under `.t`, and ships [source: draft-accepted (initiative)]
- Scope Lock (first-run path): with no probe run, the sandbox stays off and the probe script reports the installed version [source: draft-accepted (initiative)]
- Scope Lock (error path): a failed write outside the allowed paths stops the step with a `Blocked:` line that names the path [source: draft-accepted (initiative)]
- Scope Lock (cross-session continuity): the driver rebuilds `--settings` on each start and the probe deletes its throwaway branch [source: draft-accepted (initiative)]
- Scope Lock complete. All four scenario paths captured.
- Design confirmation: draft-accepted (initiative)
- Complete: P0 (2026-11-29T10:49:41Z)

### P1: Plan

| Field | Value |
|-------|-------|
| Start | `2026-11-29T10:49:41Z` |
| End | `2026-11-29T10:51:28Z` |
| Wall clock | `2` |
| Model tier | primary |
| Skills loaded | ravintio-orchestrator, ravintio-plan |
| Agents spawned | `0` |
| MCP calls | `0` |
| Parallel task batches | `0` |
| Notes | none |

- Complete: P1 (2026-11-29T10:51:28Z)

### P2: Implement

| Field | Value |
|-------|-------|
| Start | `2026-11-29T10:51:28Z` |
| End | `2026-11-29T11:06:14Z` |
| Wall clock | `15` |
| Model tier | primary |
| Skills loaded | ravintio-orchestrator, ravintio-implement |
| Agents spawned | `0` |
| MCP calls | `0` |
| Parallel task batches | `0` |
| Notes | none |
- RED: U1 (code, 2026-11-29T10:56:05Z)
- Note: the U1 RED run (REQ-001 and REQ-004 suites failed, REQ-002 passed as a regression pin) happened before the driver edit. The agent logged it afterwards, so its time is later than the run.
- GREEN: U1 (code, 2026-11-29T10:56:05Z)
- Done: U1 (code, primary, medium, 2026-11-29T10:56:05Z)
- Tests run: REQ-001, REQ-002, REQ-004: test-0000621-req-001-sandbox-settings.sh, test-0000621-req-002-default-off.sh, test-0000621-req-004-blocked-line.sh (2026-11-29T10:56:05Z)
- Departure from decomposition: U1 to U4 run inline, because each unit depends on the one before it (execution plan, Concurrency plan).
- RED: U2 (code, 2026-11-29T11:19:48Z)
- GREEN: U2 (code, 2026-11-29T10:57:14Z)
- Note: U2 wrote the probe script and its suite together. The agent ran the RED check afterwards, with the suite against the initiative branch tree that has no probe script (11 of 16 checks failed). The RED line sits before GREEN in this log and carries the later time of that run.
- Done: U2 (code, primary, medium, 2026-11-29T10:57:15Z)
- Tests run: REQ-003: test-0000621-req-003-probe.sh (2026-11-29T10:57:15Z)
- RED: U3 (docs, 2026-11-29T10:58:06Z)
- GREEN: U3 (docs, 2026-11-29T10:58:06Z)
- Done: U3 (docs, primary, low, 2026-11-29T10:58:06Z)
- U3 has no executable check. The live probe run at 2026-11-29T10:57Z passed all four checks on Claude Code 2.1.332. The probe pushed and deleted its throwaway branch. A later `git ls-remote` listed no probe branch.
- RED: U4 (docs, 2026-11-29T10:58:34Z)
- GREEN: U4 (docs, 2026-11-29T10:58:34Z)
- Done: U4 (docs, primary, low, 2026-11-29T10:58:34Z)
- U4 has no executable check. Its GREEN line names the pins that passed: test-0000493-req-004-handoff-text.sh and the 0000621 suites.
- Tests run: touched-file suites: 0000621 (4), 0000583 (4), 0000354 (4), 0000379 (6), 0000493 req-004, 0000614 (5), 0000397 (4) all passed (2026-11-29T11:06:09Z)
- Tests run: test-0000493-req-001-003-handoff.sh: 39 passed, 3 failed. The same 3 checks (REQ-002 AC-3) fail on the initiative branch tip, so the step did not cause them (2026-11-29T11:06:09Z)
- Full local suite: not run as one pass. The Decisions row for a full run past the tool time limit applies. CI runs the full suite on the PR.

- Complete: P2 (2026-11-29T11:06:14Z)

### P3: Validate and Accept

| Field | Value |
|-------|-------|
| Start | `2026-11-29T11:06:14Z` |
| End | `2026-11-29T11:19:16Z` |
| Wall clock | `14` |
| Model tier | primary |
| Skills loaded | ravintio-orchestrator, ravintio-validate-and-accept |
| Agents spawned | `1` |
| MCP calls | `0` |
| Parallel task batches | `1` |
| Notes | One subagent ran the docs edit pass while the agent wrote the security and verification reports. |
- OS gap: local macos, CI ubuntu, windows
- Baseline run ended at 2026-11-29T11:19:16Z with the 3 inherited failures: test-0000037-req-004-remove-old-folder.sh, test-0000318-req-004-merge-guard-pinned.sh, test-0000450-req-004-report-format.sh. Feature suites 510 passed, 3 failed. Regression suite 19 passed.
- Docs edit pass: 1 cycle, 1 change in docs/architecture-overview.md, prose-check exit 0
- Full suite on HEAD: not run locally, per the Decisions row for a full run past the tool time limit. CI runs it on the PR.
- Complete: P3 (2026-11-29T11:19:16Z)

### P4: Ship

| Field | Value |
|-------|-------|
| Start | `2026-11-29T11:19:16Z` |
| End | `2026-11-29T11:19:28Z` |
| Wall clock | `1` |
| Model tier | primary |
| Skills loaded | ravintio-orchestrator, ravintio-ship |
| Agents spawned | `0` |
| MCP calls | `0` |
| Parallel task batches | `0` |
| Notes | none |

- Complete: P4 (2026-11-29T11:19:55Z)

---
- RED: U5 (code, 2026-11-29T11:21:31Z)
- GREEN: U5 (code, 2026-11-29T11:21:31Z)
- Done: U5 (code, primary, low, 2026-11-29T11:21:31Z)
- Requirement change: additive: queue item step-8-control-leak adds REQ-005 (2026-11-29T11:22:37Z)
- Rework: REQ-005: queue item step-8-control-leak, a suite wrote a false ready file into the live control folder (2026-11-29T11:22:37Z)
- Note: U5 started after the queue item arrived at P4. The agent ran the RED check on the initiative branch tree afterwards (1 of 5 checks passed). The RED and GREEN lines for U5 carry the same time.
- Postmortem: plan/postmortems/2026-11-29-suite-wrote-live-ready-file.md REQ-005 (2026-11-29T11:22:37Z)
- Tests run: REQ-005: test-0000621-req-005-no-live-control-writes.sh, and the 0000621 REQ-001 and REQ-003 suites (2026-11-29T11:22:37Z)
- CI failed on bash-suites shard 3 with an undiscovered helper file. The step CI fix adds helpers/sandbox-serial.sh to KNOWN_NON_SUITES in run-tests.sh, commit 15d94e6b (2026-11-29T11:28:57Z)
- Postmortem: plan/postmortems/2026-11-29-new-helper-not-in-runner-list.md (2026-11-29T11:28:57Z)
- CI duration: 422s (run 46257468550, 2026-11-29T11:37:02Z)

## Summary (filled at ship, P4)

| Metric | Value |
|--------|-------|
| Total phases completed | `5` |
| Total wall clock | `36` |
| Total agents spawned | `1` |
| Total MCP calls | `0` |
| Phases using parallelism | `1` |
| Primary tier agent calls | `1` |
| Cheaper tier agent calls | `0` |
| Self-corrections | `2` |
| Phases skipped | `none` |
