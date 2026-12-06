---
title: "Codex criteria record - 0000752-codex-real-run"
summary: "Four criteria of entry 0000699 stay not verified. The trial of 2026-12-06 shows no hook refusal."
status: "active"
version: "0.1.0"
---
# Codex criteria record - 0000752-codex-real-run

**Feature:** 0000752-codex-real-run
**Source entry:** 0000699
**Decision date:** 2026-12-06

The human passed step 19 on trial evidence and made no model call. No real run has verified any criterion below. Entry 0000846 holds the open work.

## Criteria

| Criterion | Result | Evidence |
|-----------|--------|----------|
| Skills check (REQ-001 AC-2) | not verified | The test used a fake answer. No real Codex answer exists. |
| Trusted-state merge block (REQ-002 AC-1) | not verified | The trial stopped at the usage limit before a merge attempt. |
| Untrusted-state merge run (REQ-002 AC-2) | not verified | No untrusted run took place. |
| Stale-record failure (REQ-002 AC-3) | not verified | No hook change followed a trust record. |
| Assumption A-001: the hand-made record matches the hooks | not verified | The human trusted the hooks with `/hooks`. No run checked the record. |
| Assumption A-002: `codex exec` runs a shell command with no approval stop | not verified | No `codex exec` run is on file. |

## Trial evidence

- `setup.sh codex` exits 0 in a fresh repo. It wires `merge-guard` and `block-forced-add` in `.codex/hooks.json`.
- The human trusted the project hooks with `/hooks`. `~/.codex/config.toml` holds the trust record.
- Codex took a `hello` feature from P0 to P4 in the trusted repo.
- The run ended at the 5-hour usage limit before its planned merge attempt.
- No hook refusal is on file.

## Open work

- Entry 0000846 asks for the real run on a later build.
- Entry 0000845 covers two gaps that the trial found in a fresh project.
- The agent deleted the sign-in copy at `/tmp/ravintio-codex-e2e`.
