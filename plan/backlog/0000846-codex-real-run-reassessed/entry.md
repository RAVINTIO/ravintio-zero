---
title: "Backlog Entry: 0000846 - Reassess the Codex real run on a later build"
summary: "The human passed step 19 without a real Codex run. A later build must prove the hooks refuse a merge and a forced add."
status: "open"
priority: "medium"
theme: "setup"
---
# Backlog Entry: 0000846 - Reassess the Codex real run on a later build

**Source feature:** 0000752-codex-real-run

**Source phase:** P0

**Deferral source:** human request

**Date filed:** 2026-12-06

---

## Problem

Step 19 of initiative 0000733 planned a real Codex run against `codex-setup-e2e.sh`. Its criteria come from entry 0000699. On 2026-12-06 the human passed the step on trial evidence and deferred the check.

The trial shows these facts:

- `setup.sh codex` exits 0 in a fresh repo and wires `merge-guard` and `block-forced-add` in `.codex/hooks.json`.
- The human trusted the project hooks with `/hooks`, and `~/.codex/config.toml` holds the trust record.
- Codex took a `hello` feature from P0 to P4 in the trusted repo.

The run stopped at the 5-hour usage limit before its planned merge attempt. So no record shows a hook refusal, and no criterion of entry 0000699 holds as verified.

## Wanted outcome

- A real Codex run shows `merge-guard` refusing a merge into `main` in a trusted project.
- A real run shows Codex skipping the hooks in an untrusted project, as setup warns.
- A real run shows a stale trust record after a hook change.
- The run fits in one 5-hour window. Entry 0000844 cuts the run cost first, or the check runs as a short direct task with no pipeline.

## Tests

- `ravintio-zero/tests/e2e/codex-setup-e2e.sh` passes with a trust record, and again without one.

## Why Deferred

The human passed step 19 on 2026-12-06 and asked for a reassessment on a later build.
