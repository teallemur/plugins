# Teal Lemur plugins

The Teal Lemur plugin for Claude, Claude Code, ChatGPT and Codex. It lets your
AI look after your hosted Teal Lemur workspaces, and teaches it to design in a
Teal Lemur design repo.

This repo is the plugin's source:

- [`plugins/teallemur`](plugins/teallemur) is the plugin for Claude. Its
  [README](plugins/teallemur/README.md) says what it does, what it runs and
  what data it sends.
- [`openai`](openai) holds the manifest, server settings and icons for ChatGPT
  and Codex. Each release builds OpenAI's package from them and the plugin's
  skill, README and licence.
- The design skill is a byte-for-byte copy of the skill in the
  source-available `teallemur` tool's public repo, at the release and commit
  [`skill-source.json`](skill-source.json) names. Changes to the skill are
  made there, and copied here by pull request. `scripts/sync-skill.mjs`
  checks and updates the copy; set `SKILL_SOURCE_REPO` to the tool's GitHub
  repo, as `<owner>/<name>`, to run it.

## Install

In Claude Code:

```
/plugin marketplace add teallemur/plugins
/plugin install teallemur@teallemur
```

Then run `/mcp`, choose `teallemur` and sign in with your Teal Lemur account.

In Codex:

```
codex plugin marketplace add teallemur/plugins
codex plugin add teallemur@teallemur
```

In Codex this adds the design skill. Add the Teal Lemur server once yourself,
then sign in in your browser:

```
codex mcp add teallemur --url https://mcp.teallemur.com/mcp --oauth-client-id teallemur-codex
codex mcp login teallemur --scopes read,manage
```

## Evaluations

[`evals`](evals) holds test cases for the design skill, in the format
`claude plugin eval` runs. They sit outside the plugin folder, so they don't
ship with the plugin. Each case works in an empty folder or in a small design
repo for Harbor, a made-up notes app, and needs no Teal Lemur account.

Run them with Claude Code from the repo root. Each case also runs without the
plugin, so the report shows what the plugin adds. Results go to
`evals/results/`.

```
bash scripts/eval.sh --model haiku
```

## Releases

Each release is a tag, `v<version>`, with OpenAI's package attached. The
version in [`plugins/teallemur/.claude-plugin/plugin.json`](plugins/teallemur/.claude-plugin/plugin.json)
is the one version: `openai/plugin.json` and the top entry of the
[changelog](CHANGELOG.md) match it, and `scripts/check-version.mjs` checks
that they do.

## Help

- Documentation: https://teallemur.com/help/agents.md
- Questions and help: our Discord community, https://discord.gg/YQySmNrT2T
- Security reports: contact@teallemur.com

## Licence

[MIT](LICENSE)
