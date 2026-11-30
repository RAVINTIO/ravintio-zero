---
title: "Risk Register - 0000661-gate-write-bare-root-filename"
summary: "Risks and assumptions for the gate-write change."
status: "active"
version: "0.1.0"
---
# Risk Register - 0000661-gate-write-bare-root-filename

| ID | Category | Risk | Likelihood | Impact | Mitigation |
|----|----------|------|------------|--------|------------|
| R-001 | security | A bare entry matches a file in a subfolder and allows a write the design does not list. | low | medium | The match is exact on the root path. A test pins `plan/x/product.yml`. |
| R-002 | technical | A `cd` parse error blocks a valid write. | low | low | An unknown `cd` argument leaves later targets unchecked. |
| R-003 | security | A `cd` hides a write to an unlisted folder. | low | medium | The hook resolves the folder, so the normal design check blocks it. A test pins it. |
| R-004 | technical | A `cd` in a subshell changes the folder for later commands only in the hook. | medium | low | Assumption A-001. The error blocks or allows by the design check, never silently. |
| R-005 | technical | The two pack trees drift apart. | low | medium | `sync-installed.mjs --check` and the mirror edit in each unit. |
