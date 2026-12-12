---
title: "Backlog Entry: 0000875 - Worktree guard suite fails under system temp"
summary: "The gate-write worktree suite fails when the repo sits under a system temp folder, because gate-write allows every write there."
status: "open"
priority: "low"
theme: "test-discipline"
---
# Backlog Entry: 0000875 - Worktree guard suite fails under system temp

**Source feature:** 0000733-high-and-medium-backlog (I-E Delivery)

**Source phase:** I-E Delivery

**Deferral source:** discovered mid-flight

**Date filed:** 2026-12-10

---

## Problem

`ravintio-zero/tests/test-0000842-req-011-016-gate-write-worktree.sh` builds its fixture main tree and worktree under `_temp/` in the repo. `clean-clone-test.mjs` clones the repo under `os.tmpdir()`, which is `/var/folders/...` on macOS. `gate-write.mjs` allows a step session to write anywhere under `/var/folders`, so every out-of-worktree write in the fixture passes. At I-E Delivery for 0000733, 37 assertions failed in the clean clone and passed in the main tree.

The suite's setup check passes in that case, so it does not catch the problem.

## Suggested Action

Either build the fixture under a folder outside every allowed system folder, or make the setup check fail when the fixture path sits under one. Also consider pointing `clean-clone-test.mjs` at a clone folder outside the system temp folders.

## Why Deferred

CI runs on Linux with the clone outside `/tmp`, so the suite passes there. The gap only shows in a local clean-clone run on macOS.
