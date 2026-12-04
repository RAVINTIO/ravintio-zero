---
title: "Retrospective: 2026-12-04 - Initiative 0000613 full backlog"
summary: "A blameless review of initiative 0000613, which merged 37 steps in 5 days, and the changes it files."
status: "open"  # open | closed
---
# Retrospective: 2026-12-04 - Initiative 0000613 full backlog

> Path: `plan/retrospectives/0000613-full-backlog-initiative-2026-12-04.md`. Written by `ravintio-retrospective`.
> Blameless: a cause names a gap in a process, check, standard, or tool. Never name a person or an agent.
> Copy no credential from a log. Name the file and the line instead.

**Mode:** initiative
**Subject:** 0000613-full-backlog
**Date:** 2026-12-04

## Summary

All 37 charted steps merged, at versions 0.153.0 to 0.189.0, between 2026-11-29 and 2026-12-04. 34 steps merged within 23 hours. Step 30 then waited 3.7 days at a human stop for a live Langfuse run, and the last three steps took a further 5 hours.

## What helped

- Four steps at a time, in lanes, merged 34 steps between 10:03 on 2026-11-29 and 08:16 on 2026-11-30 (`plan/_archive/0000613-full-backlog-initiative-2026-12-04/initiative.md`, `## Steps` and `**Concurrency:** 4`).
- Queue items routed each human decision to a running or stopped step, with no step edited by the coordinator. Eight steps closed a stop or took a scope change this way. They were steps 2, 12, 15, 20, 22, 27, 30, and 31 (`Resolved:` lines in the archived build logs).
- Step 34 added `rm-approval-route`, and steps 27 and 30 then used it the same day. Each human answer landed as a `Resolved:` line on the step branch before the restart (`0000655-route-approval-to-stopped-step`, commits `7d19cc5b`, `4910610e`, and `830a91c2`).
- The merge queue renumbered colliding ADR and backlog ids at merge, as on PR #280 (`plan/_archive/0000633-monitor-expiry-rearm-2026-11-29/build-log.md`, `Resolved:` line at 21:44:20).
- Step 30's security review caught its own `gate-write` fix widening two forms before the PR. The final hook checks each target in both folders, so the restore can add a block but never remove one (`plan/postmortems/2026-11-30-guard-fix-widened-two-forms.md`).

## What slowed the work

- Check 11 of `build-log-check.mjs` stopped steps 2, 12, and 22 at P4 on batched units with a shared RED or GREEN time. Each needed the same unit merge (`Resolved:` lines in the archives of 0000615, 0000625, and 0000635).
- Check 10 counted commits that arrived through a base merge, and it stopped steps 12 and 15 until step 15 fixed the check (`plan/postmortems/2026-11-29-check-10-counts-merged-base-commit.md`).
- Step 30's chart row named the `langfuse` v3 SDK, but the runbook cloned Langfuse `main`, which was v4. The first paid live run uploaded no trace, and the runner still exited 0 (`plan/postmortems/2026-12-04-old-client-and-silent-upload-failure.md`).
- Neither live eval scored a brief. The brief runs stopped at P0, and the runner scored the open plan that the clone already held (`plan/postmortems/2026-12-04-eval-scored-runs-that-built-nothing.md`, backlog entries 0000722 and 0000724).
- Step 30's first runbook used bash-only `read -rsp` and said to run `npm ci` from the wrong folder. Both failed in zsh on the human's machine (queue item `langfuse-runbook-zsh-and-folder`, test `test-0000643-req-008-runbook-shells.sh`).
- One flaky wait of 0.12 seconds in `test-0000320-req-004-final-reply-prefix.sh` failed CI on PR #292 and held the queue for about two hours (backlog entry 0000718).
- Sixteen backlog entries sat uncommitted in the main working tree. Each id clashed with a merged entry by delivery, and coordinator PR #303 renumbered them (backlog entry 0000732).
- Two steps wrote a build-log time later than the commit that added it (step 27 at P4, step 30 at P0). No check compares a logged time with its commit (backlog entry 0000731).

## Initiative questions

1. **Charted versus shipped.** The chart held 37 steps, each a minor bump, with versions left for the queue. All 37 merged as minor bumps. Merge order followed readiness, not chart order, so step 4 took 0.153.0 and step 32 took 0.189.0. Scope grew through the queue in three steps:
   - Step 30 took the `gate-write` subshell fix as REQ-005 and the Langfuse install runbook. It also moved to the v4 SDK packages at 6.2.0.
   - Step 31 widened the version policy to every dependency, and added a how-to manifest for the runbook.
   - Step 27 shipped with four criteria not verified, because the human waived the real Codex run.
2. **Repeated friction.**
   - Check 11 stops on batched units, 3 steps.
   - Check 10 false positives after a base merge, 2 steps.
   - Id collisions between parallel branches: ADRs, backlog ids on PR #280, and the 16 entries in PR #303.
   - Steps that ended a turn after queue work alone, with no `ready` file, at steps 2, 9, 34, and 35 (backlog entry 0000691).
3. **Stops and durations.** Most steps ran from P0 to merge in 1 to 4 hours. The stops were these:
   - Step 2: a CI fix approval and a check 11 unit merge, both resolved on 2026-11-29.
   - Steps 12, 15, and 22: check 10 or check 11 at P4, each resolved within the hour.
   - Step 20: a merge conflict in 5 files on PR #280, resolved by a queued fix.
   - Step 27: a P3 human stop for the Codex run, waived at 07:33 on 2026-11-30.
   - Step 30: a P3 human stop from 10:01 on 2026-11-30 to 03:22 on 2026-12-04. A v4 rework and a second stop at 04:39 followed, and it merged at 05:16.
   - A driver `Setup:` stop at 21:34 on 2026-11-29, cleared by the approved setup command.
4. **Tooling gaps.**
   - The watcher missed phase lines for some steps, replayed old commit lines, and read a rule name as a stop (backlog entries 0000687 and 0000717).
   - `initiative-status.mjs` reported 31 merged while the chart showed 34 (backlog entry 0000716).
   - The host monitor expires every 30 minutes and needs re-arming.
   - The auto-mode classifier denied a coordinator write to a step's `ready` file. A fresh step session wrote it instead.
   - The status script does not report uncommitted backlog entries (backlog entry 0000732).

## Keep

- Concurrency 4 with lanes and `After` lists. 34 of 37 steps merged in 23 hours with no lane conflict that blocked a merge (`initiative.md`, `## Steps`).
- Routing each human answer through a queue item or a `Resolved:` line on the step branch. No coordinator ran or edited a step (`rm-approval-route`, step 34).
- Fail-closed guard reviews in P3. Step 30 found and fixed its own guard widening before the PR (`plan/postmortems/2026-11-30-guard-fix-widened-two-forms.md`).

## Change

- Check a step's external versions against the latest release at chart time and at P1, before any paid live run. Step 31 shipped the rule. Entry 0000721 tracks the check against the target server.
- Make the eval runner score only the brief's own run, and fail a brief with no run folder (backlog entries 0000722 and 0000724, which overlap).
- Reject a build-log time later than its commit (backlog entry 0000731).
- Warn about uncommitted backlog entries during a run (backlog entry 0000732).

## Actions

| Change | Owner | Lives in | Verified by | Filed as |
|--------|-------|----------|-------------|----------|
| Reject a build-log time later than the commit that adds it | pack maintainers | `ravintio-zero/scripts/build-log-check.mjs` | fixture suite with a future-timed line | backlog entry 0000731, naming this retrospective |
| Warn about uncommitted backlog entries and renumber them from the base counter | pack maintainers | `ravintio-zero/scripts/initiative-status.mjs` | fixture suite with an untracked entry folder | backlog entry 0000732, naming this retrospective |
| Score only the brief's own run folder | pack maintainers | `ravintio-zero/scripts/eval-run.mjs` | stub clone suite | backlog entries 0000722 and 0000724 (filed by steps 30 and 31) |
| Check pinned versions against the target server before a live run | pack maintainers | `ravintio-zero/skills/ravintio-plan/SKILL.md` | P1 check line in the build log | backlog entry 0000721 (filed by step 30) |

Steps 18 (`0000631-sentinel-own-call`) and 21 (`0000634-fast-baseline-command`) have no run retrospective. Both merged before step 35 added a retrospective to every step's ship phase (`initiative-retro-check.mjs`).
