---
title: "Backlog Entry: 0000695 - verify Codex setup with a real run"
summary: "Four criteria of 0000640 need a real Codex run. The human accepted them as open."
status: "open"
priority: "medium"
theme: "codex"
---
# Backlog Entry: 0000695 - verify Codex setup with a real run

**Source feature:** 0000640-codex-end-to-end-test
**Source phase:** P3
**Deferral source:** human request
**Date filed:** 2026-11-30

---

## Problem

On 2026-11-30 the human skipped the real Codex run for 0000640 and accepted the step. Four criteria stay not verified:

- The skills check (REQ-001 AC-2). A fake answer passed. No test has used a real Codex answer.
- The trusted-state merge block (REQ-002 AC-1).
- The untrusted-state merge run (REQ-002 AC-2).
- The stale-record failure (REQ-002 AC-3).

Two assumptions are also open. A-001 asks whether the hand-made trust record matches the hooks. A-002 asks whether `codex exec` runs a shell command with no approval stop.

## Suggested Action

Run `ravintio-zero/tests/e2e/codex-setup-e2e.sh` with a real `codex` and a trust record. Use up to 2 model calls on the human's OpenAI account. Record the result for each of the four criteria.

## Why Deferred

The run makes real model calls on the human's account. The human chose to skip them for now.
