---
title: "Acceptance Evidence - 0000737-driver-live-stops-and-resumes"
summary: "Check results, security findings, and execution evidence for the PR."
---
# Acceptance Evidence - 0000737-driver-live-stops-and-resumes

## Checks

- Full suite, second run, clean clone: 595 feature suites and 19 regression suites passed.
- Full suite, first run: 591 feature suites passed and 4 `setup.ps1` suites failed with a PowerShell stack overflow. All 4 passed on a rerun with no change. The cause is unknown (backlog entry 0000799).
- Backlog index, pack facts, installed copy, prose, prose baseline, docs, README structure, and ignored files: pass.
- Archetype gates: none installed.
- `actionlint` and `zizmor` did not run locally. `command -v` and the common install folders did not hold them. No workflow file changed.
- P3 self-correction cycles: 0.

## Security

- 0 critical, 0 high, 2 medium, 4 low. All stay open in backlog entry 0000798.
- S-001, medium: a save failure can make the driver exit and lose a recorded stop (`src/ravintio-zero/scripts/step-stops.mjs:184`).
- S-002, medium: a step can get 8 sessions in a driver run, not 3 (`src/ravintio-zero/scripts/step-stops.mjs:152`). REQ-002 allows this.

## Execution evidence

- No hand run of the driver. The human accepted the committed suites instead.
- AC-1 to AC-7 behaviour: not-verifiable by observation. The two suites of feature 0000737 cover it with a stub model.
- AC-7 standards text: verified by reading `ravintio-zero/standards/roadmap-standards.md`.

## Deviations

- A security review probe ran from a new folder under `/tmp` while the P3 stop was open. It is not execution evidence.
- `gate-write` refused a second scratch script during P3. The step wrote its records with the Write tool and ran no script.

## Docs edit pass

- One cycle, six edits in four files, final `prose-check.mjs` exit 0.
