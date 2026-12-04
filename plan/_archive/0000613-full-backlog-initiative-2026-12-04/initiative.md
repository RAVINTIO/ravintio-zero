---
title: "Initiative: 0000613 - full backlog"
summary: "Builds all open backlog entries in 37 steps, with the 0000544 retrospective fixes first and governed living docs last, four at a time."
status: "delivered"  # proposed | charted | active | delivered | blocked
---
# Initiative: 0000613 - full backlog

**Goal:** Build every open backlog entry. The 0000544 retrospective fixes and the high-priority queue fixes come first. Pipeline text fixes and the larger features follow. Governed living docs and the process reference come last, so they describe Zero after every other change.

**Branch:** initiative/0000613-full-backlog

**Status:** delivered

**Position:** 38

**Step CI fixes:** allowed

**Concurrency:** 4

## Chart answers

The human asked on 2026-11-28 to "Add all backlog entries to the initiative". The human confirmed the chart the same day with "Go".

- The coordinator closed entry 0000584. Step 38 of initiative 0000544 delivered it in the revised scope of ADR-0352.
- The coordinator closed entry 0000220. The human chose the repeatable test in 0000221 over that manual check.
- Entries 0000590 and 0000596 ask for the same plan change, so step 14 builds both.
- The confirmation approves the guard widening for 0000586 in `## Decisions`.
- On 2026-11-28 the human added steps 31 and 32 for governed living docs. The human chose to keep ADRs in `docs/adr/` under a `decision record` manifest.
- On 2026-11-29 the human changed `**Step CI fixes:**` from `stop` to `allowed`, after step 2 stopped on a CI failure inside its own scope.
- On 2026-11-29 the human added steps 33 to 37 for entries 0000648 to 0000652, and approved the `gate-write` widening in 0000649.
- The confirmation approves the sharpened outcome for 0000174 below. It is now the `## Wanted outcome` section of that entry.

| Entry | Wanted outcome and check |
|-------|--------------------------|
| 0000174 | The runner runs locally on request, never in CI, on the maintainer's Claude account. One command runs at least 3 fixed briefs and prints a score per brief. |

## Stop conditions

- A step prints `Blocked:` or `Question:`, or exits without merging after its resumes.
- CI fails twice on one step PR after the step's own fix, or the fix needs a change outside the step's scope.
- A planned human stop in step 27 or step 30.
- A replay conflict at delivery that no admin fold clears.

## Schema changes

**Unpredicted additive changes:** stop

| Step | Component | Change | Kind |
|------|-----------|--------|------|
| 1-30 | none | none | none |
| 31 | none | none | none |
| 32 | none | none | none |
| 33 | none | none | none |
| 34 | none | none | none |
| 35 | none | none | none |
| 36 | none | none | none |
| 37 | none | none | none |

## Dependencies

| Step | Name | Kind | Purpose |
|------|------|------|---------|
| 1-29 | none | none | none |
| 30 | `@langfuse/client` 6.2.0, `@langfuse/otel` 6.2.0, and `@langfuse/tracing` 6.2.0 npm packages | library | Send traces and scores from the evaluation runner |
| 30 | `@opentelemetry/api` 1.9.1, `core` 2.12.1, `sdk-trace-base` 2.12.1, `sdk-trace-node` 2.12.1, `exporter-trace-otlp-http` 0.223.2, and `otlp-exporter-base` 0.223.2 npm packages | library | Export the traces over OpenTelemetry |
| 30 | Langfuse web, worker, and AI gateway images | service | Self-hosted Langfuse v4 in Docker Compose on the maintainer's machine |
| 30 | Postgres image | service | Langfuse v4 storage |
| 30 | ClickHouse image | service | Langfuse v4 trace storage |
| 30 | Redis image | service | Langfuse v4 queue and cache |
| 30 | MinIO image | service | Langfuse v4 blob storage |
| 31 | none | none | none |
| 32 | none | none | none |
| 33 | none | none | none |
| 34 | none | none | none |
| 35 | none | none | none |
| 36 | none | none | none |
| 37 | none | none | none |

## Decisions

| Step | Fork | Pre-approved answer | Bump effect |
|------|------|---------------------|-------------|
| 1-30 | Confirmation: setup rerun at each `Setup:` stop | Run the exact command `ravintio-zero/setup.sh claude-code --strict-orchestrator`. If the command differs in any way, stop for the human. | none |
| 1-30 | The step PR conflicts after ship archived the run | Restore `design.md` and `build-log.md` from `plan/_archive/{feature-id}-{date}/` to `plan/current/`. Merge the initiative branch, log a `Rework:` line, push, and watch CI to green. Archive the run again, then write `ready`. | none |
| 1-30 | When to write `ready` | Only after `gh pr checks {n} --watch --fail-fast` shows every check passed on the PR head, and only after ship archived `plan/current/` | none |
| 1-30 | A test pins text that the step edits | Update the pin in the same step and log a `Rework:` line. After step 16 merges, log a `Pin update:` line instead when the plan names the suite. | none |
| 1-30 | Pack edits | Edit `src/ravintio-zero/` and mirror each change to `ravintio-zero/`. A new test goes in both test trees. Run suites from the repo root. | none |
| 1-11 | Known baseline failures | `test-0000037-req-004-remove-old-folder.sh`, `test-0000318-req-004-merge-guard-pinned.sh`, and `test-0000450-req-004-report-format.sh` fail in a clean clone. They are not new failures. Step 12 fixes them. | none |
| 1-30 | A docs unit has no failing test, so `build-log-check.mjs` finds no `RED:` or `GREEN:` for it | Log a `RED:` and a `GREEN:` line for the unit at the real time. Each line says the unit has no executable check. The `GREEN:` line names the check that passed. Never state a test run that did not happen. | none |
| 1-30 | A full local suite run passes the tool time limit | Run the suites for the files the step touches, with a background `timeout` of 7200000. Leave the full run to CI and say so in the P3 report. | none |
| 1-30 | `mktemp` fails or a suite workspace path is empty | Stop with a `Blocked:` line that names the suite. Never commit files that a suite wrote into the repo. | none |
| 3 | A conflict hunk is not a `Last updated:` line or rows that both sides added | The queue stops as it does now | none |
| 8 | The live probe fails on the installed Claude Code version | Ship the sandbox behind `RAVINTIO_STEP_SANDBOX=1`, off by default, and record the probe result in an ADR-0352 revision | none |
| 8 | The live probe needs a real push | Push a throwaway branch named `probe/{feature-id}` and delete it in the same run | none |
| 16 | Widening: `build-log-check.mjs` passes a `Pin update:` line with no postmortem (0000586) | Approved by the human on 2026-11-28. The check passes the line only when the plan names the pinned suite. Every `Rework:` line still needs a postmortem. | none |
| 26 | The style test finds many existing hits | Fix each hit that the step can test. List each other hit as reviewed with a reason. | none |
| 27 | Confirmation: model calls on the human's OpenAI account and the hand-made trust record (0000221) | Human stop: the step waits at P3 for the human to create the trust record and approve the run | none |
| 29 | Where the evaluation runner runs and who pays (0000174) | Locally on request, never in CI, on the maintainer's Claude account | none |
| 30 | Confirmation: Langfuse keys and model calls (0000254) | Human stop: the step waits at P3 for the human to set the keys and approve the run. Keys stay in the environment and out of every file and log. | none |
| 37 | Widening: `gate-write` accepts a component path with no `/` as a repo-root file, and resolves a path after a `cd` in the same command (0000649) | Approved by the human on 2026-11-29. The hook allows only paths the design lists. | none |
| 34 | Where the approval lands (0000650) | The coordinator commits the approval on the step's `feat/` branch in its worktree before the restart | none |
| 31 | Where ADRs live (0000645) | Keep `docs/adr/` under one manifest of type `decision record`. ADRs are append-only and exempt from the as-is rule. Chosen by the human on 2026-11-28. | none |
| 31 | Manifest format | A strict YAML subset that `docs-check.mjs` parses with no package | none |
| 31 | An existing doc cannot meet the STE limits without losing facts | Split it into more docs, each with its own manifest | none |
| 32 | The flow needs more steps than the manifest limit | Raise the limit in the manifest and keep one sentence per step | none |
| 33 | none | none | none |
| 34 | none | none | none |
| 35 | none | none | none |
| 36 | none | none | none |
| 37 | none | none | none |

## Baselines

| Step | Target | Baseline | Source |
|------|--------|----------|--------|
| 1-30 | none | none | none |
| 31 | none | none | none |
| 32 | none | none | none |
| 33 | none | none | none |
| 34 | none | none | none |
| 35 | none | none | none |
| 36 | none | none | none |
| 37 | none | none | none |

## Criteria

| Step | Criterion | Noise and margin | Checked in |
|------|-----------|------------------|------------|
| 1-30 | The full suite passes apart from the known baseline failures | Known flaky: `test-0000169-req-003` and `test-0000040-req-002-003` under parallel shards | CI |
| 8 | The live probe reports push, `mktemp`, and blocked-write results | Depends on the installed Claude Code version | local |
| 21 | A step's P0 baseline with the named command ends in under 5 minutes | Run time varies with machine load. The margin is wide. | local |
| 27 | The Codex end-to-end test prints pass or fail for each check | Depends on the installed `codex`, 0.163.0 at chart | local |
| 30 | One Langfuse trace per brief, tagged with skill, commit, and model | none | local |
| 31 | none | none | none |
| 32 | none | none | none |
| 33 | none | none | none |
| 34 | none | none | none |
| 35 | none | none | none |
| 36 | none | none | none |
| 37 | none | none | none |

## P1 skips

| Step | Skip P1 | Reason |
|------|---------|--------|
| 1-30 | no | Every step changes a script, a skill with a test, or a test |
| 31 | no | The step adds a hook, a script, and tests |
| 32 | no | The step adds a doc and a test |
| 33 | no | The step changes a script, a skill with a test, or a test |
| 34 | no | The step changes a script, a skill with a test, or a test |
| 35 | no | The step changes a script, a skill with a test, or a test |
| 36 | no | The step changes a script, a skill with a test, or a test |
| 37 | no | The step changes a script, a skill with a test, or a test |

## Steps

| Step | Feature id | Title | Backlog entries | Bump | Version | Status | Lane | After |
|------|------------|-------|-----------------|------|---------|--------|------|-------|
| 1 | 0000614-step-temp-variable | Step scratch uses RAVINTIO_STEP_TMP | 0000608 | minor | 0.155.0 | merged | driver | |
| 2 | 0000615-queue-refuses-unarchived-plan | Queue refuses a step PR with plan/current | 0000607 | minor | 0.162.0 | merged | queue | |
| 3 | 0000616-queue-resolves-living-docs | Queue resolves living doc conflicts | 0000598 | minor | 0.166.0 | merged | queue | 2 |
| 4 | 0000617-build-log-marker-order | Build log check rejects out-of-order markers | 0000609 | minor | 0.153.0 | merged | build-log | |
| 5 | 0000618-cleanup-keeps-dirty-worktrees | Cleanup keeps worktrees with unsaved work | 0000610 | minor | 0.164.0 | merged | cleanup | |
| 6 | 0000619-activate-accepts-early-branch | Activation accepts an early initiative branch | 0000612 | minor | 0.165.0 | merged | activate | |
| 7 | 0000620-scan-cause-anchor-edits | Plan scan cause for anchor edits | 0000606 | minor | 0.157.0 | merged | scan | |
| 8 | 0000621-working-step-sandbox | Opt-in step sandbox tested live | 0000611 | minor | 0.158.0 | merged | driver | 1 |
| 9 | 0000622-restart-refreshes-stale-worktree | Restarted step refreshes a stale worktree | 0000599 | minor | 0.167.0 | merged | driver | 8 |
| 10 | 0000623-seven-digit-adr-collisions | ID collisions accept seven-digit ADR ids | 0000600 | minor | 0.170.0 | merged | queue | 3 |
| 11 | 0000624-setup-ignores-initiative-ack | Setup ignores the initiative ack in consumers | 0000604 | minor | 0.160.0 | merged | setup | |
| 12 | 0000625-clean-clone-suite-gaps | Clean-clone suites set up what they need | 0000585 | minor | 0.172.0 | merged | suites | |
| 13 | 0000626-background-suite-timeout | Background suite runs pass a long timeout | 0000601 | minor | 0.154.0 | merged | p0-text | |
| 14 | 0000627-plan-names-both-test-trees | Plan lists both test trees for a new test | 0000590, 0000596 | minor | 0.161.0 | merged | scan | 7 |
| 15 | 0000628-scan-cause-renumbered-list | Plan scan cause for a renumbered list | 0000594 | minor | 0.169.0 | merged | scan | 14 |
| 16 | 0000629-pin-update-marker | Pin update marker needs no postmortem | 0000586 | minor | 0.163.0 | merged | build-log | 4 |
| 17 | 0000630-marker-insert-position | Marker script inserts inside the phase block | 0000593 | minor | 0.171.0 | merged | build-log | 16 |
| 18 | 0000631-sentinel-own-call | P0 writes the sentinel in its own call | 0000587 | minor | 0.156.0 | merged | p0-text | 13 |
| 19 | 0000632-design-first-root-paths | P0 writes design.md first with root paths | 0000588 | minor | 0.159.0 | merged | p0-text | 18 |
| 20 | 0000633-monitor-expiry-rearm | Name the monitor expiry and re-arm | 0000591 | minor | 0.168.0 | merged | p0-text | 19 |
| 21 | 0000634-fast-baseline-command | Named fast baseline command | 0000603 | minor | 0.175.0 | merged | p0-text | 20 |
| 22 | 0000635-commit-p3-reports | Commit P3 reports as each one lands | 0000595 | minor | 0.181.0 | merged | p0-text | 21 |
| 23 | 0000636-ship-literal-add-paths | Ship archive writes literal git add paths | 0000589 | minor | 0.174.0 | merged | ship | |
| 24 | 0000637-empty-input-criterion | Empty-input prompt in the requirement template | 0000602 | minor | 0.173.0 | merged | template | |
| 25 | 0000638-refuse-boot-file-link | Setup refuses a link at a boot file path | 0000592 | minor | 0.177.0 | merged | setup | 11 |
| 26 | 0000639-grep-q-pipefail-check | Style test for grep -q under pipefail | 0000597 | minor | 0.182.0 | merged | alone | 1-25 |
| 27 | 0000640-codex-end-to-end-test | Codex end-to-end setup test | 0000221 | minor | 0.186.0 | merged | setup | 26 |
| 28 | 0000641-local-web-console | Optional local web console | 0000605 | minor | 0.184.0 | merged | console | 26 |
| 29 | 0000642-skill-evaluation-suite | Skill evaluation suite | 0000174 | minor | 0.185.0 | merged | eval | 26 |
| 30 | 0000643-langfuse-skill-evaluation | Langfuse skill evaluation | 0000254 | minor | 0.187.0 | merged | eval | 29 |
| 31 | 0000644-governed-living-docs | Governed living docs with doc manifests | 0000645 | minor | 0.188.0 | merged | alone | 1-30 |
| 32 | 0000646-how-zero-works | How Zero works process reference | 0000647 | minor | 0.189.0 | merged | docs | 31 |
| 33 | 0000653-rule-7-done-field-order | Rule 7 reads Done fields in any order | 0000648 | minor | 0.176.0 | merged | build-log | 17 |
| 34 | 0000655-route-approval-to-stopped-step | Route a human approval to a stopped step | 0000650 | minor | 0.178.0 | merged | driver | 9 |
| 35 | 0000657-retrospective-in-every-step | Ship writes a retrospective in every step | 0000651 | minor | 0.180.0 | merged | ship | 23 |
| 36 | 0000659-activate-waits-for-first-check | Activation waits for the first CI check | 0000652 | minor | 0.179.0 | merged | activate | 6 |
| 37 | 0000661-gate-write-bare-root-filename | gate-write accepts a bare root filename | 0000649 | minor | 0.183.0 | merged | p0-text | 22 |

## Merges

The merge queue adds one row for each step it merges. See the merge queue section of the roadmap standards.

| Step | PR | Merge commit | Version | Merged at |
|------|----|--------------|---------|-----------|
| 4 | #268 | tag v0.153.0 | 0.153.0 | 2026-11-29T09:57:54Z |
| 13 | #269 | tag v0.154.0 | 0.154.0 | 2026-11-29T10:10:15Z |
| 1 | #271 | tag v0.155.0 | 0.155.0 | 2026-11-29T10:32:23Z |
| 18 | #273 | tag v0.156.0 | 0.156.0 | 2026-11-29T11:07:32Z |
| 7 | #274 | tag v0.157.0 | 0.157.0 | 2026-11-29T11:35:48Z |
| 8 | #275 | tag v0.158.0 | 0.158.0 | 2026-11-29T11:51:14Z |
| 19 | #276 | tag v0.159.0 | 0.159.0 | 2026-11-29T13:33:26Z |
| 11 | #277 | tag v0.160.0 | 0.160.0 | 2026-11-29T13:44:43Z |
| 14 | #278 | tag v0.161.0 | 0.161.0 | 2026-11-29T14:03:10Z |
| 2 | #270 | tag v0.162.0 | 0.162.0 | 2026-11-29T19:31:42Z |
| 16 | #281 | tag v0.163.0 | 0.163.0 | 2026-11-29T20:18:47Z |
| 5 | #279 | tag v0.164.0 | 0.164.0 | 2026-11-29T20:30:08Z |
| 6 | #282 | tag v0.165.0 | 0.165.0 | 2026-11-29T20:43:00Z |
| 3 | #283 | tag v0.166.0 | 0.166.0 | 2026-11-29T21:10:05Z |
| 9 | #285 | tag v0.167.0 | 0.167.0 | 2026-11-29T21:29:04Z |
| 20 | #280 | tag v0.168.0 | 0.168.0 | 2026-11-29T21:51:10Z |
| 15 | #284 | tag v0.169.0 | 0.169.0 | 2026-11-29T22:05:40Z |
| 10 | #287 | tag v0.170.0 | 0.170.0 | 2026-11-29T22:22:28Z |
| 17 | #288 | tag v0.171.0 | 0.171.0 | 2026-11-29T22:35:05Z |
| 12 | #286 | tag v0.172.0 | 0.172.0 | 2026-11-29T22:59:57Z |
| 24 | #291 | tag v0.173.0 | 0.173.0 | 2026-11-29T23:33:58Z |
| 23 | #290 | tag v0.174.0 | 0.174.0 | 2026-11-29T23:46:34Z |
| 21 | #289 | tag v0.175.0 | 0.175.0 | 2026-11-29T23:59:53Z |
| 33 | #293 | tag v0.176.0 | 0.176.0 | 2026-11-30T01:57:22Z |
| 25 | #292 | tag v0.177.0 | 0.177.0 | 2026-11-30T02:11:21Z |
| 34 | #294 | tag v0.178.0 | 0.178.0 | 2026-11-30T03:16:17Z |
| 36 | #295 | tag v0.179.0 | 0.179.0 | 2026-11-30T03:30:38Z |
| 35 | #296 | tag v0.180.0 | 0.180.0 | 2026-11-30T03:57:16Z |
| 22 | #297 | tag v0.181.0 | 0.181.0 | 2026-11-30T04:24:50Z |
| 26 | #298 | tag v0.182.0 | 0.182.0 | 2026-11-30T05:36:46Z |
| 37 | #299 | tag v0.183.0 | 0.183.0 | 2026-11-30T06:09:45Z |
| 28 | #300 | tag v0.184.0 | 0.184.0 | 2026-11-30T07:09:22Z |
| 29 | #301 | tag v0.185.0 | 0.185.0 | 2026-11-30T07:59:38Z |
| 27 | #302 | tag v0.186.0 | 0.186.0 | 2026-11-30T08:25:14Z |
| 30 | #304 | tag v0.187.0 | 0.187.0 | 2026-12-04T05:08:24Z |
| 31 | #305 | tag v0.188.0 | 0.188.0 | 2026-12-04T06:48:50Z |
| 32 | #306 | tag v0.189.0 | 0.189.0 | 2026-12-04T08:24:47Z |
