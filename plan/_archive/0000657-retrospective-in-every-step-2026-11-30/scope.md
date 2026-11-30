---
title: "Scope - Ship writes a retrospective in every step"
summary: "Defines explicit boundaries of what is in scope and out of scope."
status: "active"
version: "0.1.0"
---
# Scope - Ship writes a retrospective in every step

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000657-retrospective-in-every-step
**Version:** 0.176.0

## In Scope

- Ship in an initiative step writes a retrospective and stops with `Blocked:` if the skill writes none.
- Outside an initiative, `Retrospective: none` needs a reason in parentheses.
- `initiative-retro-check.mjs` lists each initiative step with no record in `plan/retrospectives/`.
- I-E Delivery runs the check and treats a gap as a report, never a block.
- `initiative-ready.mjs --pr` reads the file back and prints `Ready:` only if it holds the PR number.
- Ship and I-D Advance state that `ready` is the last action and that a failed read-back means `Blocked:`.
- Both pack trees, `src/ravintio-zero/` and `ravintio-zero/`, carry each change.

## Out of Scope

- The driver.
- A hook that rejects a `Ready:` reply with no `ready` file.
- The driver resume count for a session that ends on a `Resolved:` line.

## Deferred

| Item | Blocks until |
|------|--------------|
| Hook for a `Ready:` reply with no `ready` file | The reply writing hook lands. A new backlog entry holds it |
| Driver resume count for `Resolved:` endings | The driver lane takes it. A new backlog entry holds it |
| Availability target | No deployed service exists |
| Scalability target | No deployed service exists |
