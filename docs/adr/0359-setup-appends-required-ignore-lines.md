---
title: "ADR 0359: Setup appends required ignore lines"
summary: "Setup appends the pack's required ignore lines to an existing root .gitignore instead of skipping the file."
status: "accepted"
component: "ravintio-zero"
version: "0.1.0"
feature: "0000624-setup-ignores-initiative-ack"
---
# ADR-0359 - Setup appends required ignore lines

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000624-setup-ignores-initiative-ack
**Component:** ravintio-zero
**File:** `docs/adr/0359-setup-appends-required-ignore-lines.md`
**Date:** 2026-11-29T12:52:00Z

## Context

The roadmap standards say `plan/.initiative-ack` is git-ignored. The pack `.gitignore` has no line for it. Setup copies that file only when the consumer has no root `.gitignore`, so most consumers get no ignore rule. A broad `git add plan` then commits the human's ack.

## Decision

Add `plan/.initiative-ack` to the pack `.gitignore`. Give `setup.sh` and `setup.ps1` a required list of two lines, `plan/.initiative-ack` and `plan/.prefix-misses.log`. When the consumer has a root `.gitignore`, setup appends each missing required line.

- Setup matches a whole line exactly and appends nothing for a line that is present.
- Setup adds a final newline first when the file lacks one.
- Setup never edits or removes an existing rule.

## Alternatives Considered

| Alternative | Pros | Cons | Why Rejected |
|-------------|------|------|--------------|
| Write the lines to `.git/info/exclude` | Leaves the consumer file alone | A fresh clone lacks the file, so CI and other clones still track the ack | The gap stays for every other clone |
| Append the whole pack `.gitignore` | One rule, no list | It would ignore `.claude/` and `CLAUDE.md` in repos that track them | It changes a consumer's tracked files |

## Consequences

- Positive: every consumer ignores the ack, and a step never commits it.
- Positive: a later local-only file joins the list in one place.
- Negative: setup now edits a file the consumer owns.
- Negative: the list lives in two scripts and must stay equal.
