#!/usr/bin/env node
// Appends a RED, GREEN, or Done marker line to the build log (0000575 ADR-0348).
//
// Usage: node build-log-mark.mjs <RED|GREEN|Done|in-progress|tests-run|rework> <unit or text> [--class C --tier T --effort E] [--log path]
// RED and GREEN take an optional --class. A unit with no executable check logs class docs (0000580).
//
// The script reads the clock and writes the time itself, so no session types one.
//   RED, GREEN   - {KIND}: {unit} ({time}), or {KIND}: {unit} ({class}, {time}) with --class
//   Done         - Done: {unit} ({class}, {tier}, {effort}, {time}). The three flags are required.
//   in-progress  - In progress: {unit} ({time})
//   tests-run    - Tests run: {text} ({time})
//   rework       - Rework: {text} ({time})
//   close P<n>   - fills End and Wall clock of the P<n> block and adds "- Complete: P<n> ({time})"

// The kind is not case sensitive. The default log is plan/current/build-log.md.
// The line goes at the end of the open phase block, which is the last "### P<n>:" block with no
// "Complete: P<n>" line (0000664 ADR-0401). With no open block it goes above the "---" divider that
// precedes a "## Summary" heading (0000630 ADR-0364), or before the heading with no divider.
// With no heading it goes at the end.
// A refusal exits 2 with one stderr line and changes no file. A refusal is a bad kind,
// a missing unit, a missing Done flag, a class outside the five unit classes, an inline or docs
// unit with no earlier RED and GREEN line (0000653), a log that does not exist, or a symlinked log.

import { readFileSync, writeFileSync, lstatSync } from 'node:fs';

const KINDS = {
  red: 'RED', green: 'GREEN', done: 'Done',
  'in-progress': 'In progress', 'tests-run': 'Tests run', rework: 'Rework', close: 'Close',
};
const CLASSES = ['content', 'code', 'test', 'config', 'docs'];

function refuse(message) {
  process.stderr.write(`build-log-mark: ${message}\n`);
  process.exit(2);
}

const positional = [];
const flags = {};
const args = process.argv.slice(2);
for (let i = 0; i < args.length; i++) {
  if (args[i].startsWith('--')) {
    const name = args[i].slice(2);
    if (!['class', 'tier', 'effort', 'log'].includes(name)) refuse(`unknown flag ${args[i]}`);
    if (i + 1 >= args.length) refuse(`${args[i]} needs a value`);
    flags[name] = args[++i];
  } else {
    positional.push(args[i]);
  }
}

if (positional.length === 0) refuse('Usage: build-log-mark.mjs <RED|GREEN|Done> <unit>');
const kind = KINDS[positional[0].toLowerCase().replace(/ /g, '-')];
if (!kind) refuse(`unknown kind ${positional[0]}`);
const unit = positional.slice(1).join(' ').trim();
if (!unit) refuse('the unit is missing');
if (/[\r\n]/.test(unit)) refuse('the unit holds a line break');

const time = new Date().toISOString().replace(/\.\d{3}Z$/, 'Z');
let line;
for (const name of ['class', 'tier', 'effort']) {
  if (flags[name] !== undefined && /[\r\n,()]/.test(flags[name])) refuse(`--${name} holds a character that breaks the line`);
}
if (kind === 'Done') {
  for (const need of ['class', 'tier', 'effort']) {
    if (!flags[need]) refuse(`Done needs --${need}`);
  }
  if (!CLASSES.includes(flags.class)) refuse(`the class ${flags.class} is not one of ${CLASSES.join(', ')}`);
  line = `- Done: ${unit} (${flags.class}, ${flags.tier}, ${flags.effort}, ${time})`;
} else if (kind === 'In progress' || kind === 'Tests run' || kind === 'Rework') {
  // These kinds take free text in place of a unit and no flags (0000671, 0000780).
  if (flags.class || flags.tier || flags.effort) refuse(`${kind} takes no --class, --tier, or --effort`);
  line = `- ${kind}: ${unit} (${time})`;
} else if (kind === 'Close') {
  // Close P<n> fills End and Wall clock of the block and adds its Complete line (0000759).
  if (flags.class || flags.tier || flags.effort) refuse('Close takes no --class, --tier, or --effort');
  if (!/^P[0-4]$/.test(unit)) refuse('Close needs a phase, as P2');
  line = `- Complete: ${unit} (${time})`;
} else if (kind === 'Close') {
  // Close P<n> fills End and Wall clock of the block and adds its Complete line (0000759).
  if (flags.class || flags.tier || flags.effort) refuse('Close takes no --class, --tier, or --effort');
  if (!/^P[0-4]$/.test(unit)) refuse('Close needs a phase, as P2');
  line = `- Complete: ${unit} (${time})`;
} else {
  line = `- ${kind}: ${unit} (${flags.class ? `${flags.class}, ` : ''}${time})`;
}

const log = flags.log ?? 'plan/current/build-log.md';
let text;
try {
  if (lstatSync(log).isSymbolicLink()) refuse(`${log} is a symlink`);
  text = readFileSync(log, 'utf8');
} catch {
  refuse(`cannot read ${log}`);
}

if (kind === 'Done' && (flags.tier === 'inline' || flags.class === 'docs')) {
  // An inline or docs unit needs both markers before Done, as check 7 of build-log-check.mjs requires (0000653).
  const escaped = unit.replace(/[.*+?^${}()|[\]\\]/g, '\\$&');
  for (const word of ['RED', 'GREEN']) {
    const lead = word === 'RED' ? '(?:Skipped: RED|RED:)' : `${word}:`;
    if (!new RegExp(`^\\s*(?:[-*]\\s*)?${lead}\\s*${escaped}\\s+\\(`, 'm').test(text)) {
      refuse(`${flags.tier === 'inline' ? 'an inline' : 'a docs'} unit needs a "${word}: ${unit}" line before Done`);
    }
  }
}

const lines = text.split('\n');

// A block runs from its "### P<n>:" heading to the next "##" or "###" heading or "---" divider, or to
// the end of the log. The open block is the last one with no "Complete: P<n>" line (0000664).
const blocks = [];
for (let i = 0; i < lines.length; i++) {
  const h = /^### P([0-4]):/.exec(lines[i]);
  if (!h) continue;
  let end = i + 1;
  while (end < lines.length && !/^(#{2,3} |---\s*$)/.test(lines[end])) end++;
  const body = lines.slice(i, end).join('\n');
  const closed = new RegExp(`^\\s*(?:[-*]\\s*)?Complete:\\s*P${h[1]}\\b`, 'm').test(body);
  blocks.push({ n: h[1], start: i, end, closed });
}

let block = [...blocks].reverse().find((b) => !b.closed) ?? null;
if (kind === 'Close') {
  block = blocks.find((b) => `P${b.n}` === unit) ?? null;
  if (!block) refuse(`the log has no ${unit} block`);
  if (block.closed) refuse(`the ${unit} block already has a Complete line`);
  const row = (name) => lines.findIndex((l, i) => i > block.start && i < block.end && new RegExp(`^\\|\\s*${name}\\s*\\|`).test(l));
  const rows = { start: row('Start'), end: row('End'), wall: row('Wall clock') };
  if (rows.end < 0 || rows.wall < 0) refuse(`the ${unit} block has no End or Wall clock row`);
  const started = rows.start < 0 ? null : /`(\d{4}-\d{2}-\d{2}T\d{2}:\d{2}:\d{2}Z)`/.exec(lines[rows.start]);
  if (!started) refuse(`the ${unit} block has no readable Start time`);
  const minutes = Math.round((Date.parse(time) - Date.parse(started[1])) / 60000);
  if (!(minutes >= 0)) refuse(`the ${unit} Start time is after the clock`);
  lines[rows.end] = `| End | \`${time}\` |`;
  lines[rows.wall] = `| Wall clock | \`${minutes}\` |`;
}
const at = lines.findIndex((l) => /^## Summary/.test(l));
if (block && block.end === lines.length) {
  writeFileSync(log, lines.join('\n').replace(/\n*$/, '\n') + line + '\n');
} else if (block) {
  let insert = block.end;
  while (insert > block.start + 1 && lines[insert - 1].trim() === '') insert--;
  lines.splice(insert, 0, line);
  writeFileSync(log, lines.join('\n'));
} else if (at >= 0) {
  let insert = at;
  while (insert > 0 && lines[insert - 1].trim() === '') insert--;
  if (insert > 0 && lines[insert - 1].trim() === '---') {
    insert--;
    while (insert > 0 && lines[insert - 1].trim() === '') insert--;
  }
  lines.splice(insert, 0, line);
  writeFileSync(log, lines.join('\n'));
} else {
  writeFileSync(log, text.replace(/\n*$/, '\n') + line + '\n');
}
process.stdout.write(`${line}\n`);
