---
title: "ADR 0383: Eval brief isolation and permissions"
summary: "Each brief runs in a clone with no origin and no inherited run state. It runs in the Claude Code sandbox, and its edits stay in the clone."
status: "proposed"
component: "ravintio-zero"
version: "0.1.0"
feature: "0000734-eval-scores-own-run"
---
# ADR-0383 - Eval brief isolation and permissions

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000734-eval-scores-own-run
**Component:** ravintio-zero
**File:** `docs/adr/0383-eval-brief-isolation.md`.
**Date:** 2026-12-05

## Context

A brief run stopped at P0, because the runner gave `claude` no permission. Each clone also kept `origin`, which points at the source repo. The chart of initiative 0000733 decided how to isolate a brief:

- a clone with no `origin`
- the sandbox on
- permission settings in the clone

## Decision

Before a brief starts, the runner removes `origin` and the inherited run state from the clone. It writes `.claude/settings.local.json` there with these settings:

| Setting | Value |
|---------|-------|
| `sandbox.enabled` | `true` |
| `sandbox.failIfUnavailable` | `true` |
| `sandbox.autoAllowBashIfSandboxed` | `true` |
| `sandbox.allowUnsandboxedCommands` | `false` |
| `sandbox.network.allowedDomains` | empty |
| `sandbox.network.strictAllowlist` | `true` |
| `sandbox.filesystem.denyRead` | `~/.ssh`, `~/.aws`, `~/.config/gh` |
| `permissions.defaultMode` | `acceptEdits` |
| `permissions.blockWritesOutsideWorkingDirectories` | `true` |
| `permissions.allow` | `Skill`, `Agent` |
| `permissions.deny` | `WebFetch`, `WebSearch`, and `Read` of the credential folders |

The runner passes the same settings through `--settings`. It also passes `--strict-mcp-config` and `--setting-sources project,local`. The child environment holds no push token, no SSH agent socket, and no git location variable.

## Alternatives Considered

| Alternative | Pros | Cons | Why Rejected |
|-------------|------|------|-------------|
| `--dangerously-skip-permissions` | No brief stops on a prompt | File edits could reach any path | Writes must stay inside the clone |
| `--settings` alone, with no file in the clone | Beats project settings | Leaves no record in the clone | The chart asks for the clone's local settings, so the runner uses both |
| Keep user settings | A user login helper keeps working | A user rule could allow a write outside the clone | Isolation comes first |

## Affected Components

| Component | Impact |
|-----------|--------|
| ravintio-zero | `eval-run.mjs` prepares each clone before the run |

## Consequences

**Positive:**
- A brief can build in its clone and has no remote to push to.

**Negative:**
- A machine with no sandbox cannot run a brief. The start fails and the brief scores 0.

**Risks:**
- A later Claude Code release may rename a setting. Only a live run shows it.
- A brief keeps the model login variables, such as `ANTHROPIC_API_KEY`, because `claude` needs them.

## Related ADRs

- ADR-0374 - extends
- ADR-0352 - related-to
