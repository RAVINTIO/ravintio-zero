---
title: "ADR 0365: Setup refuses a link at the boot file path"
summary: "Setup skips the boot file regenerate and the override append when the path is a link."
status: "accepted"
component: "ravintio-zero"
version: "0.1.0"
feature: "0000638-refuse-boot-file-link"
---
# ADR-0365 - Setup refuses a link at the boot file path

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000638-refuse-boot-file-link
**Component:** ravintio-zero
**File:** `docs/adr/0365-setup-refuses-boot-file-link.md`.
**Date:** 2026-11-29

## Context

`write_boot_file` in `setup.sh` and `Write-RavintioBootFile` in `setup.ps1` regenerate `CLAUDE.md` or `AGENTS.md` with a plain redirect or `Set-Content`. Both follow a link, so the boot content reaches the link target. The override append does the same. Entry 0000551 refused a link only for the writing style outputs.

## Decision

Both setup scripts test the boot file path with the link check they already use. If it is a link, valid or broken, setup prints `  ! Refused: {file} is a link, boot file not written`, skips the regenerate write and the override append, and exits 0. The Codex writing block keeps its own refusal line from 0000551.

## Alternatives Considered

| Alternative | Pros | Cons | Why Rejected |
|-------------|------|------|-------------|
| Replace the link with a plain file | Install completes | Deletes a developer's link | Setup never removes what it did not create |
| Exit non-zero on a link | Loud | Breaks the install for a repo that links on purpose | 0000551 set the exit 0 precedent |

## Affected Components

| Component | Impact |
|-----------|--------|
| ravintio-zero | `setup.sh` and `setup.ps1` gain one check each. |

## Consequences

**Positive:**
- Setup writes nothing outside the project through a boot file link.
- The boot file follows the same rule as the style outputs.

**Negative:**
- A repo that links its boot file on purpose gets no pack boot content until the link goes.

**Risks:**
- A suite that asserts on the full setup output sees one more line.

## Related ADRs

- ADR-0163 - related-to (park refuses linked entry paths)

## Supersedes

- None.

## Superseded By

- None.
