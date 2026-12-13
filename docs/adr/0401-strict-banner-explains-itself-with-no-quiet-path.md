---
title: "ADR 401: The strict banner explains itself and gains no quiet path"
summary: "The strict-mode banner names its cause and the effect of the ack write, and the step adds no condition that silences the hook."
status: "proposed"
component: "ravintio-zero"
version: "0.1.0"
---
# ADR-0401 - The strict banner explains itself and gains no quiet path

**Skill:** [plan](../../ravintio-zero/skills/ravintio-plan/SKILL.md)
**Feature:** 0000885-refused-writes-and-strict-mode
**Component:** ravintio-zero
**File:** `docs/adr/0401-strict-banner-explains-itself-with-no-quiet-path.md`
**Date:** 2026-12-13

## Context

A step session got the strict banner while a clean clone suite run went on (0000789). The ack write changed a tracked file, and `suite-reuse.mjs check` then refused the saved run. A step with no `session_id` at P0 wrote a timestamp to the ack file, and a later task notification fired the banner (0000802). The banner gave no cause in either case.

The chart row for step 9 says to keep `strict-mode` able to block. It allows a clearer message and no quiet path.

## Decision

`check-orchestrator-presence.mjs` adds two fixed sentences to the strict banner. One names the cause of the mismatch. The other says the ack write can change a tracked file, so a saved suite run stays reusable only if the write comes first. The hook never prints ack file content. It adds no condition that silences it. `clean-clone-test.mjs` and `suite-reuse.mjs` stay unchanged.

## Alternatives Considered

| Alternative | Pros | Cons | Why Rejected |
|-------------|------|------|-------------|
| `clean-clone-test.mjs` marks the source repo while it runs | The banner stays quiet during a clone run. | It adds a quiet path to a guard. | The chart row forbids a quiet path. |
| `suite-reuse.mjs` skips the ack file | A saved run survives the ack write. | It widens a check, and the tree check then misses a change. | The chart row takes the option that widens nothing. |
| Give the step session its `session_id` at start | The ack holds the right id from P0. | The hook input, not the pack, owns the id, and the pack cannot set it. | No pack change reaches the source. |

## Affected Components

| Component | Impact |
|-----------|--------|
| ravintio-zero | The banner text changes in one hook. |

## Consequences

**Positive:**
- A step session reads why the banner fired and what the ack write changes.
- The hook keeps every condition that makes it print.

**Negative:**
- The banner grows by two sentences on every strict prompt that fires it.
- A task notification still fires the banner, so the session still writes the ack.

**Risks:**
- A suite that pins banner text fails. The step updates the pin.

## Related ADRs

- ADR-0344 - extends (the one live-marker silence stays)
- ADR-0386 - related-to (suite reuse stays unchanged)

## Supersedes

- None.

## Superseded By

- None.
