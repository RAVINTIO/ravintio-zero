# Ship reference: step rules

> Read this file before Step 1, Step 5, Step 9, `## PRs into main`, or `## Initiative steps`. The ship `SKILL.md` points here from its Pack Index.

## Sequence

### Step 1: Changelog

<!-- rule: shp-changelog --> Write `plan/changelog/{feature-id}-{YYYY-MM-DD}.md`. Audience: PR reviewers, the what and why, not the execution trace.

```markdown
# Changelog ({feature-id}, {DD MMM YYYY})

**Feature:** {feature name from brief}
**Version:** {version}
**PR:** {pending, updated at Step 9}

## What changed
## Why
## Deviations
## Validation results
## Skipped phases
```

### Step 5: Build assessment

<!-- rule: shp-assessment-input --> Read the archived `build-log.md`. It is now the only copy. Write `build-report.md` into the same archive folder:

- <!-- rule: shp-assessment-contents --> The run speed from the build-log header.
- The `Suite run:` lines of the build log, with the baseline and P3 durations side by side.
- Agent counts, model tiers, and wall-clock time per phase. A phase with no `End` row reads `not recorded`.
- Parallelism used, and multi-task phases that ran sequentially.
- Self-corrections, with whether each was avoidable.
- One improvement suggestion per phase where warranted.
- The postmortems the run wrote to `plan/postmortems/`, by path, or `Postmortems: none`.
- <!-- rule: ship-inherited-failures --> The inherited failures from `baseline-failures.md` in the archive folder, one line each, or `Inherited failures: none`. Offer a backlog entry for each.

<!-- rule: shp-governance-metrics --> Then run `node ravintio-zero/scripts/workflow-metrics.mjs "{archive-folder}"` and append its output to `build-report.md`. If it exits non-zero, write `Workflow governance: not measured ({reason})` instead. The reason is `build log unreadable` or `thresholds invalid`, never a path or error text. A breach does not stop ship in either run mode.

<!-- rule: shp-no-fabrication --> Source every metric from the build log. Never infer or fabricate. If the build log shows no evidence of routing or parallelism, treat it as not applied.

<!-- rule: rm-ship-retro --> Last, run `ravintio-retrospective` in run mode. It writes the record to `plan/retrospectives/`. Append `Retrospective: {path}` to `build-report.md`. An initiative step needs a record. If the skill writes none, stop with `I-D Advance: Blocked: no retrospective record for the step`. Outside an initiative, append `Retrospective: none ({reason})` if the skill wrote no record. A missing record outside an initiative never blocks ship.

### Step 9: PR

<!-- rule: shp-pr-local-git-only --> If a local-git-only override is active in `ravintio-overrides/instructions/`, skip the question and output the description block. Otherwise, follow the run mode.

<!-- rule: orc-ship-pr-gated --> In `gated`, ask the human. Agreement follows rule `agree-explicit` in `ravintio-orchestrator/references/orchestrator-p0-coaching.md`.

```
P4 Ship: Version v{version} set. CI tags the merge commit on main.
Should I raise the PR, or will you?
  [1] Agent pushes + creates PR (git push + gh pr create)
  [2] I'll do it: give me the PR title and description
```

<!-- rule: orc-ship-pr-autonomous --> In `autonomous`, take option [1] without asking.

<!-- rule: shp-pr-title-body --> Title: `{feature-id}: {one-line summary}`. In an initiative step, the title is `{feature-id}: {Feature title}`. Here `{feature-id}` is the first 7 digits of the feature id, as in `0000392`. The title text comes from the step's `Title` column in `initiative.md`, because the squash carries it. The merge queue rejects any other form. Before `gh pr create`, run `node ravintio-zero/scripts/merge-queue.mjs title --step {n} --title "{title}"`, and fix the title if it fails. Body: summary bullets, key decisions, validation results, test plan. In `autonomous`, add an `## Acceptance evidence` section with the contents of the archived `acceptance-evidence.md`. Add the same `## Workflow governance` section from `build-report.md`, or the `Workflow governance: not measured ({reason})` line, in both run modes and for both PR options. A breach does not stop ship. PR bodies carry no AI attribution. Leave out `Generated with [Claude Code]` lines (with or without a robot emoji), `Co-Authored-By:` lines that name an AI tool, and `Claude-Session:` lines or claude.ai/code session links.

<!-- rule: shp-pr-attribution-check --> Before `gh pr create`, write the PR body to a temporary file and run `node ravintio-zero/scripts/check-attribution.mjs <file>` on it. If it fails, remove the attribution lines and rerun. If it still fails, stop in both run modes:

```
P4 Ship: Blocked: attribution line in the PR body.
```

<!-- rule: orc-ship-pr-credential-scan --> Also scan the PR body for credential patterns, such as `ghp_`, `github_pat_`, `AKIA`, `sk-`, `xox`, and `-----BEGIN` private-key headers. If one matches, stop in both run modes, and never print the value:

```
P4 Ship: Blocked: possible credential in {path}. Remove it or confirm it is not a secret.
```

Use `the PR body` as `{path}`.

The sentinel commit from Step 8 comes first. In option [1], push the branch only, then raise the PR:

<!-- rule: rm-ship-option1-commands -->
```bash
git push origin {branch}
gh pr create
```

<!-- rule: rm-ship-option1-capture --> In option [1], capture the PR number and URL, and update the changelog's `**PR:**` field.

<!-- rule: shp-ci-duration-marker --> When the CI wait ends, run `gh run view {run-id} --json startedAt,updatedAt`. Append `CI duration: {seconds}s (run {run-id}, {ISO-8601 timestamp})` to the archived `build-log.md` before Step 5. If `gh` returns no run, write no marker. An initiative step has no archive yet, so append the line to `plan/current/build-log.md` and commit it before Step 4.

<!-- rule: rm-ship-option2 --> In option [2], print the PR title and description. The human pushes the branch later. CI tags the merge commit on `main`. In the local-git-only case, print the tag commands for the human to run on the merge commit after merging. You may instead note that the CI `release-tag` job does it:

<!-- rule: rm-ship-local-tag-command -->
```bash
git tag v{version} -m "{feature-id}" {merge-commit}
git push origin v{version}
```

If a push or `gh pr create` fails, stop in both run modes. Report the exact error and do not retry with force:

```
P4 Ship: Blocked: {command} failed with {exact error}. Fix the remote or the credentials, then tell me to retry.
```

## PRs into main

A PR into `main` comes from a `chore/*`, `hotfix/*`, or `initiative/*` branch. Any other head fails the `squash-before-main` CI job.

- <!-- rule: shp-main-single-commit --> Before you ask the human to merge, the branch holds one commit on `origin/main`. Skip this for `initiative/*`.
- <!-- rule: shp-main-commit-title --> Title the commit per `ravintio-zero/standards/commit-standards.md` and name the PR number. List the squashed commit titles in the body.
- <!-- rule: shp-main-replacement-pr --> For `chore/*` or `hotfix/*` with more than one commit, cut a new branch from `origin/main` and build one squashed commit there. Raise a replacement PR. Close the old PR with a link to the new one, then delete the old branch.
- <!-- rule: shp-main-no-force-push --> You never force-push `main`, `initiative/*`, `feat/*`, `hotfix/*`, or `chore/*`. No branch history is rewritten in place.
- <!-- rule: shp-main-wait-ci --> Wait for green CI on the single-commit head before you ask the human to merge.

## Initiative steps

<!-- rule: rm-ship-initiative-intro --> When `plan/current-initiative/initiative.md` has `status: active`, read `ravintio-zero/standards/roadmap-standards.md` first. Step 9 gives way to its I-D Advance stage, and I-E Delivery follows the last step. Outside an initiative, ignore this section.

<!-- rule: rm-ship-initiative-order --> The order changes in a step. Run Steps 1 to 3, then Step 9 and the CI wait of I-D Advance, all before Step 4. Steps 4, 5, and 8 run only after green CI, because `gate-write` blocks code edits once the step archives `plan/current/`. They form the closing push, the last push before `ready`.

<!-- rule: orc-ship-queue-commit --> Before the PR, the step commits the items in `plan/.initiative-queue/` that name it, as I-C Run describes.

<!-- rule: shp-initiative-pr-number --> After `gh pr create`, the agent sets `**PR:**` to the PR number, commits, and pushes it before it waits on CI and before the squash. It never commits after the squash. Before the CI poll it runs `gh pr view {n} --json mergeable`. If the value is `CONFLICTING`, it merges the initiative branch into the PR branch, because GitHub runs no checks on a conflicting PR. It runs `node ravintio-zero/scripts/id-collisions.mjs` on the merge commit, commits what it stages, and pushes.

<!-- rule: rm-ship-initiative-ready --> The step never edits the chart and never merges. It writes `ready` only after every check on the closing push passed and `pipeline-wait.mjs` exited 0 for that head. A pending or failed check means no `ready`. If `pipeline-wait.mjs` exits 2 with `conflict:`, the step merges the initiative branch into the PR branch, pushes, and runs the wait again. After green CI, it hands the PR to the merge queue, as I-D Advance describes. If `RAVINTIO_INITIATIVE_QUEUE` is `1`, it runs `node ravintio-zero/scripts/initiative-ready.mjs --pr {n}`, which writes the PR number to `$RAVINTIO_INITIATIVE_CONTROL/ready` and prints `I-D Advance: Ready: PR #{n}`, and ends. Writing `ready` is the last action of the step. The helper reads the file back and fails on a mismatch. A failed read-back means `I-D Advance: Blocked: ready file not written for PR #{n}`, never `Ready:`. Otherwise it runs `node ravintio-zero/scripts/merge-queue.mjs run --step {step} --pr {n}`.

<!-- rule: rm-ship-closing-refresh --> Before the closing push, the step runs `git fetch origin`. If `origin/initiative/{id}-{slug}` is not an ancestor of `HEAD`, it merges that branch, runs `id-collisions.mjs` and `backlog-index.mjs`, and commits what they change. It then pushes once.

<!-- rule: rm-ship-initiative-plain-merge --> The queue merges with this plain line. `{n}` is the literal PR number from the `gh pr create` output. A merge line takes no command substitution, variables, or pipes, or `merge-guard` cannot confirm the squash and blocks it.

<!-- rule: rm-ship-initiative-merge-line -->
```bash
gh pr merge --squash --delete-branch {n}
```
