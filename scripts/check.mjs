import { execFileSync } from 'node:child_process';
import { existsSync, mkdtempSync, readFileSync, readdirSync, rmSync } from 'node:fs';
import { tmpdir } from 'node:os';
import { dirname, join, resolve } from 'node:path';
import { fileURLToPath } from 'node:url';

const root = resolve(fileURLToPath(new URL('../', import.meta.url)));
function checkLinks(file, base) {
  const source = readFileSync(file, 'utf8');
  for (const [, href] of source.matchAll(/\]\(([^)]+)\)/g)) {
    if (/^https?:/.test(href)) continue;
    const path = decodeURIComponent(href.split('#')[0]);
    if (!path) continue;
    const target = resolve(dirname(file), path);
    if (!target.startsWith(base + '/') && !target.startsWith(base + '\\') || !existsSync(target)) {
      throw new Error(file + ' → ' + href);
    }
  }
}

const temp = mkdtempSync(join(tmpdir(), 'itscommit-'));
const team = join(temp, 'team');
function run(cwd, ...args) {
  execFileSync(process.execPath, args, { cwd, stdio: 'inherit' });
}
try {
  run(root, 'scripts/export-team.mjs', team);
  for (const base of [root, team]) {
    const dirs = base === root ? ['docs', 'workshops'] : ['docs'];
    const files = ['README.md', 'CONTRIBUTING.md'];
    for (const dir of dirs) {
      for (const file of readdirSync(join(base, dir), { recursive: true })) {
        if (file.endsWith('.md')) files.push(join(dir, file));
      }
    }
    for (const file of files) checkLinks(join(base, file), base);
  }
  run(root, '--check', 'workshops/ws1/starter/app.js');
  run(team, '--check', 'public/app.js');
  run(team, '--test', 'server.test.mjs');
} finally {
  rmSync(temp, { recursive: true, force: true });
}
