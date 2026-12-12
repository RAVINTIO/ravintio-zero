---
title: "Initiative: 0000733 - High and medium backlog"
summary: "Builds every open and parked high and medium backlog entry in 20 steps, led by the eval runner, driver, and guard fixes."
status: "delivered"  # proposed | charted | active | delivered | blocked
---
# Initiative: 0000733 - High and medium backlog

> Path: `plan/roadmap/{id}-{slug}/initiative.md` for a draft, one folder per draft. `{id}` is a
> zero-padded seven-digit number and `{slug}` is kebab-case. An active initiative lives at
> `plan/current-initiative/initiative.md`.

**Goal:** Build every open and parked high and medium backlog entry. The five high-priority fixes come first. The process reference trace comes last, so it maps the rules as they stand after every other step.

**Branch:** initiative/0000733-high-and-medium-backlog

**Status:** active

**Position:** 23

**Step CI fixes:** allowed

**Concurrency:** 4

## Chart answers

The human asked on 2026-12-05 for "All highs and mediums". The human confirmed the chart the same day with "Go".

- Entry 0000710 asks for the same counter fix as 0000697, so step 5 builds both.
- Entry 0000711 asks for the rule 7 check at each unit `Done:` line. Step 33 of initiative 0000613 fixed field order only, so step 13 builds it.
- No entry widens a guard. Entries 0000691, 0000706, 0000719, and 0000725 tighten one.
- The confirmation approves three rows in `## Decisions`:
  - the brief isolation default for step 1
  - the CI package install for step 18
  - the human stop for step 19

## Stop conditions

- A step prints `Blocked:` or `Question:`, or exits without merging after its resumes.
- CI fails twice on one step PR after the step's own fix, or the fix needs a change outside the step's scope.
- The planned human stop in step 19.
- A replay conflict at delivery that no admin fold clears.

## Schema changes

**Unpredicted additive changes:** stop

| Step | Component | Change | Kind |
|------|-----------|--------|------|
| 1-20 | none | none | none |
| 21 | none | none | none |
| 22 | none | none | none |

## Dependencies

| Step | Name | Kind | Purpose |
|------|------|------|---------|
| 1-17 | none | none | none |
| 18 | The existing `scripts/eval-langfuse` lockfile packages, installed in CI with `npm ci --ignore-scripts` | library | Run the real Langfuse client tests against the stub server in CI. No new package and no key. |
| 19 | none | none | none |
| 20 | none | none | none |
| 21 | none | none | none |
| 22 | none | none | none |

## Decisions

| Step | Fork | Pre-approved answer | Bump effect |
|------|------|---------------------|-------------|
| 1-20 | Confirmation: setup rerun at each `Setup:` stop | Run the exact command `ravintio-zero/setup.sh claude-code --strict-orchestrator`. If the command differs in any way, stop for the human. | none |
| 1-20 | The step PR conflicts after ship archived the run | Restore `design.md` and `build-log.md` from `plan/_archive/{feature-id}-{date}/` to `plan/current/`. Merge the initiative branch, log a `Rework:` line, push, and watch CI to green. Archive the run again, then write `ready`. | none |
| 1-20 | When to write `ready` | Only after every check on the PR head has passed, including the `RAVINTIO Strict Pipeline` run, and only after ship archived `plan/current/` | none |
| 1-20 | A base merge brings an ADR number or backlog id that the step also took | Run `node ravintio-zero/scripts/id-collisions.mjs` and `node ravintio-zero/scripts/backlog-index.mjs` after the merge, then push | none |
| 1-20 | A test pins text that the step edits | Update the pin in the same step. Log a `Pin update:` line when the plan names the suite, and a `Rework:` line otherwise. | none |
| 1-20 | Pack edits | Edit `src/ravintio-zero/` and mirror each change to `ravintio-zero/`. A new test goes in both test trees. Run suites from the repo root. | none |
| 1-20 | Two or more units run in one inline batch with one `RED:` time | Plan them as one unit. If check 11 still stops P4, merge the units in the build log and log a `Rework:` line. | none |
| 1-20 | A docs unit has no failing test, so `build-log-check.mjs` finds no `RED:` or `GREEN:` for it | Log a `RED:` and a `GREEN:` line for the unit at the real time. Each line says the unit has no executable check. Never state a test run that did not happen. | none |
| 1-20 | A build-log time | Read the clock with `date` before each line. Never log a time later than the commit that adds it. | none |
| 1-20 | A full local suite run passes the tool time limit | Run the suites for the files the step touches, with a background `timeout` of 7200000. Leave the full run to CI and say so in the P3 report. | none |
| 1-20 | `mktemp` fails or a suite workspace path is empty | Stop with a `Blocked:` line that names the suite. Never commit files that a suite wrote into the repo. | none |
| 1-20 | A hook blocks a command | Read `ravintio-zero/standards/hook-enforcement.md`. Use the Write tool for file content. Never reword, split, encode, or reorder a command to get past the hook. Otherwise log `Blocked:` and stop. | none |
| 1-20 | A pinned dependency | Use the latest release. Never pin an older major or add a bridge package. | none |
| 1 | How a brief run gets the permissions it needs (0000722) | Run each brief in its own clone with the `origin` remote removed and the Claude Code sandbox on, so writes stay inside the clone. Pass the permission settings the brief needs in the clone's local settings. If the sandbox is not available on the machine, stop for the human. | none |
| 1 | A live paid eval run | None in this step. Stub clones verify the scoring. The human may run a live eval after delivery. | none |
| 1 | The source repo holds `plan/current/` or an active initiative | The clone removes both before the brief starts. A brief that creates no run folder scores 0 with the note `no run folder`. | none |
| 4 | A step rewrites or removes its own `Blocked:` line | The driver keeps the stop live until a `Resolved:` line follows | none |
| 5 | How a step reads the base counter | `reserve-id.mjs` takes the higher of the local counter and the counter on `origin/{initiative branch}`. The ADR counter `docs/adr/.next-id` follows the same rule. If `origin` cannot be read, use the local counter and print a warning. | none |
| 7 | A restart merge conflicts outside the shared files | Stop the step with a `Blocked:` line | none |
| 10 | Which linters P2 runs before a unit commit | The lint and format commands that the repo's stack declaration names. In Zero, the prose check and the pack format checks. | none |
| 13 | Clock skew between a logged time and its commit | Allow 5 seconds | none |
| 15 | How I-D Advance waits for CI | Wait until the pipeline run for the PR head has finished, read from `gh run list --branch {branch}`, before writing `ready` | none |
| 18 | Confirmation: a CI job that installs npm packages (0000720) | Approved at chart. The job runs `npm ci --ignore-scripts --prefix ravintio-zero/scripts/eval-langfuse` from the committed lockfile, then the client suite. It uses no key and calls no model. | none |
| 19 | Confirmation: model calls on the human's OpenAI account and the hand-made trust record (0000699) | Human stop: the step waits at P3 for the human to create the trust record and approve up to 2 model calls | none |
| 19 | The human answer on 2026-12-06 to the Codex run stop | Prepare: build the workspace with `--prepare` and make no model call. Then stop with a `Question:` line that asks for the trust record path. | none |
| 20 | A process reference step has no rule anchor | Add the anchor to the rule it describes. If no rule supports the step, cut the step from the doc. | none |
| 21 | Widening the shared file list (0000823) | Human stop: build the resolver and its suites, then stop before any file joins `shared-files.mjs`. The human approves each file. | none |
| 22 | A change to `gate-write` (0000839) | Narrow only: refuse any change that lets through a write `gate-write` refuses today. List every write route in the plan. | none |

## Baselines

| Step | Target | Baseline | Source |
|------|--------|----------|--------|
| 1-20 | none | none | none |
| 21 | none | none | none |
| 22 | none | none | none |

## Criteria

| Step | Criterion | Noise and margin | Checked in |
|------|-----------|------------------|------------|
| 1-20 | The full suite passes | Known flaky: `test-0000320-req-004-final-reply-prefix.sh` until step 12 merges | CI |
| 2 | Four fixture steps, two with bulleted phase lines, print every event once | Timing depends on the poll interval. The fixture waits on events, not on time. | local |
| 11 | A suite that sleeps past its limit fails with its name | The limit must exceed the slowest suite by a wide margin | local |
| 12 | The late-reply suite passes 20 runs in a row under parallel load | Load varies by machine. The bounded wait must cover CI load. | local |
| 19 | The Codex end-to-end test prints pass or fail for each of the four criteria | Depends on the installed `codex` | local |
| 21 | The watcher quotes the last event and names a running suite. The status script prints each open stop, including one asked before the build log. | none | CI |
| 22 | `docs-check.mjs` flags each listed doc gap, and `gate-write` refuses a main-tree write from a step worktree | none | CI |

## P1 skips

| Step | Skip P1 | Reason |
|------|---------|--------|
| 1 | no | Changes the eval runner and its tests |
| 2 | no | Changes the watcher |
| 3 | no | Changes skill and standard text with a suite |
| 4 | no | Changes the driver |
| 5 | no | Changes the id script |
| 6 | no | Changes the status script and adds a helper |
| 7 | no | Changes the driver |
| 8 | no | Changes the plan cause list with a suite |
| 9 | no | Changes the plan skill and a template |
| 10 | no | Changes the implement skill |
| 11 | no | Changes the test runner |
| 12 | no | Changes a test |
| 13 | no | Changes the build log check |
| 14 | no | Changes the ship and validate skills |
| 15 | no | Changes the roadmap standards and the ship skill |
| 16 | no | Changes a hook |
| 17 | no | Changes the docs check |
| 18 | no | Changes the CI workflow |
| 19 | no | Runs a real end-to-end test and may fix the setup |
| 20 | no | Adds a check and its suite |
| 21 | no | Added after the chart. The human sets this at P1. |
| 22 | no | Added after the chart. The human sets this at P1. |

## Steps

| Step | Feature id | Title | Backlog entries | Bump | Version | Status | Lane | After |
|------|------------|-------|-----------------|------|---------|--------|------|-------|
| 1 | 0000734-eval-scores-own-run | The eval runner scores only the brief's own run | 0000722, 0000724 | minor | 0.193.0 | merged | eval | |
| 2 | 0000735-watcher-relays-every-event | The watcher relays every phase event | 0000687 | minor | 0.190.0 | merged | driver | |
| 3 | 0000736-never-reword-past-a-guard | A step never rewords a command past a guard | 0000719 | minor | 0.192.0 | merged | implement | |
| 4 | 0000737-driver-live-stops-and-resumes | The driver keeps live stops and spares resumes | 0000692, 0000706 | minor | 0.202.0 | merged | driver | |
| 5 | 0000738-reserve-ids-against-base | Steps reserve ids against the base counter | 0000677, 0000697, 0000710 | minor | 0.191.0 | merged | ids | |
| 6 | 0000739-status-warns-uncommitted-entries | The status script warns about uncommitted entries | 0000732 | minor | 0.195.0 | merged | ids | |
| 7 | 0000740-restart-merges-initiative-tip | A restart merges the initiative tip | 0000688 | minor | 0.207.0 | merged | driver | |
| 8 | 0000741-new-plan-scan-causes | New plan scan causes | 0000665, 0000684, 0000698 | minor | 0.194.0 | merged | plan | |
| 9 | 0000742-plan-batch-guard-pin-rules | Plan rules for batches, guard bypasses, and pins | 0000681, 0000701, 0000721 | minor | 0.197.0 | merged | plan | |
| 10 | 0000743-implement-preflight-and-linters | Implement runs the pre-flight and linters | 0000667, 0000702 | minor | 0.198.0 | merged | implement | |
| 11 | 0000744-runner-named-suites | The runner runs named suites | 0000726 | minor | 0.200.0 | merged | runner | |
| 12 | 0000745-late-reply-test-marker | The late-reply test waits on a marker | 0000718 | minor | 0.201.0 | merged | flaky | |
| 13 | 0000746-build-log-check-fixes | Build log check fixes | 0000680, 0000711, 0000731 | minor | 0.199.0 | merged | build-log | 10 |
| 14 | 0000747-ship-order-and-suite-reuse | Ship order and one full suite run | 0000723, 0000729, 0000730 | minor | 0.196.0 | merged | ship | |
| 15 | 0000748-advance-waits-for-pipeline | I-D Advance waits for the pipeline and fixes ids | 0000670, 0000690, 0000693, 0000715 | minor | 0.205.0 | merged | ship | |
| 16 | 0000749-hook-rejects-ready-without-file | A hook rejects a Ready reply with no ready file | 0000691 | minor | 0.203.0 | merged | hooks | |
| 17 | 0000750-ship-fails-weakened-manifest | Ship fails a weakened doc manifest | 0000725 | minor | 0.204.0 | merged | docs | |
| 18 | 0000751-ci-runs-langfuse-client-tests | CI runs the real Langfuse client tests | 0000720 | minor | 0.206.0 | merged | eval | |
| 19 | 0000752-codex-real-run | Verify the Codex setup with a real run | 0000699 | minor | 0.208.0 | merged | codex | |
| 20 | 0000753-trace-process-reference | Trace each process reference step to a rule | 0000728 | minor | 0.209.0 | merged | docs | 1-19 |
| 21 | 0000840-driver-watcher-report-stops | Driver and watcher report every stop and suite | 0000841, 0000794, 0000798, 0000818, 0000823, 0000824, 0000825, 0000826, 0000837, 0000838 | minor | 0.210.0 | merged | driver | 20 |
| 22 | 0000842-docs-current-guards-cover-writes | Docs stay current and guards cover step writes | 0000843, 0000806, 0000829, 0000830, 0000831, 0000832, 0000833, 0000834, 0000839 | minor | 0.211.0 | merged | docs | 20-21 |

## Merges

The merge queue adds one row for each step it merges. See the merge queue section of the roadmap standards.

| Step | PR | Merge commit | Version | Merged at |
|------|----|--------------|---------|-----------|
| 2 | #310 | tag v0.190.0 | 0.190.0 | 2026-12-05T02:48:06Z |
| 5 | #311 | tag v0.191.0 | 0.191.0 | 2026-12-05T03:08:40Z |
| 3 | #312 | tag v0.192.0 | 0.192.0 | 2026-12-05T03:28:31Z |
| 1 | #313 | tag v0.193.0 | 0.193.0 | 2026-12-05T03:42:10Z |
| 8 | #314 | tag v0.194.0 | 0.194.0 | 2026-12-05T04:13:04Z |
| 6 | #315 | tag v0.195.0 | 0.195.0 | 2026-12-05T05:36:01Z |
| 14 | #316 | tag v0.196.0 | 0.196.0 | 2026-12-05T06:30:43Z |
| 9 | #317 | tag v0.197.0 | 0.197.0 | 2026-12-05T06:57:49Z |
| 10 | #318 | tag v0.198.0 | 0.198.0 | 2026-12-05T07:26:19Z |
| 13 | #320 | tag v0.199.0 | 0.199.0 | 2026-12-05T10:31:57Z |
| 11 | #321 | tag v0.200.0 | 0.200.0 | 2026-12-05T10:58:26Z |
| 12 | #322 | tag v0.201.0 | 0.201.0 | 2026-12-05T11:14:05Z |
| 4 | #319 | tag v0.202.0 | 0.202.0 | 2026-12-06T02:43:25Z |
| 16 | #323 | tag v0.203.0 | 0.203.0 | 2026-12-06T03:36:47Z |
| 17 | #325 | tag v0.204.0 | 0.204.0 | 2026-12-06T04:31:22Z |
| 15 | #324 | tag v0.205.0 | 0.205.0 | 2026-12-06T05:01:50Z |
| 18 | #326 | tag v0.206.0 | 0.206.0 | 2026-12-06T05:17:42Z |
| 7 | #327 | tag v0.207.0 | 0.207.0 | 2026-12-06T06:36:11Z |
| 19 | #330 | tag v0.208.0 | 0.208.0 | 2026-12-06T13:28:06Z |
| 20 | #331 | tag v0.209.0 | 0.209.0 | 2026-12-06T15:41:48Z |
| 21 | #333 | tag v0.210.0 | 0.210.0 | 2026-12-09T06:03:00Z |
| 22 | #335 | tag v0.211.0 | 0.211.0 | 2026-12-09T08:22:48Z |
