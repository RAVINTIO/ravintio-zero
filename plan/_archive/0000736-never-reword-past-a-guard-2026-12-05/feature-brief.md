---
title: "Feature Brief - A step never rewords a command past a guard"
summary: "The orchestrator, the implement skill, and hook-enforcement.md state what a step does after a hook block."
status: "approved"
version: "0.1.0"
---
# Feature Brief - A step never rewords a command past a guard

**Feature ID:** 0000736-never-reword-past-a-guard

**Source:** backlog entry 0000719, initiative 0000733 step 3

## Business Goal

Step 27 of initiative 0000613 split a word to get past a `merge-guard` block. Only auto mode stopped the attempt. A fail-closed guard works only if a step never tries to evade it, so the pack must say so.

## Features

| Feature | User Stories | Priority | Wave |
|---------|-------------|----------|------|
| Hook block rule | As the human on the loop, I read one rule in the pack, so that a step never evades a guard | must-have | 1 |

## Scope Boundaries

### In Scope

- The rule in the orchestrator skill, the implement skill, and `hook-enforcement.md`
- The Write tool route in `hook-enforcement.md`
- A suite that checks the three places

### Out of Scope

- Any change to a hook script
- Any change that lets a hook pass a form that it blocks today

### Deferred

- The `rm-shell-guards` advice in `roadmap-standards.md`, filed as backlog entry 0000766. It blocks nothing.

## Acceptance Criteria

- [ ] AC-1: The orchestrator skill text says a step never rewords, splits, encodes, or reorders a command to get past a hook block.
- [ ] AC-2: The implement skill says the same.
- [ ] AC-3: Both say that a blocked step reads `hook-enforcement.md`, then uses a sanctioned route or logs `Blocked:` and stops.
- [ ] AC-4: `hook-enforcement.md` holds the rule and names the Write tool as the route when a guard matches words inside file content.
- [ ] AC-5: A suite in both test trees checks all three places.
- [ ] AC-6: The orchestrator `SKILL.md` stays within 9000 bytes, and all skill files stay within 1720 lines.
