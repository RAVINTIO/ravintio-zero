## Acceptance evidence

- Checks: lint, typecheck, and build do not apply to this change. The test step and the archetype gates ran. The self-correction count is 0.
- Pack suite: 549 feature suites and 19 regression suites passed in a clean clone, with 0 failures. The baseline had 0 failures, so no suite counts as inherited. The run printed `OS gap: local macos, CI ubuntu, windows`.
- Execution: the new suite passes in both pack trees with 5 passed and 0 failed. All 7 verification rows show verified. No criterion is `not-verifiable`.
- Security: 0 critical and 0 high findings. The rating is low.
- Docs edit pass: the agent reviewed 3 changed docs inline, so no subagent ran. The cycle count is 0 and `prose-check.mjs` exits 0.
- Search evidence: no report names a missing program.
