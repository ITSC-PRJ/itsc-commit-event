import { mkdirSync, readFileSync, writeFileSync } from 'node:fs';
import { dirname, join, resolve } from 'node:path';
import { fileURLToPath } from 'node:url';

const root = fileURLToPath(new URL('../', import.meta.url));
const out = resolve(process.argv[2] || 'team-template');
mkdirSync(out); // Refuse to overwrite an existing team.
function copy(source, target, links = {}) {
  let data = readFileSync(join(root, source), 'utf8');
  for (const [from, to] of Object.entries(links)) {
    data = data.replaceAll('](' + from, '](' + to);
  }
  const path = join(out, target);
  mkdirSync(dirname(path), { recursive: true });
  writeFileSync(path, data, { flag: 'wx' });
}

const resources = 'docs/team-resources/';
copy(resources + 'team-readme.md', 'README.md', {
  '../': 'docs/', 'team-progress.md': 'docs/team-progress.md', 'proposal.md': 'docs/proposal.md'
});
copy(resources + 'contributing.md', 'CONTRIBUTING.md', { '../': 'docs/' });
copy(resources + 'team-progress.md', 'docs/team-progress.md');
copy(resources + 'proposal.md', 'docs/proposal.md', { '../': '' });
for (const name of ['project-brief', 'windows-setup', 'github-workflow', 'team-playbook', 'testing-and-demo']) {
  const file = 'docs/' + name + '.md';
  copy(file, file, {
    'team-resources/team-progress.md': 'team-progress.md',
    'team-resources/team-readme.md': '../README.md',
    'team-resources/contributing.md': '../CONTRIBUTING.md',
    'team-resources/proposal.md': 'proposal.md',
  });
}
for (const file of ['ISSUE_TEMPLATE/bug.yml', 'ISSUE_TEMPLATE/feature.yml', 'ISSUE_TEMPLATE/task.yml', 'PULL_REQUEST_TEMPLATE.md']) {
  copy(resources + 'github/' + file, '.github/' + file);
}
for (const file of ['server.mjs', 'server.test.mjs', 'public/index.html', 'public/app.js', '.env.example']) {
  copy('starter/' + file, file);
}
copy('starter/check.yml', '.github/workflows/check.yml');
copy('.editorconfig', '.editorconfig');
copy('.gitignore', '.gitignore');
console.log(out);
