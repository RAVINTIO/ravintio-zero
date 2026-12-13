# Verification Report - 0000877-skill-line-cap-leaves-headroom

**Skill:** [validate-and-accept](../../ravintio-zero/skills/ravintio-validate-and-accept/SKILL.md)
**Feature:** 0000877-skill-line-cap-leaves-headroom

The agent ran each check against the files in the step worktree.

| Requirement | Method | Observation | Outcome |
|-------------|--------|-------------|---------|
| REQ-001 | Counted lines of `ravintio-ship/SKILL.md` and ran the anchor suite | 131 lines. All 50 ship anchors resolve once. | verified |
| REQ-002 | Counted lines of `ravintio-implement/SKILL.md` and ran the anchor suite | 137 lines. All 27 implement anchors resolve once. | verified |
| REQ-003 | Ran `cat ravintio-zero/skills/*/SKILL.md \| wc -l` and the two cap suites | 1564 lines, 156 under the cap. Both cap suites pass with 1720. | verified |
| REQ-004 | Ran `test-0000877-req-004-plan-free-lines.sh` | 3 passed, 0 failed. The plan skill holds 213 lines, as before. | verified |
| Mirror | Ran `sync-installed.mjs --check` and `pack-facts.mjs --check` | Both exit 0 | verified |
| Pins | Ran the 13 suites that read moved text | Each passes after its pin moved | verified |

No criterion is `not-verifiable`. The agent found no missing program.
