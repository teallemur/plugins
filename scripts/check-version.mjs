// The version in plugins/teallemur/.claude-plugin/plugin.json is the one
// version. OpenAI's manifest and the top CHANGELOG.md entry must match it,
// and the marketplaces carry none, so an install always gets the plugin
// folder's own version.
//
//   node scripts/check-version.mjs             check
//   node scripts/check-version.mjs --tag v1.2.3  also fail unless the tag is v<version>
//
// Writes version=<version> to GITHUB_OUTPUT when that is set.
import { appendFileSync, readFileSync } from 'node:fs';
import { dirname, join, resolve } from 'node:path';
import { fileURLToPath } from 'node:url';

const ROOT = resolve(dirname(fileURLToPath(import.meta.url)), '..');
const SOURCE = 'plugins/teallemur/.claude-plugin/plugin.json';
const problems = [];

function read(path) {
  try {
    return readFileSync(join(ROOT, path), 'utf8');
  } catch {
    problems.push({ file: path, message: `${path} is missing.` });
    return undefined;
  }
}

function json(path) {
  const text = read(path);
  if (text === undefined) return undefined;
  try {
    return JSON.parse(text);
  } catch (err) {
    problems.push({ file: path, message: `${path} is not valid JSON: ${err.message}` });
    return undefined;
  }
}

const args = process.argv.slice(2);
if (!(args.length === 0 || (args.length === 2 && args[0] === '--tag'))) {
  console.error('Usage: node scripts/check-version.mjs [--tag v<version>]');
  process.exit(2);
}

const version = json(SOURCE)?.version;
if (typeof version !== 'string' || !/^\d+\.\d+\.\d+$/.test(version)) {
  problems.push({ file: SOURCE, message: `${SOURCE} needs a version such as 1.0.0, not ${JSON.stringify(version ?? null)}.` });
} else {
  const openai = json('openai/plugin.json');
  if (openai && openai.version !== version) {
    problems.push({ file: 'openai/plugin.json', message: `openai/plugin.json has version ${JSON.stringify(openai.version ?? null)}, but ${SOURCE} has ${version}. Raise both together.` });
  }

  const changelog = read('CHANGELOG.md');
  if (changelog !== undefined) {
    const top = /^## (.+)$/m.exec(changelog)?.[1].trim();
    if (top !== version) {
      problems.push({ file: 'CHANGELOG.md', message: `The top entry of CHANGELOG.md is ${JSON.stringify(top ?? null)}, but ${SOURCE} has ${version}. Add a "## ${version}" entry at the top.` });
    }
  }

  if (args[0] === '--tag' && args[1] !== `v${version}`) {
    problems.push({ file: SOURCE, message: `The tag is ${args[1]}, but ${SOURCE} has ${version}, so its tag is v${version}.` });
  }
}

for (const path of ['.claude-plugin/marketplace.json', '.agents/plugins/marketplace.json']) {
  for (const entry of json(path)?.plugins ?? []) {
    if (entry && 'version' in entry) {
      problems.push({ file: path, message: `${path} sets a version for ${JSON.stringify(entry.name)}. Remove it: the version comes from ${SOURCE}.` });
    }
  }
}

for (const { file, message } of problems) console.log(`::error file=${file}::${message}`);
if (problems.length) process.exit(1);

if (process.env.GITHUB_OUTPUT) appendFileSync(process.env.GITHUB_OUTPUT, `version=${version}\n`);
console.log(`Version ${version}: openai/plugin.json and CHANGELOG.md agree, and neither marketplace sets a version.`);
