---
title: "ADR 0414: Eval clone install and brief containment"
summary: "The eval runner installs the pack in each clone, stops each brief's process group, and passes listed variables only."
status: "proposed"
component: "ravintio-zero"
version: "0.1.0"
---
# ADR-0414 - Eval clone install and brief containment

**Feature:** 0000903-eval-clone-isolation
**Component:** ravintio-zero
**Date:** 2026-12-16

## Context

Git ignores the installed skills and hooks, so a brief clone held none. A brief could leave a process running. It also got each variable that the runner did not block by name.

## Decision

- The runner runs the clone's own `setup.sh claude-code` before each brief. It fails the brief if the installed skill under test differs from the source.
- The runner stops the process group of setup and of each brief before it reads results.
- Setup and each brief get an allowlist of variables. `--pass-env` adds one by name.

## Alternatives Considered

| Alternative | Pros | Cons | Why Rejected |
|-------------|------|------|-------------|
| Copy the maintainer's installed `.claude/` | No setup run | It holds the working tree's skills | The score would not measure `--ref` |
| Keep the blocklist of variables | No login surprises | Each new secret passes | It fails open |

## Affected Components

| Component | Impact |
|-----------|--------|
| ravintio-zero | `eval-run.mjs` and its standard change |

## Consequences

**Positive:**
- A score measures the skill at `--ref`.

**Negative:**
- A maintainer with an unusual login adds `--pass-env`.

**Risks:**
- A process that starts a new session leaves the group.

## Related ADRs

- ADR-0384 - extends
