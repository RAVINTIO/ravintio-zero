---
title: "Scope - Setup ignores the initiative ack in consumers"
summary: "Defines explicit boundaries of what is in scope and out of scope."
status: "active"
version: "0.1.0"
---
# Scope - Setup ignores the initiative ack in consumers

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000624-setup-ignores-initiative-ack
**Version:** 0.159.0

## In Scope

- A `plan/.initiative-ack` line in `ravintio-zero/.gitignore`, in both trees.
- Append-missing logic for a required list of two lines in `setup.sh` and `setup.ps1`.
- One regression test in each test tree that runs `setup.sh` against a repo with its own `.gitignore`.
- Living docs and an ADR that record the append rule.

## Out of Scope

- Ignoring any file beyond the two required lines.
- Rewriting, reordering, or removing a consumer's existing ignore rules.
- Running `setup.ps1` in CI. The test checks the PowerShell code by reading its text.

## Deferred

Nothing deferred.
