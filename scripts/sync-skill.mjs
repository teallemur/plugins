// Keeps the plugin's skill a byte-for-byte copy of skills/teallemur/ in the
// public teallemur tool repo, at the release skill-source.json records.
//
//   node scripts/sync-skill.mjs --check               fail on any difference
//   node scripts/sync-skill.mjs --update [--tag vX]   copy a release (default: the newest)
//
// SKILL_SOURCE_REPO names the tool's GitHub repo as <owner>/<name>; CI sets
// it from the repository variable of the same name. The script reads that
// repo from github.com without signing in, never prints its name, and writes
// only the skill folder and skill-source.json.
import { appendFileSync, existsSync, mkdirSync, readdirSync, readFileSync, rmSync, writeFileSync } from 'node:fs';
import { dirname, isAbsolute, join, relative, resolve, sep } from 'node:path';
import { fileURLToPath } from 'node:url';
import { gunzipSync } from 'node:zlib';

const ROOT = resolve(dirname(fileURLToPath(import.meta.url)), '..');
const RECORD = join(ROOT, 'skill-source.json');
const SKILL_DIR = join(ROOT, 'plugins', 'teallemur', 'skills', 'teallemur');
const SOURCE_DIR = 'skills/teallemur/';

function usage(message) {
  console.error(`${message}\nUsage: node scripts/sync-skill.mjs --check | --update [--tag <tag>]`);
  process.exit(2);
}

function fail(message) {
  console.error(`::error::${message}`);
  process.exit(1);
}

/** Throws unless `path` is the record or inside the skill folder. */
function assertWritable(path) {
  const full = resolve(path);
  if (full === RECORD) return;
  const rel = relative(SKILL_DIR, full);
  if (rel === '' || rel.startsWith('..') || isAbsolute(rel)) {
    throw new Error(`Refusing to write ${relative(ROOT, full)}: only the skill folder and skill-source.json change.`);
  }
}

function sourceRepo() {
  const repo = process.env.SKILL_SOURCE_REPO ?? '';
  if (!/^[A-Za-z0-9-]+\/[A-Za-z0-9._-]+$/.test(repo)) fail('Set SKILL_SOURCE_REPO to the tool\'s GitHub repo, as <owner>/<name>.');
  return repo;
}

function readRecord() {
  const record = JSON.parse(readFileSync(RECORD, 'utf8'));
  if (typeof record.tag !== 'string' || !record.tag) fail('skill-source.json has no tag.');
  if (!/^[0-9a-f]{40}$/.test(record.commit ?? '')) fail('skill-source.json: commit must be a full 40-character commit hash.');
  return record;
}

async function get(url) {
  const res = await fetch(url, { headers: { 'User-Agent': 'teallemur-plugins-sync-skill' } });
  if (!res.ok) fail(`The tool's repo answered ${res.status} for ${new URL(url).pathname.split('/').slice(3).join('/')}.`);
  return res;
}

/**
 * Reads the repo's archive at `ref`. git archive stores the commit it was
 * made from in the archive's global pax header, so a tag's archive also
 * names the tag's commit.
 * @returns {Promise<{ commit: string, files: Map<string, Buffer> }>} files by path inside the skill
 */
async function archiveAt(repo, ref) {
  const res = await get(`https://github.com/${repo}/archive/${ref}.tar.gz`);
  const tar = gunzipSync(Buffer.from(await res.arrayBuffer()));
  const files = new Map();
  let commit;
  let longPath;
  for (let at = 0; at + 512 <= tar.length; ) {
    const header = tar.subarray(at, at + 512);
    if (header.every((b) => b === 0)) break;
    const field = (start, length) => header.subarray(start, start + length).toString('utf8').replace(/\0.*$/s, '');
    const size = Number.parseInt(field(124, 12).trim() || '0', 8);
    const type = field(156, 1) || '0';
    const prefix = field(345, 155);
    const name = longPath ?? (prefix ? `${prefix}/${field(0, 100)}` : field(0, 100));
    const body = tar.subarray(at + 512, at + 512 + size);
    at += 512 + Math.ceil(size / 512) * 512;
    longPath = undefined;
    if (type === 'g') {
      commit = /(?:^|\n)\d+ comment=([0-9a-f]{40})\n/.exec(body.toString('utf8'))?.[1];
      continue;
    }
    if (type === 'x') {
      longPath = /(?:^|\n)\d+ path=([^\n]*)\n/.exec(body.toString('utf8'))?.[1];
      continue;
    }
    // Every entry sits under the archive's top folder, <repo>-<ref>/.
    const inRepo = name.slice(name.indexOf('/') + 1);
    if (!inRepo.startsWith(SOURCE_DIR)) continue;
    const inSkill = inRepo.slice(SOURCE_DIR.length);
    if (type === '5' || inSkill === '') continue;
    if (type !== '0') fail(`${inRepo} at ${ref} is not a regular file; the copy takes only files.`);
    if (inSkill.split('/').some((part) => part === '' || part === '.' || part === '..')) fail(`Unsafe path ${inRepo} at ${ref}.`);
    files.set(inSkill, Buffer.from(body));
  }
  if (!commit) fail(`The tool's archive at ${ref} names no commit.`);
  if (!files.size) fail(`The tool has no ${SOURCE_DIR} at ${ref}.`);
  return { commit, files };
}

/** The files in the plugin's skill folder, by path inside the skill. */
function localSkill() {
  const files = new Map();
  const walk = (dir) => {
    if (!existsSync(dir)) return;
    for (const entry of readdirSync(dir, { withFileTypes: true })) {
      const full = join(dir, entry.name);
      if (entry.isDirectory()) walk(full);
      else files.set(relative(SKILL_DIR, full).split(sep).join('/'), readFileSync(full));
    }
  };
  walk(SKILL_DIR);
  return files;
}

function differences(source, local) {
  const found = [];
  for (const [path, bytes] of source) {
    if (!local.has(path)) found.push(`${path} is missing from the copy.`);
    else if (!bytes.equals(local.get(path))) found.push(`${path} differs from the source.`);
  }
  for (const path of local.keys()) if (!source.has(path)) found.push(`${path} is not in the source.`);
  return found;
}

async function check() {
  const repo = sourceRepo();
  const record = readRecord();
  const { commit, files } = await archiveAt(repo, record.commit);
  if (commit !== record.commit) fail(`The tool's archive at ${record.commit} names the commit ${commit}.`);
  const found = differences(files, localSkill());
  for (const line of found) console.error(`::error file=plugins/teallemur/skills/teallemur::${line}`);
  if (found.length) fail(`The skill is not a byte-for-byte copy of the tool's ${record.tag} (${record.commit}). Run node scripts/sync-skill.mjs --update --tag ${record.tag} to restore it.`);
  console.log(`The skill is a byte-for-byte copy of the tool's ${record.tag} (${record.commit}).`);
}

async function update(tag) {
  const repo = sourceRepo();
  if (!tag) {
    // github.com sends the latest release's page on to /releases/tag/<tag>.
    const res = await get(`https://github.com/${repo}/releases/latest`);
    tag = /\/releases\/tag\/([^/?#]+)$/.exec(new URL(res.url).pathname)?.[1];
    if (!tag) fail('The tool has no latest release.');
    tag = decodeURIComponent(tag);
  }
  if (!/^[A-Za-z0-9._-]+$/.test(tag)) fail(`Not a tag name: ${JSON.stringify(tag)}.`);

  const { commit, files: source } = await archiveAt(repo, `refs/tags/${tag}`);
  const local = localSkill();
  for (const path of local.keys()) {
    if (source.has(path)) continue;
    const full = join(SKILL_DIR, ...path.split('/'));
    assertWritable(full);
    rmSync(full);
  }
  for (const [path, bytes] of source) {
    const full = join(SKILL_DIR, ...path.split('/'));
    assertWritable(full);
    mkdirSync(dirname(full), { recursive: true });
    writeFileSync(full, bytes);
  }
  assertWritable(RECORD);
  writeFileSync(RECORD, `${JSON.stringify({ tag, commit }, null, 2)}\n`);

  const changed = differences(source, local);
  console.log(changed.length
    ? `Copied the skill from the tool's ${tag} (${commit}):\n${changed.map((line) => `  ${line}`).join('\n')}`
    : `The skill in the tool's ${tag} (${commit}) is the same as the copy; only skill-source.json changed, if anything.`);
  if (process.env.GITHUB_OUTPUT) appendFileSync(process.env.GITHUB_OUTPUT, `tag=${tag}\n`);
}

const args = process.argv.slice(2);
if (args[0] === '--check' && args.length === 1) await check();
else if (args[0] === '--update' && args.length === 1) await update();
else if (args[0] === '--update' && args[1] === '--tag' && args.length === 3) await update(args[2]);
else usage('Unknown arguments.');
