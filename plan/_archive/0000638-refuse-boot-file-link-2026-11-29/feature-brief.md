---
title: "Feature Brief - Setup refuses a link at a boot file path"
summary: "Setup writes nothing through a link at a boot file path."
status: "approved"
version: "0.1.0"
---
# Feature Brief - Setup refuses a link at a boot file path

**Feature ID:** 0000638-refuse-boot-file-link

## Business Goal

`setup.sh` and `setup.ps1` write `CLAUDE.md` and `AGENTS.md` through a link at that path. The boot content then reaches the link target outside the project. Setup must write nothing through the link, print a fixed line, and exit 0. Source: backlog entry 0000592, filed from the security report of 0000551 (S-001).

## Features

| Feature | User Stories | Priority | Wave |
|---------|-------------|----------|------|
| Refuse a link at the boot file path | As a developer, I run setup on a repo with a link at a boot file path, so that setup writes nothing through the link. | must-have | 1 |

## Waves

One wave.

## Target Architecture

### Components

| Component | Type | New or Existing | Responsibility |
|-----------|------|-----------------|---------------|
| ravintio-zero | component-pack | existing | Setup scripts that install the pack |

### Data Ownership

| Data Store | Owner Component | Shared With |
|------------|----------------|-------------|
| Boot files in the target repo | ravintio-zero | none |

### Integration Points

None.

## Stack

| Concern | Decision |
|---------|----------|
| Language | Bash and PowerShell |
| Testing | Shell suites under `src/ravintio-zero/tests/` |
| CI | GitHub Actions |
| Build target | local |

## Scope Boundaries

### In Scope
- Refuse a link at the boot file path in `setup.sh` and `setup.ps1`, for the regenerate write and the override append.
- Print one fixed line per refusal, skip the write, and exit 0.
- One test per shell.

### Out of Scope
- Other setup outputs. Entry 0000551 covered the style outputs.
- Any change to the existing Codex writing block refusal line.

### Deferred
Nothing deferred.

## Non-Functional Requirements

| NFR | Target | Measurement |
|-----|--------|-------------|
| Security | A link target keeps its bytes | Test compares a checksum before and after setup |

## Constraints and Assumptions

### Constraints
- Edit `src/ravintio-zero/` and mirror each change to `ravintio-zero/`.

### Assumptions
- A link at the parent folder of the boot file also writes through. Both boot files sit at the repo root, so the folder check adds nothing.

## Scenario Paths

**Happy path:** A repo with a plain boot file or none gets the same install as today.

**First-run path:** A repo with no boot file gets one created, as today.

**Error / sad path:** A link at `CLAUDE.md` or `AGENTS.md`, valid or broken, gets a fixed line. The link target keeps its bytes. Setup never creates a broken link target. Setup exits 0.

**Cross-session continuity:** Setup is idempotent. A rerun after the human removes the link regenerates the boot file.

## Acceptance Criteria

- [ ] Setup on a repo with a link at a boot file path writes nothing through it and exits 0 with a fixed line.
- [ ] The override append writes nothing through the link.
- [ ] A test per shell covers it.
