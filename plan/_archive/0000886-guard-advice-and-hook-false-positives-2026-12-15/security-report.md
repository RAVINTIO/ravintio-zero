---
title: "Security Report - 0000886-guard-advice-and-hook-false-positives"
summary: "Security findings for the forced-add guard change and the scratch repo helper."
---
# Security Report - 0000886-guard-advice-and-hook-false-positives

## Findings

| Finding | Location | Severity | Mitigation |
|---------|----------|----------|------------|
| The quote scanner could end an ANSI-C quote early at an escaped quote. A later span then hid a command substitution that adds a variable path. | `src/ravintio-zero/hooks/enforcement/block-forced-add.mjs`, `stripInertQuotes` | High | Fixed in P3. A segment that holds `$'` or `$"` keeps every quote. Test: REQ-010 AC-1. |
| The quote skip applies to any `gh pr` or `gh issue` segment. A `gh` option that runs a command from a quoted value would pass. | `block-forced-add.mjs`, `GH_CALL` | Low | Not mitigated. The two subcommands run no quoted value as a command. `gh alias` and `gh api` get no skip. |
| A quoted title that holds `;` or `&&` still splits into segments. | `block-forced-add.mjs`, the separator split | Low | Not mitigated. The result stays as strict as before. |
| The helper builds a repo from caller names. A symlink in a parent folder could point outside the scratch root. | `ravintio-zero/tests/helpers/scratch-repo.sh` | Low | Mitigated. The helper compares the real path of the parent folder with the real path of the root. It refuses a symlinked target. |
| The helper writes files with names the caller gives. | `scratch-repo.sh` | Low | Mitigated. It refuses an absolute name, a `..` segment, and a leading `-`. |

## Credential handling

No credential appears in any changed file. The helper sets a fixed commit identity of `scratch@example.invalid`.

## Path traversal

The helper resolves real paths before it writes. Test: REQ-002 AC-2 and AC-3.

## Dependency risk

No dependency added.

## Data exposure

None. The hook prints fixed text and never the command.

## Risk register

| Risk | Result |
|------|--------|
| R-001 The quote skip lets a forced add pass | Mitigated. REQ-006 to REQ-010 pin each bypass form. |
| R-002 The helper reaches the real repo | Mitigated. REQ-002 tests each refusal. |
| R-003 A suite pins old text | Mitigated. The step updated the trace pin. |
| R-004 A quoted `;` still splits | Open, low. |

## Overall risk rating

Low. No critical or high finding stays unmitigated.

## Top actions before production

1. Add a hook case for each new quote form that a reviewer finds.
