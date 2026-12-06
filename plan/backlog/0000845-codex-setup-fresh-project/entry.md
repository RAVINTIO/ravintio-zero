---
title: "Backlog Entry: 0000845 - Codex setup works in a fresh project"
summary: "In a new repo, setup refused an uncommitted pack copy, and its own plan/feature-structure.md failed the prose hook."
status: "open"
priority: "medium"
theme: "setup"
---
# Backlog Entry: 0000845 - Codex setup works in a fresh project

**Source feature:** 0000752-codex-real-run

**Source phase:** P0

**Deferral source:** discovered mid-flight

**Date filed:** 2026-12-06

---

## Problem

On 2026-12-06 the coordinator built a trial repo for Codex. The repo had a new `git init`, a pack copy from `git archive`, and `./ravintio-zero/setup.sh codex`. Two gaps showed up:

- Setup refused the pack because its files had no commit. It printed every file and then `Commit or discard them, then rerun setup. Nothing was copied.` The message does not say that a fresh pack copy needs a first commit.
- Setup wrote `plan/feature-structure.md`, and the new repo's prose hook then refused the first commit. The file has 2 semicolons and 3 passive verbs above a zero baseline.

A new user meets both gaps before their first run.

## Wanted outcome

- The setup message for an uncommitted pack names the fix in one line, and does not list every file.
- Each file that setup writes passes the pack's own prose check.

## Tests

- A suite runs setup in a fresh repo with a committed pack copy and then commits the output. The commit hooks pass.
- A suite runs `prose-check.mjs` on each template that setup copies.

## Why Deferred

The coordinator found it while building the step 19 trial. Neither gap blocks the initiative.
