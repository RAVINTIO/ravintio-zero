# Verification Report - 0000881-queue-check-reads-and-recovery

**Skill:** [validate-and-accept](../../ravintio-zero/skills/ravintio-validate-and-accept/SKILL.md)
**Feature:** 0000881-queue-check-reads-and-recovery

The agent ran each check against the files in the step worktree. Each suite builds a real git repo with a bare origin and a fake `gh` or a stub `claude`.

| Requirement | Method | Observation | Outcome |
|-------------|--------|-------------|---------|
| REQ-001 | Ran `test-0000881-req-001-002-queue-reads-runs.sh` | One recovery commit after held runs. A second failed wait names runs 501 and 502. An empty run list keeps the old stop line and pushes no commit. | verified |
| REQ-002 | Ran the same suite | A completed `success` run passes a stuck check. An `in_progress` run and a `failure` run both end at the timeout. | verified |
| REQ-003 | Ran `test-0000881-req-003-billing-failure.sh` | The queue and `initiative-activate.mjs` quote the billing message. A failed check with another message gives no billing text. The helper cuts the quote to 300 characters and strips control characters. | verified |
| REQ-004 | Ran `test-0000881-req-004-restart-saves-changes.sh` | An uncommitted tracked edit lands in a commit and the tip merges. A clean worktree gets no commit. A failing pre-commit hook stops the step and keeps the edit. | verified |
| Mirror | Ran `sync-installed.mjs --check` and `pack-facts.mjs --check` | Both exit 0 | verified |
| Related suites | Ran 170 suites that name the changed files | 169 passed. `test-0000031-req-001-rename.sh` fails because step scratch under `.t/` holds clean clones that name the old folder. The step did not edit that suite or the files it counts. | verified |
| Live GitHub behaviour | A real held run or billing failure | No real GitHub run available in the step session. The fake `gh` stands in. | not-verifiable |

One criterion is `not-verifiable`: the recovery against a real GitHub hold. The agent found no missing program.
