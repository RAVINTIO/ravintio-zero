---
title: "Feature Brief - Refused writes and strict mode"
summary: "A refusal covers every route to a write, and the strict-mode banner explains itself, with no new quiet path."
status: "approved"
version: "0.1.0"
---
# Feature Brief - Refused writes and strict mode

**Feature ID:** 0000885-refused-writes-and-strict-mode

> Built from backlog entries 0000803, 0000789, and 0000802. Entry 0000769 is already built (0000842, ADR-0398) and P0 closed it.

## Business Goal

A refused write must stay refused on every route, and a subagent must not work for a stopped step. The strict-mode banner must say why it fires, so a step session does not lose a saved suite run to an ack write. No change widens a guard or adds a quiet path.

## Features

| Feature | User Stories | Priority | Wave |
|---------|-------------|----------|------|
| Refusal covers every route | As a step session, I read the open stops before I start a subagent, so that no subagent works for a stopped step. | must-have | 1 |
| Hook docs name write routes | As a pack maintainer, I read that a refusal covers a heredoc, `tee`, and a redirect, so that no agent takes a second route. | must-have | 1 |
| Plan lists write-route bypass forms | As a planner, I list the heredoc and redirect forms for any `gate-write` change, so that each form gets a criterion. | should-have | 1 |
| Strict banner explains the ack | As a step session, I read why the strict banner fired and what the ack write changes, so that I do not lose a saved suite run. | must-have | 1 |

## Waves

One wave.

## Target Architecture

### Components

| Component | Type | New or Existing | Responsibility |
|-----------|------|-----------------|---------------|
| ravintio-zero | component-pack | existing | Hooks, standards, skills, and tests |

### Data Ownership

| Data Store | Owner Component | Shared With |
|------------|----------------|-------------|
| Pack text and hooks | ravintio-zero | none |

### Integration Points

None.

## Stack

| Concern | Decision |
|---------|----------|
| Language | Node (hooks), bash (suites), markdown |
| Testing | bash suites with Node helpers |
| CI | GitHub Actions |
| Build target | local |

## Scope Boundaries

### In Scope
- Subagent prompts name the open-stop check (dispatch standards and orchestrator).
- `hook-enforcement.md` states that a refusal covers every route and names the heredoc, `tee`, and redirect routes.
- The `plan-guard-bypass-separators` rule lists the heredoc, `tee`, and redirect forms.
- The strict banner names the cause of the mismatch and warns that the ack write changes a tracked file during a live suite run.
- Suites for each change. Entry 0000769 closed as built.

### Out of Scope
- Any quiet path in `strict-mode`.
- A change to `clean-clone-test.mjs` or the `suite-reuse.mjs` ack skip, because each widens a check or silences a guard.
- A new `gate-write` block for `/tmp` heredocs.

### Deferred
- A hard block on a `/tmp` heredoc write in a step session. It changes the allowed folders and needs its own review.

## Non-Functional Requirements

None beyond the pack suites.

## Constraints and Assumptions

### Constraints
- Edit `src/ravintio-zero/` and mirror to `ravintio-zero/`. Never raise the skill line cap.
- Keep every rule anchor unique.

### Assumptions
- The reference files hold the new rule text, so the skill files stay under the cap.

## Scenario Paths

**Happy path:** A step with an open `Blocked:` line starts no subagent. A strict banner names its cause and the effect of the ack write.

> Covered by the suites below.

**First-run path:** A step with no `session_id` writes a timestamp ack. The banner then names the mismatch.

> Covered by a banner test.

**Error / sad path:** A banner for a session with no id keeps blocking.

> The banner text changes and the hook still prints it.

**Cross-session continuity:** The change adds no state.

> None.

## Acceptance Criteria

- [ ] Dispatch standards and the orchestrator name the open-stop check for every subagent prompt.
- [ ] `hook-enforcement.md` names the heredoc, `tee`, and redirect routes in the refusal rule.
- [ ] The plan bypass rule lists the heredoc and redirect forms.
- [ ] The strict banner still prints for an unacked session and names the cause and the ack effect.
- [ ] No quiet path exists. The suites check that the banner prints with a live clean clone run.
