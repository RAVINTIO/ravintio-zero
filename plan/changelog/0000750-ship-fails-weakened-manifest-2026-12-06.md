---
title: "Changelog - 0000750-ship-fails-weakened-manifest"
summary: "Ship fails or reports a branch that weakens a doc manifest of the base."
status: "active"
version: "0.1.0"
---
# Changelog (0000750-ship-fails-weakened-manifest, 06 Dec 2026)

**Feature:** Ship fails a weakened doc manifest
**Version:** set by the merge queue at merge
**PR:** pending

## What changed

- `docs-check.mjs ship` fails a base manifest that gains `mode: starter`.
- It also fails a changed manifest that is invalid at `HEAD`.
- It prints one `weakened:` line for each removed `update_when` glob and each raised limit.
- The ship skill copies those lines into the PR body.
- Ship stays on when a working tree deletes the committed schema.

## Why

A branch could edit a manifest to pass the docs checks. Only the PR review saw the edit.

## Deviations

- `run-tests.sh` also changed, to list the new `.mjs` file.

## Skipped phases

None.
