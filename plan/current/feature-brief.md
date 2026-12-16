---
title: "Feature brief: Codex setup in a fresh project"
summary: "Fix two first-run setup gaps and one false doctor report, and prove the Codex hooks in a real run."
---
# Feature brief: Codex setup in a fresh project

## Problem

A new user meets two setup gaps before their first run. The doctor also reports installed skills that setup itself changed. No record shows Codex refusing a merge.

## Wanted outcomes

From backlog entry 0000845:

- The setup message for an uncommitted pack names the fix in one line, and does not list every file.
- Each file that setup writes passes the pack's own prose check.

From backlog entry 0000868:

- The doctor removes the repo instruction block before it compares a skill with the pack.
- A real difference outside that block still fails.

From backlog entry 0000846:

- A real Codex run shows `merge-guard` refusing a merge into `main` in a trusted project.
- A real run shows Codex skipping the hooks in an untrusted project, as setup warns.
- A real run shows a stale trust record after a hook change.
- The run fits in one 5-hour window.

## Acceptance checks

- A suite runs setup in a fresh repo with a committed pack copy and then commits the output. The commit hooks pass.
- A suite runs `prose-check.mjs` on each file that setup writes.
- A suite installs a skill with a repo instruction, and the doctor passes. A suite edits a line outside the block, and the doctor fails.
- `codex-setup-e2e.sh` passes with a trust record, and again without one.
