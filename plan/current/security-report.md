---
title: "Security Report - 0000661-gate-write-bare-root-filename"
summary: "Security review of the gate-write widening."
---
# Security Report - 0000661-gate-write-bare-root-filename

| Finding | Location | Severity | Mitigation |
|---------|----------|----------|------------|
| A bare entry could match a subfolder file | `ravintio-zero/hooks/enforcement/gate-write.mjs`, `matchesComponentPath` | Low | An exact match applies to a bare entry. Tests pin `sub/product.yml` and `other.yml`. |
| A `cd` could move a write out of the design | `gate-write.mjs`, `shellTargets` | Low | The hook joins the `cd` folder to the target and runs the normal design check. A test pins `cd src`. |
| A `cd` with an expansion leaves later targets unchecked | `gate-write.mjs`, `shellTargets` | Low | The hook already passed an unknown target. The change adds no new bypass. |
| A `cd` inside a subshell counts for the rest of the command | `gate-write.mjs`, `shellTargets` | Low | Recorded in ADR-0372 and risk R-004. |
| A header word reads as a bare entry | `gate-write.mjs`, `BARE_FILE_RE` | Low | The pattern needs an extension. Tests pin `Path` and `In:`. |

**Credentials:** none in the change. **Path traversal:** the hook resolves real paths before it compares. **Dependencies:** none added.

Overall risk: Low. The code mitigates or records all five risks in the register. No critical or high finding is open.
