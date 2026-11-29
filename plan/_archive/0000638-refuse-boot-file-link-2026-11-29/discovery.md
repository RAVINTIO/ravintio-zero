---
title: "Discovery - 0000638-refuse-boot-file-link"
summary: "Raw discovery-pass findings: what the orchestrator knew before coaching began."
---
# Discovery - 0000638-refuse-boot-file-link

> Created at the start of discovery (P0), before the first coaching question, in every adoption mode.
> Raw findings only. Decisions belong in `design.md`, the Q&A audit trail in `build-log.md`.
> Unreadable signal: say so, and coaching proceeds.

## Header (all modes)

| Field | Value |
|-------|-------|
| Adoption mode detected | `standard-iterative` |
| Detection signal | `plan/_archive/` holds prior runs and `src/` holds the source |
| Git pre-flight | `feat/0000638-refuse-boot-file-link`, cut by the driver from the initiative branch. The step makes no checkout. |
| Skills inbox | empty |
| Track | light |

## Mode Findings

### Standard Iterative

- Current version (`docs/about.md`, `product.yml`): `0.171.0`. Step bump is minor, so the plan version is `0.172.0`. The merge queue sets the released version.
- Prior features (`plan/_archive/`): the latest is `0000633-monitor-expiry-rearm` (2026-11-29). The related run is `0000551-refuse-symlink-style-outputs` (2026-11-16), which refused a link at the style file and at the Codex writing block.
- Constraining ADRs: none found that restrict this change.
- Component map: one component, `ravintio-zero`. It owns `src/ravintio-zero/` and the mirror at `ravintio-zero/`. The two trees hold the same files.

## Findings for this step

- Backlog entry 0000592 is the only entry. Its problem, wanted outcome, and check are clear.
- `write_boot_file` in `setup.sh` and `Write-RavintioBootFile` in `setup.ps1` write the boot file through a link. The boot files are `CLAUDE.md` (claude-code) and `AGENTS.md` (codex).
- `append_override_instructions` (`>>`) and `Append-OverrideInstructions` (`Add-Content`) also append through a link. `strip_override_block` and `Remove-OverrideBlock` already skip a link.
- `install_writing_style_codex` and `Install-CodexWritingBlock` already refuse a link at `AGENTS.md` (0000551). Their line stays.
- Test pattern: `test-0000551-req-001-002-setup-sh.sh` and its `.ps1` twin build a workspace and plant a link. They run setup and assert the exit code, the target bytes, and the fixed line.
- Chart rows: the eight `## Decisions` rows that name step 25 apply. No queue item names the step. No schema or dependency change.
- Baseline run: started at 2026-11-29T23:01:10Z.
