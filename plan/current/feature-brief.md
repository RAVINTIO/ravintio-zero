---
title: "Feature Brief - Ids stay unique during a run"
summary: "Stops two sessions taking one backlog id, refuses a repeated slug, and hardens the id and queue scripts."
status: "approved"
version: "0.1.0"
---
# Feature Brief - Ids stay unique during a run

**Feature ID:** 0000883-ids-stay-unique-during-a-run

## Business Goal

Two sessions took backlog id 0000856 in one run, and a step refiled two entries that already existed. The reviews of earlier steps also left open findings in the id, wait, and queue scripts. This step closes both gaps. It pulls in backlog entries 0000867, 0000811, 0000775, and 0000777.

## Features

| Feature | User Stories | Priority | Wave |
|---------|-------------|----------|------|
| Unique ids across trees | As a coordinator, I reserve an id that no other tree of the run holds, so that two sessions never file one id. | must-have | 1 |
| Refuse a repeated slug | As a coordinator, I get a refusal that names an open entry with the same slug, so that a step never refiles an entry. | must-have | 1 |
| Shared branch read | As a pack maintainer, I read the initiative branch and counter in one module, so that the status warning and the reservation never disagree. | should-have | 1 |
| Hardened renumber helper | As a coordinator, I run the renumber helper with no config fetch, no lost edit, so that a renumber is safe to repeat. | must-have | 1 |
| Hardened wait and queue scripts | As a pack maintainer, I rely on scripts that refuse unsafe input, so that a symlink or a flag value does no harm. | must-have | 1 |

## Target Architecture

### Components

| Component | Type | New or Existing | Responsibility |
|-----------|------|-----------------|---------------|
| ravintio-zero | component-pack | existing | Holds the scripts, skills, and tests. |

### Data Ownership

| Data Store | Owner Component | Shared With |
|------------|----------------|-------------|
| Scripts and skill text | ravintio-zero | none |

## Scope Boundaries

### In Scope
- `reserve-id.mjs` takes the highest counter of the other worktrees of the repo, and refuses a fetch when `origin` has no URL.
- A new filing check refuses a slug that an open entry holds, and `ravintio-file-backlog` runs it.
- A new module holds the initiative branch pattern, the counter pattern, the branch read, and the git guards. `reserve-id.mjs` and `backlog-uncommitted.mjs` import it.
- `backlog-uncommitted.mjs` rereads each file before its write and lists rewrites in the preview.
- A failed renumber names its old and new ids. The fetch ignores a local upload-pack setting, and the name filter covers Unicode format characters.
- The hardening list of 0000811 in `id-collisions.mjs`, `pipeline-wait.mjs`, `initiative-activate.mjs`, and `initiative-queue.mjs`.

### Out of Scope
- The findings S-007 to S-009 of 0000739, which the entry calls informational.
- Any change that lets a guard pass more input.

### Deferred
- Nothing deferred.

## Non-Functional Requirements

| NFR | Target | Measurement |
|-----|--------|-------------|
| Skill headroom | The skills total at most 1720 lines | `wc -l` over `skills/*/SKILL.md` |

## Constraints and Assumptions

### Constraints
- Edit `src/ravintio-zero/` and mirror each change to `ravintio-zero/`. A new test goes in both test trees.
- Every fix refuses more input and never less.

### Assumptions
- A repo with no other worktree keeps today's reservation result.

## Scenario Paths

**Happy path:** A coordinator reserves an id in the main tree while a step worktree holds a higher counter. The two ids differ. A filing with an open slug stops and names the entry.

> The script reads the sibling counters and returns an id above the highest one.

**First-run path:** A repo with no sibling worktree and no initiative branch.

> The scripts keep their current output.

**Error / sad path:** A sibling counter or `origin` cannot be read.

> The script warns on stderr and uses the local counter.

**Cross-session continuity:** A renumber stops after the rename and before the rewrite.

> The failure line names each old and new id, so the coordinator can repair it by hand.

## Acceptance Criteria

- [ ] A suite reserves an id in the main tree while a step worktree holds a higher counter, and the ids differ.
- [ ] A suite files an entry with the slug of an open entry and checks the refusal and the named entry.
- [ ] The two scripts import their shared branch read from one module.
- [ ] A suite for each hardening item of 0000777 and 0000811 fails before the change and passes after it.
