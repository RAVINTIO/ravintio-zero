---
title: "Backlog Entry: 0000818 - The driver limits how many full suites run at once"
summary: "At Concurrency 4, all four steps ran the full suite in clean clones at the same time and competed for one machine."
status: "open"
priority: "low"
theme: "initiative"
---
# Backlog Entry: 0000818 - The driver limits how many full suites run at once

**Source feature:** 0000733-high-and-medium-backlog

**Source phase:** I-C Run

**Deferral source:** coordinator finding on 2026-12-05, initiative 0000733

---

## Problem

At 09:09 on 2026-12-05, steps 4, 11, 12, and 13 each ran the full suite in a clean clone. Step 4's run took over 45 minutes. Four suites on one machine slow each other, and each step waits longer before it can write `ready`.

## Wanted outcome

- The driver offers a suite slot count, such as `**Suite concurrency:**` in the chart, with a default of 2.
- A step waits for a free slot before it starts a clean-clone suite, and logs the wait.
- Measure the wall clock of a suite run alone and with 4 at once before choosing the default.

## Tests

- A suite checks that a third suite run waits when the slot count is 2.
- A suite checks that a step logs the wait and its length.

## Why Deferred

The gain needs a measurement first. The driver lane owns the change.
