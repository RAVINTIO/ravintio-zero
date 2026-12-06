# Security Report - Ship fails a weakened manifest

**Skill:** [validate-and-accept](../skills/ravintio-validate-and-accept/SKILL.md)
**Feature:** 0000750-ship-fails-weakened-manifest
**Wave:** none
**Version:** not yet assigned

> It is advisory - the review makes no code changes. All findings require human review before action.

## Summary

**Overall Risk Assessment:** low
**Components Reviewed:** ravintio-zero (the `src/ravintio-zero` copy has an identical diff)
**Review Scope:** code review, dependency audit, threat model

The guard closes the bypasses that the feature targets. These forms all fail ship or print a `weakened:` line:

- Starter mode.
- A `.yml` that becomes a link or gitlink.
- A duplicate `mode` key.
- CRLF and BOM text.
- A case-changed manifest path.
- A schema delete together with other changes.

Two paths still let a branch weaken the doc rules and pass ship. Neither is high. The report lists both as S-001 and S-002.

Probes ran in scratch repos under `mktemp -d`. The agent removed the repos.

## Findings

| ID | Severity | Category | Component | Description | Recommendation | Status |
|----|----------|----------|-----------|-------------|----------------|--------|
| S-001 | medium | config | ravintio-zero | `ravintio-zero/scripts/docs-check.mjs:242` fails only a schema with status `D`. A branch that replaces `docs/manifest/manifest.schema.json` with a dangling symlink has status `T`. Line 247 keeps ship running, but `check` reports "not enabled" at line 97 and exits 0, because `fs.existsSync` follows the link. Probe: base with a valid manifest, branch commits the dangling link. `ship` exits 0 with `ship ok` and no line. `check` exits 0. Every content rule (limits, sections, scope) is then off for the repo. | Fail ship when the schema at `HEAD` is not a regular file (`ls-tree` mode not `100*`). Use `lstat` in `enabled()`. | mitigated |
| S-002 | low | config | ravintio-zero | `ravintio-zero/scripts/docs-check.mjs:207` skips the compare for an added manifest. A branch moves `docs/a.md` to `docs/b.md`, deletes `a.md.yml`, and adds `b.md.yml` with `mode: starter` and raised limits. Ship exits 0. Line 191 prints a line only for each glob the deleted manifest held. A base manifest with `update_when: []` gives no line at all. `check` also exits 0 in the probe. A reviewer sees the doc move in the diff, so the exposure is limited. | For an added manifest, compare against the deleted manifest whose doc content it takes over, or print `weakened: new manifest has mode: starter` for any added manifest in starter mode. Report raised limits of a deleted manifest. | open |
| S-003 | low | injection | ravintio-zero | File names reach output unescaped at `docs-check.mjs:213` and `docs-check.mjs:191` (`${file}`), and at `docs-check.mjs:267` (`causes[0]`). A name that holds a newline or an escape sequence forges a line that starts `docs-check: `. Probe: `docs/manifest/q\ndocs-check: ship ok.yml` prints a line `docs-check: ship ok.yml invalid-manifest: ...`. A `src/` file name with a newline can end in an exact `docs-check: ship ok` line in the `triggered by` text. The exit code is unaffected. The skill copies `weakened:` lines into a PR body, so the forged text can reach the PR. | Print each path with `JSON.stringify`, as the glob output already does at line 195. | open |
| S-004 | low | config | ravintio-zero | `reportWeakenings` (`docs-check.mjs:190`) covers removed globs and raised limits only. A change to `sections` (more allowed headings), `out_of_scope` (a removed exclusion), `type`, or `scope` passes with no line. Probe: `type: how-to` with a changed `scope` printed nothing. This matches ADR-0389 scope but leaves the weakening in the task's list incomplete. | Print a `weakened:` line when `sections` gains an item or `out_of_scope` loses one. Decide on `type` in a follow-up. | open |
| S-005 | low | config | ravintio-zero | `weakened:` lines never change the exit code (`docs-check.mjs:19`, `docs-check.mjs:270`). The control relies on the agent copying each line into the PR body, which the skill instructs at `ravintio-zero/skills/ravintio-ship/SKILL.md:64` and the human then reads. Nothing enforces it. | Accept for now. Add a PR-body check in a later hook. | accepted |
| S-006 | informational | config | ravintio-zero | `docs-check.mjs:250` still reads the trigger manifests from the working tree, so an uncommitted edit removes a trigger. Probe: an uncommitted `mode: starter` edit passes ship, which is right. An uncommitted glob removal is the case in backlog entry 0000795. | Tracked in 0000795. | accepted |
| S-007 | informational | injection | ravintio-zero | `globToRegex` at `ravintio-zero/hooks/enforcement/docs-rules.mjs:107` has no `s` flag, so `**` does not match a file name that holds a newline. Probe: a branch adds only `src/evil\n.ts`, and ship prints `no doc is triggered` and exits 0. The code predates this feature. | Filed as backlog entry 0000796. | open |

No finding rates critical or high.

### Probes that held

| Probe | Result |
|-------|--------|
| `mode: starter`, quoted or not, with CRLF text | Exit 1, `starter-added`. |
| Duplicate `mode` key | Exit 1, `invalid-manifest`. |
| BOM at the head of a manifest | Exit 1, `invalid-manifest`. |
| Manifest replaced by a symlink | Exit 1, `invalid-manifest`. |
| Case-changed manifest path (`A.md.yml`) | Exit 1, `doc must be docs/A.md`, plus the removed-glob line. |
| `.yml` outside `docs/manifest/` | Not a manifest, ship ok. No governed doc is affected. |
| Uppercase `.YML` extension | The old manifest shows as deleted with a line, and `check` exits 1 with `missing-manifest`. |
| Mode change 100644 to 100755 only | Exit 0, no weakening. Correct. |
| Gitlink (160000) at a manifest path | Rejected by the `100` prefix test at line 180. |
| Merge commit, then starter | Exit 1. The compare uses the merge base. |
| `--base` with no common ancestor | Exit 2, `could not diff`. |
| Deleted schema with other changes | Exit 1, `schema-removed`. |
| Deleted manifest | A line per glob, and `check` exits 1 with `missing-manifest`. |

## Dependency Audit

| Package | Current Version | Known CVEs | Severity | Action Required |
|---------|----------------|------------|----------|----------------|
| none added | not applicable | none | not applicable | none |

The change uses `node:fs`, `node:path`, and `node:child_process` only. The change leaves `package.json` and the lock files alone.

## Threat Model

| Threat | Attack Vector | Affected Component | Likelihood | Impact | Existing Mitigation | Gap |
|--------|--------------|-------------------|------------|--------|--------------------|----|
| Branch weakens a manifest and ships silently | Starter mode, removed glob, raised limit | ravintio-zero | low | medium | Compare at merge base, `starter-added`, `weakened:` lines | S-001, S-002, S-004 |
| Command injection through paths | Path or `--base` passed to git | ravintio-zero | low | high | `execFileSync` with an argument array, `--` before paths, a leading-dash check on `--base`, `git ls-tree` and `git show` take literal paths | none found |
| Output forgery | File name with a newline or escape code | ravintio-zero | low | low | Glob output is JSON-quoted | S-003 |
| Path traversal and links | Manifest or schema as a link | ravintio-zero | low | medium | Regular-file test at line 180, `lstat` in `read()` | S-001 for the schema |
| Trigger evasion | File name with a newline | ravintio-zero | low | medium | None | S-007 |
| Credential exposure | A secret in a manifest or in output | ravintio-zero | low | low | The code reads no credential, writes no file, and makes no network call. Output holds paths and globs capped at 200 characters | none |
| Data exposure | Output of manifest text | ravintio-zero | low | low | Only globs, limits, and paths print | none |
| Resource use | Large manifest or glob | ravintio-zero | low | low | Wildcard cap of 4, 64 MB buffer, exit 2 on overflow | none |

## Recommendations

Ordered by priority:

1. Fail ship when the schema is not a regular file at `HEAD`, and use `lstat` in `enabled()` (S-001).
2. Report an added manifest that carries `mode: starter` or raised limits against a deleted manifest (S-002).
3. Print every path with `JSON.stringify` (S-003).
4. Add `sections` and `out_of_scope` changes to the `weakened:` lines (S-004).
5. Pick up backlog entries 0000795 and 0000796 (S-006, S-007).
