---
title: "Backlog Entry: 0000802 - The plan lists each working tree read of a guard"
summary: "A guard that compares commits can still read the working tree, and the bypass list does not ask where each input comes from."
status: "open"
priority: "low"
theme: "pipeline"
---
# Backlog Entry: 0000802 - The plan lists each working tree read of a guard

**Source feature:** 0000750-ship-fails-weakened-manifest

**Source phase:** P3

**Deferral source:** discovered mid-flight

**Date filed:** 2026-12-06

---

## Problem

Step 17 planned a check that reads manifests from commits. The bypass list named the manifest forms. It missed two inputs that the surrounding command read from the working tree. A deleted schema file turned ship off, and a schema that became a link passed ship. The implementer found the first in P2, and the security review found the second in P3.

## Wanted outcome

- The plan rule for a guard change asks where the guard reads each input, from a commit or from the working tree.
- Each working tree read gets a row in the bypass list, with one acceptance criterion.

## Tests

- A suite checks that the plan rule names the working tree read.

## Why Deferred

The step fixed both gaps. The rule change touches the plan skill, which is outside the scope of step 17.
