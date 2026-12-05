## Summary

- The plan skill has a new reference, `references/plan-rules.md`, with a row in its Pack Index.
- If two or more units share a batch and run inline, the plan lists them as one unit.
- A requirement that changes a guard or a hook lists each bypass form, with one acceptance criterion for each. The requirement template has a `## Bypass forms` section.
- Each new or changed dependency gets a `Pin:` line in the build log. The plan compares the pin with the server that the project installs.
- The step pulls in backlog entries 0000681, 0000701, and 0000721, and files 0000781.

## Key decisions

- The rules sit in a reference file, because all skill files together are near their 1720 line cap.
- The step adds no `consistency-check.mjs` warning for inline units. The concurrency table does not record which units run inline.
- The pin rule leaves the library version policy unchanged.

## Test plan

- The new suite `test-0000742-req-001-003-plan-rules.sh` passes.
- The suites that name a touched file passed in a clean clone before the merge of step 0000739.
- CI runs the full suite.

## Acceptance evidence

### Checks

- The baseline of the base commit passed 593 feature suites and 19 regression suites.
- 58 suites that name a touched file passed in a clean clone, with 0 failures. The new suite and nine pack-wide suites also passed.
- The tree sync, self-description, consistency, prose, and docs checks passed.
- The agent did not run the full suite on `HEAD`. A chart row leaves that run to CI.
- P3 self-correction cycles: 0.

### Security

- One low finding: a bypass list can miss a form (`ravintio-zero/skills/ravintio-plan/references/plan-rules.md:14`).

### Execution evidence

- Three units at one `RED:` time fail `build-log-check.mjs`, and one merged unit does not.
- A requirement with four criteria fails `consistency-check.mjs`, so the split rule applies.
- Setup installs the new reference and its Pack Index row.
- A `Pin:` line for `@langfuse/client` 6.2.0 raises no build log finding.
- Unverified (docs only): the comparison with an installed server, and the reason for a lower pin.
- No report names a missing program.

### Docs edit pass

- Changed docs: `docs/architecture-overview.md`, `docs/how-zero-works.md`, and the changelog.
- One cycle, and a final `prose-check.mjs` exit code of 0.

### Review points

- The three rules are plan text. No script enforces them.
- The step did not add the warning that entry 0000681 names as optional.

## Workflow governance

| Metric | Value | Threshold | Result |
|--------|-------|-----------|--------|
| Rework loops per requirement (highest) | 1 (REQ-002) | 2 | ok |
| `Blocked:` stops | 0 | 1 | ok |
| Mid-pipeline design changes | 0 | 1 | ok |
| Human corrections at gates | 0 | 2 | ok |
| Longest CI run (seconds) | 423 (run 47488607501) | 420 | breach |

Breaches: 1. The gate reports and does not block. Counts come from marker lines only.

