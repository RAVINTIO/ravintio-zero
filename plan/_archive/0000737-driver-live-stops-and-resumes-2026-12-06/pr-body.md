## Summary

- While a step session runs, the driver records an open `Blocked:` or `Question:` line from its build log.
- The stop stays live until a later `Resolved:` line, even if the step removes the stop line.
- A new driver reads the record before it runs the step or queues its ready PR.
- A session whose last added line is a `Resolved:` line does not use up a resume.
- In one driver run, each step gets at most 5 uncounted resumes.
- Files backlog entries 0000794 to 0000801. Entry 0000795 comes from the initiative queue.

## Key decisions

- ADR-0389: the driver records live stops.
- The resume rule reads the lines that a session added, because a real build log ends with a summary table.

## Validation results

- Full suite in a clean clone: 595 feature suites and 19 regression suites passed.
- Build log check, docs checks, and prose check: pass.
- That run came before the merge of the initiative branch. After the merge, CI runs the full suite.

## Test plan

- `test-0000737-req-001-live-stop.sh`
- `test-0000737-req-002-uncounted-resume.sh`

## Acceptance evidence

### Checks

- Full suite, first run: 591 feature suites passed and 4 `setup.ps1` suites failed with a PowerShell stack overflow. All 4 passed on a rerun with no change. The cause is unknown (backlog entry 0000799).
- Full suite, second run: all passed.
- `actionlint` and `zizmor` did not run locally. `command -v` and the common install folders did not hold them. No workflow file changed.

### Security

- 0 critical, 0 high, 2 medium, 4 low. All stay open in backlog entry 0000798.
- S-001, medium: a save failure can make the driver exit and lose a recorded stop (`src/ravintio-zero/scripts/step-stops.mjs:184`).
- S-002, medium: a step can get 8 sessions in a driver run, not 3 (`src/ravintio-zero/scripts/step-stops.mjs:152`). REQ-002 allows this.

### Execution evidence

- No hand run of the driver. The human accepted the committed suites instead.
- AC-1 to AC-7 behaviour: not-verifiable by observation. The two feature suites cover it with a stub model.
- AC-7 standards text: verified by reading `ravintio-zero/standards/roadmap-standards.md`.

### Deviations

- A security review probe ran from a new folder under `/tmp` while the P3 stop was open. It is not execution evidence.
- `gate-write` refused a second scratch script during P3. The step wrote its records with the Write tool and ran no script.

### Docs edit pass

- One cycle, six edits in four files, final `prose-check.mjs` exit 0.

## Workflow governance

| Metric | Value | Threshold | Result |
|--------|-------|-----------|--------|
| Rework loops per requirement (highest) | 1 (REQ-001) | 2 | ok |
| `Blocked:` stops | 2 | 1 | breach |
| Mid-pipeline design changes | 0 | 1 | ok |
| Human corrections at gates | 0 | 2 | ok |
| Longest CI run (seconds) | 427 (run 47597941099) | 420 | breach |

Breaches: 2. The gate reports and does not block. Counts come from marker lines only.
