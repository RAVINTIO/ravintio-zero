---
title: "ADR 400: Rule text moves from large skills to reference files"
summary: "Ship and implement hold their step detail in references/ files, so the skill total keeps 120 lines under the 1720 cap."
status: "accepted"
component: "ravintio-zero"
version: "0.1.0"
---
# ADR-0400 - Rule text moves from large skills to reference files

**Feature:** 0000877-skill-line-cap-leaves-headroom
**Component:** ravintio-zero
**File:** `docs/adr/0400-skill-rule-text-moves-to-references.md`
**Date:** 2026-12-13

## Context

All skill files held 1720 of 1720 lines. Two parallel steps passed the cap together in 0000743 and neither failed alone. The step found the breach only at a base merge. The rule anchor scan in `rule_text` already reads `skills/`, so a rule that moves to a `references/` file keeps its anchor.

## Decision

Keep the cap at 1720. Move step detail from `ravintio-ship` and `ravintio-implement` into `references/` files. Each skill keeps a Pack Index and one pointer line per moved topic. A new suite holds the skill total at 1600 lines or fewer, so the skills keep 120 lines of headroom. A plan that edits a skill records the free lines under `## Test impact`.

## Alternatives Considered

| Alternative | Pros | Cons | Why Rejected |
|-------------|------|------|-------------|
| Raise the cap | No edits | The cap stops limiting skill growth | The chart bars it |
| Trim rule wording | Keeps one file per skill | Changes rule meaning and breaks pinned text | Risks the rules |
| Split a skill in two | Smaller files | Changes the skill list and every setup path | Wider than needed |

## Affected Components

| Component | Impact |
|-----------|--------|
| ravintio-zero | The ship and implement skills gain `references/` files. |

## Consequences

**Positive:**
- Later steps add skill lines without a cap failure.
- A plan shows the free lines before parallel steps collide.

**Negative:**
- A reader opens a second file to read a moved step.

**Risks:**
- A suite that reads a moved block from `SKILL.md` by path fails until its pin moves.

## Related ADRs

- ADR-0399 - related-to

## Supersedes

- None.

## Superseded By

- None.
