---
title: "Backlog Entry: 0000652 - Activate waits for the first CI check"
summary: "initiative-activate.mjs watches checks right after it opens the PR, so a CI start failure goes unseen."
status: "open"
priority: "low"
theme: "initiative"
---
# Backlog Entry: 0000652 - Activate waits for the first CI check

**Source feature:** none (human request)

**Source phase:** none (human request)

**Deferral source:** human request

**Date filed:** 2026-11-28

---

## Problem

`ravintio-zero/scripts/initiative-activate.mjs` opens the activation PR and runs `gh pr checks --watch` straight away. If no check has registered yet, or CI fails to start, the watch can return before any check runs. The script then merges and reports `Complete`.

In the consumer `claude-code-launcher`, the activation of initiative 0000041 (PR #30) showed this gap. The script reported success, and a CI start failure on that PR went unseen.

Step 5 of the same initiative met a CI start failure on PR #39. GitHub Actions billing stopped every job with "recent account payments have failed or your spending limit needs to be increased". Step 5 named the cause in its `Blocked:` line and quoted the GitHub message. That made the stop clear to the human (`plan/_archive/0000053-remove-hub-2026-11-28/build-log.md`).

## Suggested Action

- The activate script waits until the activation PR shows at least one check, with a time limit, before it watches.
- If no check appears before the limit, the script stops with a `Blocked:` line and merges nothing.
- Low priority: the step and queue messages name a GitHub Actions billing failure as such, as step 5 did.

## Why Deferred

Found in a consumer repo during an initiative run. The fix belongs to the pack, not the consumer.
