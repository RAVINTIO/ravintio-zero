# Build report - 0000627-plan-names-both-test-trees

Run speed: standard.

## Phases

| Phase | Agents | Tier | Wall clock (minutes) |
|-------|--------|------|----------------------|
| P0 Discovery | 0 | primary | 1 |
| P1 Plan | 0 | primary | 1 |
| P2 Implement | 0 | primary | 1 |
| P3 Validate and Accept | 1 | primary | 26 |
| P4 Ship | 0 | primary | 0 |

## Parallelism

None applied. Each unit was one small edit, so the build log shows no batch.

## Self-corrections

0. Several commits failed the prose hook and the agent fixed each sentence at once. The agent could have avoided them by checking prose before commit.

## Suggestions

- P0: write the build log and discovery prose with the sentence limit in mind. Several commits failed on passive voice or length.
- P3: the suite wait takes 25 minutes. Start the P3 clean-clone run before the docs pass, as this run did.

## Postmortems

Postmortems: none

## Inherited failures

- `test-0000037-req-004-remove-old-folder.sh`
- `test-0000318-req-004-merge-guard-pinned.sh`
- `test-0000450-req-004-report-format.sh`

Step 12 of the initiative fixes these three.

## Workflow governance

| Metric | Value | Threshold | Result |
|--------|-------|-----------|--------|
| Rework loops per requirement (highest) | 0 | 2 | ok |
| `Blocked:` stops | 0 | 1 | ok |
| Mid-pipeline design changes | 0 | 1 | ok |
| Human corrections at gates | 0 | 2 | ok |
| Longest CI run (seconds) | 307 (run 46269251933) | 420 | ok |

Breaches: 0. The gate reports and does not block. Counts come from marker lines only.

## Dispatch by class and tier

| Class | Tier | Units | Rework |
|-------|------|-------|--------|
| content | inline | 1 | 0 |
| docs | inline | 1 | 0 |
Retrospective: plan/retrospectives/0000627-plan-names-both-test-trees-2026-11-29.md
