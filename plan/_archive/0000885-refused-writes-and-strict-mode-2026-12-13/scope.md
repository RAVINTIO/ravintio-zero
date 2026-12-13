---
title: "Scope - Refused writes and strict mode"
summary: "Defines explicit boundaries of what is in scope and out of scope."
status: "active"
version: "0.1.0"
---
# Scope - Refused writes and strict mode

**Skill:** [plan](../../ravintio-zero/skills/ravintio-plan/SKILL.md)
**Feature:** 0000885-refused-writes-and-strict-mode
**Version:** 0.213.0

> All three sections must be present. If "Deferred" is empty, state "Nothing deferred."

## In Scope

- A rule in `agent-dispatch-standards.md` that tells a dispatching agent to read the step's open stops first, and a matching line in the dispatch prompt skeleton.
- A rule in `hook-enforcement.md` that says a refusal covers every route to a write and names the heredoc, `tee`, and redirect routes.
- The heredoc, `tee`, and redirect forms in the `plan-guard-bypass-separators` rule.
- A strict banner that names the cause of the mismatch and the effect of the ack write.
- A suite for each requirement, in both test trees.
- Closing 0000769 as built by 0000842.

## Out of Scope

- A quiet path in `strict-mode`.
- A change to `clean-clone-test.mjs`.
- A change to the ack skip in `suite-reuse.mjs`.
- A new `gate-write` block on a `/tmp` heredoc write.

## Deferred

- A hard block on a `/tmp` heredoc write in a step session. It changes the allowed folders, so it needs its own review. It blocks nothing else.
