#!/usr/bin/env node
// Fails a branch that adds a link to the active chart under src/{component}/docs/
// (0000899 REQ-001, ADR-0412). Delivery moves the chart to plan/_archive/, so such a link goes
// stale.
//
// Usage: node chart-link-check.mjs --base REF
//
// The script reads committed lines only. It exits 0 with no such line, 1 with one or more,
// and 2 on a bad argument or a git error.

import { spawnSync } from 'node:child_process';

const NEEDLE = 'plan/current-initiative';
const DOCS = ':(glob)src/*/docs/**';

function fail(message) {
  process.stderr.write(`chart-link-check: ${message}\n`);
  process.exit(2);
}

function git(...args) {
  const r = spawnSync('git', args, { encoding: 'utf8', maxBuffer: 64 * 1024 * 1024 });
  if (r.status !== 0) fail(`git ${args[0]} failed`);
  return r.stdout;
}

const argv = process.argv.slice(2);
if (argv.length !== 2 || argv[0] !== '--base' || !argv[1] || argv[1].startsWith('-')) {
  fail('usage: chart-link-check.mjs --base REF');
}
const range = `${argv[1]}...HEAD`;
// These flags stop repo config from running a command during a diff.
const diff = ['diff', '--text', '--no-ext-diff', '--no-textconv', '--no-renames'];
const files = git(...diff, '--name-only', '-z', range, '--', DOCS).split('\0').filter(Boolean);

const bad = files.filter((file) => {
  const text = git(...diff, '--unified=0', range, '--', `:(literal)${file}`);
  const hunks = text.indexOf('\n@@');
  if (hunks < 0) return false;
  return text.slice(hunks).split('\n').some((line) => line.startsWith('+') && line.includes(NEEDLE));
});

for (const file of bad) {
  process.stdout.write(`chart-link-check: ${JSON.stringify(file)} adds a link to the active chart. Cite plan/_archive/{id}-{slug}-initiative-{date}/initiative.md instead.\n`);
}
if (bad.length === 0) process.stdout.write('chart-link-check: clean\n');
process.exit(bad.length === 0 ? 0 : 1);
