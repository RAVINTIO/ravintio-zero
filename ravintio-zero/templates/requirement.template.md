---
title: "Requirement: {{req-id}} - {{feature-name}}"
summary: "Detailed requirements for this specific functional feature."
status: "draft | active"
version: "0.1.0"
---
# Requirement: {{req-id}} - {{feature-name}}

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** {{feature-id}}
**Source:** {{user story ID from design.md, e.g. US-001}}
**Priority:** must-have | should-have

## User Story

> One requirement doc = one user story.

As a [role], I [action], so that [outcome].

## Functional Requirements
- {{specific, testable requirement 1}}
- {{specific, testable requirement 2}}

## Acceptance Criteria
<!-- Each criterion is one checkbox line with indented Given, When, and Then bullets. And and But continue the step above. The limit of three criteria counts checkbox lines, not steps. -->
<!-- rule: piv-template-empty-input -->
<!-- For each list output, write one criterion for the empty list. Put the empty list in Given and the exact output in Then. -->
<!-- rule: piv-template-ac-lines -->
- [ ] AC-{n}: {short name}
  - Given {starting state}
  - When {action}
  - Then {observable outcome}
- [ ] AC-{n}: {short name}
  - Given {starting state}
  - When {action}
  - Then {observable outcome}

## Bypass forms

<!-- conditional: only include when this requirement changes a guard or a hook. Delete if not applicable. -->

<!-- rule: piv-template-bypass-forms -->
Include this section only when the requirement changes a guard or a hook. Delete it otherwise. List each input that could get past the changed check, and write one acceptance criterion for each form. Keep the rows Parentheses, `case` pattern, Redirect, and Brace group, then add a row for each other form.

| Form | Acceptance criterion |
|------|----------------------|
| Parentheses, such as a subshell | AC-{n} |
| `case` pattern | AC-{n} |
| Redirect | AC-{n} |
| Brace group | AC-{n} |
| {{other form that the changed check reads}} | AC-{n} |

## Dependencies
- {{Any other components or requirements this depends on}}

## Input Validation

<!-- rule: piv-template-input-condition -->
<!-- conditional: only include when this requirement reads untrusted external content into displayed or injected output, or takes a number or time as input. Delete if not applicable. -->

- [ ] Input source: {{filesystem path | hook stdin field | env var name | other}}
- [ ] Allowed character pattern: `{{e.g. [a-zA-Z0-9\-_.]}}`, all other characters stripped before use
- [ ] maximum length: {{N}} characters, the system truncates content beyond this limit
<!-- rule: piv-template-numeric-range -->
- [ ] Numeric range, for a number or time: lower bound {{min}} and upper bound {{max}}
- [ ] Failure behaviour: {{e.g. substitute default value "unknown" and continue | exit with code 0 | throw error}}
- [ ] Logging policy: {{raw value not logged | raw value logged at debug level only | sanitised value only in output}}

