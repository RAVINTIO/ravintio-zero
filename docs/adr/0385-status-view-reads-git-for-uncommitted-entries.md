---
title: "ADR 0385: The status view reads git for uncommitted entries"
summary: "The status script reports untracked backlog entries through read-only git commands, and `backlog-uncommitted.mjs --apply` renumbers clashing ones."
status: "proposed"
component: "ravintio-zero"
version: "0.1.0"
---
# ADR-0385 - The status view reads git for uncommitted entries

**Skill:** [plan](../../ravintio-zero/skills/ravintio-plan/SKILL.md)
**Feature:** 0000739-status-warns-uncommitted-entries
**Component:** ravintio-zero
**File:** `docs/adr/0385-status-view-reads-git-for-uncommitted-entries.md`
**Date:** 2026-12-05

## Context

Sessions outside the driver can leave backlog entries uncommitted. Their ids can clash with entries that steps merge. The status view of ADR-0314 reads files only and runs no command. Only git knows which folders it tracks no file in, and what the initiative branch holds.

## Decision

A new script, `backlog-uncommitted.mjs`, holds the detection. `initiative-status.mjs` imports it. The detection runs read-only git commands on local refs, with no network call and no write. It runs git only at a root with a `.git` entry, with the guards that ADR-0383 sets. It also turns off `core.fsmonitor`.

An entry clashes if its id is at or below `.next-id` on the initiative branch. Run directly, the script prints a renumber plan. Only `--apply` fetches the branch and writes. It takes new ids from `reserve-id.mjs` and rewrites old ids in untracked entries only.

## Alternatives Considered

| Alternative | Pros | Cons | Why Rejected |
|-------------|------|------|-------------|
| Parse the git index in the script | Runs no command | A second reader of a binary format | It is costly to keep correct |
| Fetch from the status script | A current counter | The view then waits for the network and writes refs | The view must stay fast and read-only |
| Extend `id-collisions.mjs` | One renumber module | It compares two commits and stages its changes | Untracked entries are in no commit |

## Affected Components

| Component | Impact |
|-----------|--------|
| ravintio-zero | The status view runs git and prints warning lines. The pack gains one script. |

## Consequences

**Positive:**
- The coordinator sees uncommitted entries while the run goes on.

**Negative:**
- The status view now depends on git.

**Risks:**
- A stale local ref hides a clash until someone fetches.

## Related ADRs

- ADR-0314 - extends: the view still writes no file, and it now runs read-only git commands
- ADR-0383 - depends-on: the helper reserves ids above the base counter
- ADR-0312 - related-to: it renumbers committed collisions
