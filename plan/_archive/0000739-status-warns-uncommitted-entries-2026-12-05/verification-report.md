---
title: "Verification Report - 0000739-status-warns-uncommitted-entries"
summary: "All six acceptance criteria verified by running both scripts against a fixture repo."
---
# Verification Report - The status script warns about uncommitted entries

**Feature:** 0000739-status-warns-uncommitted-entries
**Date:** 2026-12-05

## What ran

The agent built a temporary git repo with an active initiative chart. The branch `initiative/0000001-demo` held `.next-id` 0000100 and the entry `0000090-merged-entry`. The work tree held four untracked entries: `0000090-alpha`, `0000091-beta`, `0000092-gamma`, and `0000200-high`. The beta entry named `0000090`. The repo had no `origin` remote. The agent removed the repo after the run.

The agent ran `initiative-status.mjs`, then `backlog-uncommitted.mjs` without `--apply`, with `--apply`, and with `--apply` again.

The agent also ran the status script on the main working tree of this repo. It printed the run state and no warning line.

## Criteria

| Criterion | Method | Outcome | Observation |
|-----------|--------|---------|-------------|
| One warning line for each untracked folder | Status run on the fixture | verified | Four lines, one for each untracked folder, and none for the tracked entry |
| The line says when the id is at or below the base counter | Status run on the fixture | verified | The three low ids named the branch and `.next-id` 0000100. The line for `0000200-high` did not. |
| The line names the entry that holds a used id | Status run on the fixture | verified | The alpha line named `plan/backlog/0000090-merged-entry` |
| A helper renumbers the clashing entries from the base counter | `--apply` on the fixture | verified | Exit 0. The three entries became 0000101 to 0000103, and `.next-id` became 0000104. The high entry kept its name. |
| The helper rewrites cross-references between untracked entries | Read the beta file after `--apply` | verified | The reference to `0000090` read `0000101` |
| Three clashing entries with one cross-reference get three fresh ids | The same run | verified | Three fresh ids. The tracked entry kept its object hash, and git staged no file. |

## Other observations

- The preview left every folder name and the counter as they were.
- A second `--apply` run printed `no uncommitted entry clashes` and exited 0.
- With no `origin` remote, `--apply` printed a fetch warning and used the local refs.
- After the renumbering, the status view still listed the four untracked folders, with no clash claim.
