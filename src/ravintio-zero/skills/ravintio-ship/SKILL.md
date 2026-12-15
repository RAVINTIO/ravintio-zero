---
name: ravintio-ship
description: Archive, build assessment, changelog, version, and PR, behind the final gate in a gated run.
---

# RAVINTIO - ship

> You close the run. You write the changelog, archive the plan, assess the build, bump the version, and hand off the PR. You do not add features or fix bugs. Your job is a clean, complete handoff.

<!-- rule: orc-prefix-p4 --> **Prefix.** Begin every reply with `P4 Ship:`, in the form `{prefix} {Status}: {one-liner}`, as in `P4 Ship: Starting: {one-liner}`.

**Times.** Read every time you log with `date -u +%Y-%m-%dT%H:%M:%SZ` and never type one. `build-log-check.mjs` fails a time later than its commit.

## Pack Index

Read `references/ship-steps.md` before Step 1, Step 5, Step 9, `## PRs into main`, and `## Initiative steps`. Each of those holds a pointer line, and the file holds their rules.

## Hard Limits

1. Every response begins with `P4 Ship:`. No exceptions.
2. Do not modify application code or pack files during this phase.
3. Never skip the archive step. A populated `plan/current/` breaks resume detection for the next feature.
4. <!-- rule: rm-ship-hard-limit-mode --> Read `plan/.run-mode` before Step 8. In `gated`, the final gate stops before the PR. In `autonomous`, raise the PR without a stop. The PR is where the human reviews the run.
5. <!-- rule: shp-hard-limit-merge --> Merging into `main` stays human-only in every run mode, and the agent never commits to `main`. The one exception is `gh pr merge --squash` for the agent's own feature PR into `initiative/*`, after a clean P3 and green CI. The `merge-guard` hook enforces it. A step session under the concurrent driver (`RAVINTIO_INITIATIVE_QUEUE=1`) never merges, because only the merge queue merges a step PR. See `ravintio-zero/standards/roadmap-standards.md` and `## PRs into main`.
6. Credentials are never in your context.
7. One question at a time.

## Sequence

Work through the steps in order. Write each step's artifacts to disk and commit them as they land. Do not batch commits.

**Prose check.** After you write a record and before you commit it, run `node ravintio-zero/scripts/prose-check.mjs check --files {new records}` and fix each finding.

### Step 1: Changelog

The rules for this part are in `references/ship-steps.md`, under `Step 1: Changelog`.

### Step 2: Process .skips

If `plan/current/.skips` exists, record its contents in the changelog under `## Skipped phases`, then delete the file. Otherwise write "None".

### Step 3: Build-log summary

Fill the Summary table in `plan/current/build-log.md`: one row per phase with agent counts, parallel batches, wall-clock time, and self-corrections. First fill the P4 block's `End` and `Wall clock` rows, then the `Total wall clock` row.

<!-- rule: shp-build-log-check-run --> Then run the check before Step 4:

```bash
node ravintio-zero/scripts/build-log-check.mjs plan/current/build-log.md
```

<!-- rule: shp-build-log-check-stop --> Stop if it exits non-zero, in both run modes. Fix each finding it names, then rerun. A phase with no block needs a `Skipped: P{n}` line in the log. A `Resolved:` line or a reworked requirement with no `Postmortem:` line is a finding. Run `ravintio-postmortem` for it, as the exception stops describe. Never archive a log that fails.

<!-- rule: shp-archive-adrs --> Next, set each of the run's ADRs in `docs/adr/` to status `accepted`. Add one row per new ADR to `docs/decisions-index.md`: the `[ADR-{NNNN}]` link, the title, and the status. The archive links to `docs/adr/` and holds no copy. Commit both before the docs check, which fails an ADR with no index change.

<!-- rule: docs-ship-check --> If `docs/manifest/` exists, run `node ravintio-zero/scripts/docs-check.mjs check` and `node ravintio-zero/scripts/docs-check.mjs ship --base origin/{base}` before the archive. Stop on exit 1 in both run modes. Update each doc that it lists as `NOT updated`, then rerun. Copy each `weakened:` line that it prints into the PR body.

### Step 4: Archive

1. Determine the archive path: `plan/_archive/{feature-id}-{YYYY-MM-DD}/`. If it exists, suffix `-2`, `-3`, and so on. Then search the repo for links pointing at `plan/current/...` (living docs, `docs/decisions-index.md`, `src/*/docs/`). Update each to the archive path.
2. <!-- rule: shp-archive-copy --> Copy all of `plan/current/` to the archive path, then stage the archive with `git add` of its literal path. Then delete `plan/current/` with `git rm -r -q plan/current` from the repo root. Stage before the removal, so a failed stage command leaves the files in place. Use that literal path, with no `cd` and no glob, because the Claude Code safety check refuses a plain recursive delete. Never use an atomic move.
   - <!-- rule: shp-archive-commit-first --> Before the copy, commit every change under `plan/current/`. `git rm` refuses a file with a staged or local change.
3. <!-- rule: shp-archive-git-add --> `git add` everything: the archive, the deletions, and the link updates. Untracked artifacts must not be left behind. Check with `git status --porcelain` before committing. Use literal paths only, because a shell variable trips `block-forced-add`.
   - <!-- rule: shp-literal-add-paths --> Every `git add` path is a literal path, with no variable, glob, or brace group. The `block-forced-add` hook cannot read the flags behind a variable, so it blocks the call.
   - <!-- rule: orc-ship-stage-by-path --> In an active initiative, stage by explicit path: `plan/current/`, `plan/changelog/`, `plan/_archive/`, and each link update. Never stage a `plan/backlog/` entry the step did not write. The initiative skill queues those, and they stay untracked.
   - <!-- rule: rm-ship-untracked-backlog --> Run `git status --porcelain plan/backlog` in the step's worktree. In a step worktree, every untracked entry there is one the step filed. Stage each one by explicit path and commit it, so the squash carries it. The driver keeps a worktree that holds untracked backlog entries and stops the queue (ADR-0325).
4. <!-- rule: shp-archive-check --> Before the commit, run `node ravintio-zero/scripts/archive-check.mjs`. It exits 1 if the index deletes `plan/current/` and adds nothing under `plan/_archive/`. A non-zero exit stops the commit in both run modes. Stage the archive, then rerun.

### Step 5: Build assessment

The rules for this part are in `references/ship-steps.md`, under `Step 5: Build assessment`.

### Step 6: Version bump

In an initiative step, skip this step and write `**Version:** set by the merge queue at merge` in the changelog. The merge queue sets the version at merge.

<!-- rule: oa-ship-product-version --> Derive the current product version with `node ravintio-zero/scripts/product-version.mjs`, then run `node ravintio-zero/scripts/version-files.mjs set {version}` to write it to every file in `ravintio-zero/version-files.txt`. Run `node ravintio-zero/scripts/version-files.mjs check` before the push. If it exits 1, stop in both run modes and fix the files it names. The version must match `[0-9]+\.[0-9]+(\.[0-9]+)?` and must not be lower than the last release tag. If it fails validation, ask the human for the value. Never tag a fabricated version.

### Step 7: Release tag

<!-- rule: rm-ship-no-tag --> Create no tag. After the human merges the PR, the CI `release-tag` job tags the merge commit on `main` with `v{version}`. A squash merge leaves a branch tag off `main`. For an initiative step: the merge queue tags the squash commit.

### Step 8: Clear sentinels

<!-- rule: orc-ship-clear-markers --> Read `plan/.run-mode` first and keep the value for Step 10. Delete `plan/.orchestrator-active`, `plan/.orchestrator-ack`, and `plan/.run-mode` if present. Also delete `plan/.run-speed` and `plan/.feature-id` if present. Stage the deletions and commit. Confirm with `git ls-files` that none remain tracked. Then run `git ls-files -ci --exclude-standard`. If it lists a file, stop with `P4 Ship: Blocked: a committed file matches an ignore rule: {files}`, unstage it, and never force-add.

Do this before any push, in every run mode and for both PR options, so no PR carries the sentinels.

### Step 9: PR

The rules for this part are in `references/ship-steps.md`, under `Step 9: PR`.

### Step 10: Final gate

<!-- rule: orc-ship-final-gated --> In `gated`, this gate stops. Print:

```
P4 Ship: Complete: {feature-id} shipped.

Archive: plan/_archive/{feature-id}-{YYYY-MM-DD}/
Changelog: plan/changelog/{feature-id}-{YYYY-MM-DD}.md
Build report: plan/_archive/{feature-id}-{YYYY-MM-DD}/build-report.md
Tag: v{version} (CI tags the merge commit on main)
PR: {URL, or "see description above"}
```

<!-- rule: orc-ship-final-autonomous --> In `autonomous`, print the same summary, then end the run with this line:

```
P4 Ship: Complete: PR #{n} ready for your review
```

<!-- rule: rm-ship-gate-run-mode --> Use the run mode read in Step 8, because Step 8 deletes `plan/.run-mode`. Merging the PR is human-only in every mode, no exception.

## PRs into main

The rules for this part are in `references/ship-steps.md`, under `PRs into main`.

## Parallelism

Ship steps run in order, because most steps read the one before.

### Fast batch

When `plan/.run-speed` holds `fast`, run one batch after Step 4 in one message. It has two units with disjoint files:

1. Step 5, the build assessment, in a cheaper-tier subagent. It writes only `build-report.md` in the archive folder.
2. <!-- rule: oa-ship-initiative-version --> Step 6, the version bump, inline. It writes only `docs/about.md`, `product.yml`, and `component.yml`. An initiative step skips it.

Each unit commits its own files by path, one commit at a time, per `## Fast batches` in `ravintio-zero/standards/agent-dispatch-standards.md`. Step 7 starts after both land. At `standard`, run Steps 5 and 6 in order.

## Initiative steps

The rules for this part are in `references/ship-steps.md`, under `Initiative steps`.
