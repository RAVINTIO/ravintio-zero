---
title: "Initiative: 0000876 - Full open backlog"
summary: "Builds 117 open backlog entries in 29 steps, led by the skill line cap headroom fix."
status: "active"  # proposed | charted | active | delivered | blocked
---
# Initiative: 0000876 - Full open backlog

> Path: `plan/roadmap/{id}-{slug}/initiative.md` for a draft, one folder per draft. `{id}` is a
> zero-padded seven-digit number and `{slug}` is kebab-case. An active initiative lives at
> `plan/current-initiative/initiative.md`.

**Goal:** Build every open backlog entry that passes the chart clarity check. Step 1 frees skill line headroom first, because every skill file sits at the 1720-line cap. Step 29 runs last and alone, because it may touch most skill files.

**Branch:** initiative/0000876-full-open-backlog

**Status:** active

**Position:** 2

**Step CI fixes:** allowed

**Concurrency:** 4

## Chart answers

The human asked on 2026-12-12 to add the entire backlog. The human confirmed the chart on 2026-12-13 with "Go".

- The chart holds 117 of the 122 open entries. The parked entries 0000708 and 0000709 stay out.
- Five entries fail the clarity check and stay open in the backlog: 0000669, 0000694, 0000704, 0000791, and 0000799. Each lacks an observable condition, or offers two outcomes with no pick.
- No step widens a guard. Where an entry offers a widening option, the step takes the option that widens nothing. See `## Decisions`.
- Entries 0000707, 0000712, 0000769, 0000810, and 0000836 may already be done. P0 of their step checks each one.
- Three pairs ask for the same change, so their step builds each once: 0000686 and 0000703, 0000760 and 0000767, and 0000793 and 0000814.
- The confirmation approves three planned human stops: step 6 at P3, step 28 at P3, and step 29 at P1.

## Stop conditions

- A step prints `Blocked:` or `Question:`, or exits without merging after its resumes.
- CI fails twice on one step PR after the step's own fix, or the fix needs a change outside the step's scope.
- The planned human stops in steps 6, 28, and 29.
- A replay conflict at delivery that no admin fold clears.

## Schema changes

**Unpredicted additive changes:** stop

| Step | Component | Change | Kind |
|------|-----------|--------|------|
| 1-29 | none | none | none |

## Dependencies

| Step | Name | Kind | Purpose |
|------|------|------|---------|
| 1-29 | none | none | none |

## Decisions

| Step | Fork | Pre-approved answer | Bump effect |
|------|------|---------------------|-------------|
| 1-29 | Confirmation: setup rerun at each `Setup:` stop | Run the exact command `ravintio-zero/setup.sh claude-code --strict-orchestrator`. If the command differs in any way, stop for the human. | none |
| 1-29 | The step PR conflicts after ship archived the run | Restore `design.md` and `build-log.md` from `plan/_archive/{feature-id}-{date}/` to `plan/current/`. Merge the initiative branch, log a `Rework:` line, push, and watch CI to green. Archive the run again, then write `ready`. | none |
| 1-29 | When to write `ready` | Only after every check on the PR head has passed, including the `RAVINTIO Strict Pipeline` run, and only after ship archived `plan/current/` | none |
| 1-29 | A base merge brings an ADR number or backlog id that the step also took | Run `node ravintio-zero/scripts/id-collisions.mjs` and `node ravintio-zero/scripts/backlog-index.mjs` after the merge, then push | none |
| 1-29 | A test pins text that the step edits | Update the pin in the same step. Log a `Pin update:` line when the plan names the suite, and a `Rework:` line otherwise. | none |
| 1-29 | Pack edits | Edit `src/ravintio-zero/` and mirror each change to `ravintio-zero/`. A new test goes in both test trees. Run suites from the repo root. | none |
| 1-29 | Two or more units run in one inline batch with one `RED:` time | Plan them as one unit. If check 11 still stops P4, merge the units in the build log and log a `Rework:` line. | none |
| 1-29 | A docs unit has no failing test, so `build-log-check.mjs` finds no `RED:` or `GREEN:` for it | Log a `RED:` and a `GREEN:` line for the unit at the real time. Each line says the unit has no executable check. Never state a test run that did not happen. | none |
| 1-29 | A build-log time | Read the clock with `date` before each line. Never log a time later than the commit that adds it. | none |
| 1-29 | A full local suite run passes the tool time limit | Run the suites for the files the step touches, with a background `timeout` of 7200000. Leave the full run to CI and say so in the P3 report. | none |
| 1-29 | `mktemp` fails or a suite workspace path is empty | Stop with a `Blocked:` line that names the suite. Never commit files that a suite wrote into the repo. | none |
| 1-29 | A hook blocks a command | Read `ravintio-zero/standards/hook-enforcement.md`. Use the Write tool for file content. Never reword, split, encode, or reorder a command to get past the hook. Otherwise log `Blocked:` and stop. | none |
| 1-29 | A pinned dependency | Use the latest release. Never pin an older major or add a bridge package. | none |
| 1-29 | An entry offers an option that widens a guard or a check | Take the option that widens nothing. If no such option meets the entry, stop with a `Question:` line. | none |
| 1-29 | An entry is already done | Close it in P0 with the commit that fixed it, and build the rest of the step | none |
| 1-29 | A step adds skill lines past the cap | Free the lines in the same skill first. Never raise the cap. | none |
| 1 | How to free skill line headroom (0000787) | Move rule text into reference files that the skill already points to. Keep every rule anchor. | none |
| 4 | 0000822 asks to relax I-D Advance item 7 | Keep "push nothing" after a failed check. Fix the closing push wait only. If the fix needs the rule relaxed, stop with a `Question:` line. | none |
| 6 | Widening the shared file list (0000872) | Human stop: build the resolver change and its suites, then stop at P3 before any file joins `shared-files.mjs`. The human approves each file. | none |
| 9 | Strict mode on a clean clone run or a task notification (0000789, 0000802) | Keep `strict-mode` able to block. Give a clearer message and add no quiet path. | none |
| 10 | Scratch fixtures and quoted `git add` text (0000779, 0000682, 0000683) | Keep `block-forced-add` and `gate-write` as strict as today. Add advice text and a fixture helper scoped to the suite scratch folder. Still block `sh -c` and `eval`. | none |
| 17 | Batched units and inline docs units (0000850, 0000871, 0000873) | Keep `build-log-check.mjs` checks 7 and 11. Log each unit on its own lines. | none |
| 20 | Prose rule changes (0000705, 0000727) | Keep each prose rule as strict as today. Share code only. Prose baseline counts must not fall. | none |
| 22 | A list conflict on forced doc edits (0000792) | Keep the queue stop. Add the lane rule at Chart. | none |
| 26 | Confirmation: the required Langfuse client check (0000817) | The step changes the workflow only. The human adds the required check to the ruleset after delivery. | none |
| 27 | A live paid eval run (0000771, 0000772) | None in this step. Stub clones verify the isolation. The human may run a live eval after delivery. | none |
| 28 | Confirmation: Codex model calls and the trust record (0000846) | Human stop: the step waits at P3 for the human to create the trust record and approve up to 2 model calls | none |
| 29 | Scope of the token cut (0000844) | Human stop: P0 drafts the slices, then stops at P1 with a `Question:` line. The human picks the first slice. No paid run without the human. | none |

## Baselines

| Step | Target | Baseline | Source |
|------|--------|----------|--------|
| 1-28 | none | none | none |
| 29 | Fewer input tokens in a Zero run | Set at P1 after the human picks the slice | none at Chart |

## Criteria

| Step | Criterion | Noise and margin | Checked in |
|------|-----------|------------------|------------|
| 1-29 | The full suite passes | none known | CI |
| 1 | The skill files total fewer lines than the cap, with room for the later steps | Line counts are exact | local |
| 26 | The Windows shards finish within the CI duration threshold | Runner time varies by run. Compare against several recent runs. | CI |

## P1 skips

| Step | Skip P1 | Reason |
|------|---------|--------|
| 1-29 | no | Every step changes a script, a hook, a test, or skill text with a suite |

## Steps

| Step | Feature id | Title | Backlog entries | Bump | Version | Status | Lane | After |
|------|------------|-------|-----------------|------|---------|--------|------|-------|
| 1 | 0000877-skill-line-cap-leaves-headroom | Skill line cap leaves headroom | 0000787 | minor | 0.212.0 | merged | cap | |
| 2 | 0000878-stop-lines-and-the-step-lifecycle | Stop lines and the step lifecycle | 0000854, 0000866, 0000869 | minor | | pending | driver | 1 |
| 3 | 0000879-watcher-and-status-reads | Watcher and status reads | 0000716, 0000717, 0000754, 0000756, 0000696 | minor | | pending | driver | 1 |
| 4 | 0000880-closing-push-waits-for-the-pipeline-run | Closing push waits for the pipeline run | 0000822, 0000815, 0000812 | minor | 0.213.0 | merged | merge | 1 |
| 5 | 0000881-queue-check-reads-and-recovery | Queue check reads and recovery | 0000855, 0000678, 0000689, 0000827 | minor | | pending | merge | 1 |
| 6 | 0000882-shared-files-cover-common-conflicts | Shared files cover common conflicts | 0000872, 0000813, 0000801 | minor | | pending | merge | 1 |
| 7 | 0000883-ids-stay-unique-during-a-run | Ids stay unique during a run | 0000867, 0000811, 0000775, 0000777 | minor | 0.214.0 | merged | ids | 1 |
| 8 | 0000884-adr-renumber-covers-every-reference | ADR renumber covers every reference | 0000836, 0000800, 0000810 | minor | 0.220.0 | merged | ids | 1 |
| 9 | 0000885-refused-writes-and-strict-mode | Refused writes and strict mode | 0000803, 0000789, 0000802, 0000769 | minor | 0.215.0 | merged | guards | 1 |
| 10 | 0000886-guard-advice-and-hook-false-positives | Guard advice and hook false positives | 0000766, 0000779, 0000682, 0000683 | minor | 0.221.0 | merged | guards | 1 |
| 11 | 0000887-plan-scan-causes-for-anchors-and-living-docs | Plan scan causes for anchors and living docs | 0000757, 0000762, 0000768, 0000783, 0000784, 0000849 | minor | 0.216.0 | merged | scan | 1 |
| 12 | 0000888-plan-scan-causes-for-doc-readers-and-pins | Plan scan causes for doc readers and pins | 0000828, 0000856, 0000864, 0000676, 0000700 | minor | 0.222.0 | merged | scan | 1 |
| 13 | 0000889-plan-rules-for-inputs-and-permissions | Plan rules for inputs and permissions | 0000755, 0000765, 0000770, 0000782, 0000774, 0000786 | minor | 0.217.0 | merged | plan | 1 |
| 14 | 0000890-plan-rules-for-guards-and-p3-runs | Plan rules for guards and P3 runs | 0000796, 0000805, 0000809, 0000816, 0000821 | minor | 0.223.0 | merged | plan | 1 |
| 15 | 0000891-build-log-mark-script-and-template | Build log mark script and template | 0000664, 0000671, 0000673, 0000712, 0000759, 0000780 | minor | | pending | buildlog | 1 |
| 16 | 0000892-build-log-check-ranges-and-suite-output | Build log check ranges and suite output | 0000764, 0000857, 0000865 | minor | | pending | buildlog | 1 |
| 17 | 0000893-implement-units-log-one-by-one | Implement units log one by one | 0000850, 0000871, 0000873, 0000788 | minor | | pending | buildlog | 1 |
| 18 | 0000894-docs-pass-and-validate-order | Docs pass and validate order | 0000793, 0000814, 0000785, 0000773, 0000776 | minor | 0.218.0 | merged | phases | 1 |
| 19 | 0000895-p0-start-order-and-baseline-timing | P0 start order and baseline timing | 0000668, 0000685, 0000714, 0000790 | minor | 0.224.0 | merged | phases | 1 |
| 20 | 0000896-prose-check-friction | Prose check friction | 0000686, 0000703, 0000695, 0000705, 0000727 | minor | 0.225.0 | merged | prose | 1 |
| 21 | 0000897-ship-template-and-test-writer-text | Ship, template, and test writer text | 0000820, 0000852, 0000851, 0000874, 0000781, 0000778 | minor | 0.226.0 | merged | text | 1 |
| 22 | 0000898-chart-checks | Chart checks | 0000819, 0000853, 0000713, 0000792 | minor | 0.219.0 | merged | chart | 1 |
| 23 | 0000899-archived-chart-paths-and-activation | Archived chart paths and activation | 0000835, 0000870, 0000795, 0000707 | minor | 0.227.0 | merged | chart | 1 |
| 24 | 0000900-doc-trigger-guards | Doc trigger guards | 0000807, 0000808, 0000804 | minor | 0.228.0 | merged | docs | 1 |
| 25 | 0000901-suite-fixes | Suite fixes | 0000760, 0000767, 0000761, 0000663, 0000666, 0000875, 0000797 | minor | 0.229.0 | merged | tests | 1 |
| 26 | 0000902-powershell-suites-and-ci-duration | PowerShell suites and CI duration | 0000758, 0000672, 0000679, 0000817 | minor | 0.230.0 | merged | ci | 1 |
| 27 | 0000903-eval-clone-isolation | Eval clone isolation | 0000771, 0000772 | minor | 0.231.0 | merged | eval | 1 |
| 28 | 0000904-codex-setup-in-a-fresh-project | Codex setup in a fresh project | 0000845, 0000868, 0000846 | minor | | pending | setup | 1 |
| 29 | 0000905-a-zero-run-reads-fewer-input-tokens | A Zero run reads fewer input tokens | 0000844 | minor | | pending | tokens | 1-28 |

## Merges

The merge queue adds one row for each step it merges. See the merge queue section of the roadmap standards.

| Step | PR | Merge commit | Version | Merged at |
|------|----|--------------|---------|-----------|
| 1 | #343 | tag v0.212.0 | 0.212.0 | 2026-12-13T03:42:07Z |
| 4 | #345 | tag v0.213.0 | 0.213.0 | 2026-12-13T12:44:03Z |
| 7 | #348 | tag v0.214.0 | 0.214.0 | 2026-12-13T13:22:13Z |
| 9 | #346 | tag v0.215.0 | 0.215.0 | 2026-12-13T13:37:36Z |
| 11 | #350 | tag v0.216.0 | 0.216.0 | 2026-12-15T05:03:45Z |
| 13 | #351 | tag v0.217.0 | 0.217.0 | 2026-12-15T06:48:30Z |
| 18 | #352 | tag v0.218.0 | 0.218.0 | 2026-12-15T08:41:26Z |
| 22 | #353 | tag v0.219.0 | 0.219.0 | 2026-12-15T10:32:03Z |
| 8 | #354 | tag v0.220.0 | 0.220.0 | 2026-12-15T12:25:07Z |
| 10 | #355 | tag v0.221.0 | 0.221.0 | 2026-12-15T14:47:25Z |
| 12 | #356 | tag v0.222.0 | 0.222.0 | 2026-12-15T16:40:14Z |
| 14 | #357 | tag v0.223.0 | 0.223.0 | 2026-12-15T17:46:05Z |
| 19 | #358 | tag v0.224.0 | 0.224.0 | 2026-12-15T19:09:42Z |
| 20 | #359 | tag v0.225.0 | 0.225.0 | 2026-12-15T20:17:08Z |
| 21 | #360 | tag v0.226.0 | 0.226.0 | 2026-12-15T22:27:08Z |
| 23 | #361 | tag v0.227.0 | 0.227.0 | 2026-12-16T00:47:17Z |
| 24 | #362 | tag v0.228.0 | 0.228.0 | 2026-12-16T02:35:54Z |
| 25 | #363 | tag v0.229.0 | 0.229.0 | 2026-12-16T03:56:07Z |
| 26 | #364 | tag v0.230.0 | 0.230.0 | 2026-12-16T06:10:28Z |
| 27 | #365 | tag v0.231.0 | 0.231.0 | 2026-12-16T08:10:14Z |
