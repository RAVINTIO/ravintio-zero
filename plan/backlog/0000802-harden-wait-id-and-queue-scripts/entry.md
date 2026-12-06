---
title: "Backlog Entry: 0000802 - Harden the wait, id, and queue scripts"
summary: "The step 15 security review left one medium and several low findings in four scripts."
status: "open"
priority: "medium"
theme: "initiative"
---
# Backlog Entry: 0000802 - Harden the wait, id, and queue scripts

**Source feature:** 0000748-advance-waits-for-pipeline

**Source phase:** P3

**Deferral source:** discovered mid-flight

**Date filed:** 2026-12-06

---

## Problem

The security review of step 15 found these. Each is in `ravintio-zero/scripts/` and its `src/ravintio-zero/` copy.

- Medium: `id-collisions.mjs` rewrites and stages any file where a PR line holds the old id, such as `src/app.js`. The module did this before. The new command line runs it on each conflicting merge.
- Low: `pipeline-wait.mjs` reads `.github/workflows/ravintio.yml` with no `lstat` or size cap. A symlink to `/dev/zero` exhausts memory.
- Low: `initiative-activate.mjs` tests that file with `fs.existsSync`, so a dangling symlink skips the wait.
- Low: `initiative-queue.mjs check` passes `--base` to `git diff` with no `--end-of-options`. A value such as `--output=x` writes a file.
- Low: the final `git add -A` in `id-collisions.mjs` reads a path such as `src/[ab].js` as a glob.
- Low: `PIPELINE_WAIT_POLL=1e-9` makes a hot loop of `gh` calls.
- Low: `id-collisions.mjs` crashes with a stack message on a mismatched `--ours` and `--theirs` pair. It fails closed.

## Suggested Action

- Limit the rewrite to `docs/adr/`, `plan/backlog/`, and the files that the PR added there.
- Require a regular file under 64 KB for the workflow file, with `lstat` in both scripts.
- Reject a `--base` that starts with a dash.
- Stage with `--literal-pathspecs`.
- Clamp the poll to at least 1 second.
- Check that `--ours` is `HEAD` or an ancestor, and print a clear error.

## Why Deferred

Every finding is Medium or lower and fails closed or needs control of the caller. A fix moves the tree after the suite run, and the module change also touches the merge queue.
