# Teal Lemur

Design repos for teams that build with AI agents: plain HTML screens, checked on every change and shown as a board with before-and-after previews.

This app lets you look after your hosted Teal Lemur workspaces by asking your AI. Ask whether the latest build of your boards passed, which pull requests have open previews, or who is in a workspace and who owns it. Your AI can also make changes for you: create your first workspace, change a member's role, remove a member, or cancel an invite link.

Design skill: the plugin also teaches your AI to design in a Teal Lemur design repo, from the brief to tokens, components and screens, and to check and build the repo with the source-available teallemur tool on your computer before asking for review. This part needs an AI tool that can run programs on your computer, such as Claude Code, Cowork or Codex.

To use it, sign in with your Teal Lemur account and allow your AI to read and change your workspaces. Then ask in your own words.

What it sends: your AI receives the workspace data it asks for, such as your workspaces, the people in them and their roles, and how your boards and previews are building, but never the files of your boards and previews. That data then goes to your AI tool's provider, under that provider's privacy policy. You can disconnect it at any time. Its access ends after 30 days without use, and at most 60 days after you sign in to it.

You need a hosted Teal Lemur account. Boards show once a workspace owner has connected GitHub in the app. Paying, connecting GitHub, making invite links and deleting stay in the Teal Lemur web app.

## Connect

- On claude.ai and in Cowork: open the plugin's Teal Lemur entry under Connectors and sign in with your Teal Lemur account.
- In Claude Code: run `/mcp`, choose `teallemur` and sign in with your Teal Lemur account.

The design skill needs no sign-in.

## What it runs, sends and fetches

- **Sends:** the plugin connects to one server, `https://mcp.teallemur.com/mcp`. What your AI receives from it is in "What it sends" above.
- **Runs:** the design skill runs the source-available `teallemur` tool on your computer, `teallemur check`, `teallemur build` and `teallemur look`, in the design repo you work in. `teallemur look` takes pictures of your designs with a browser that is already on your computer. Your design repo pins the tool's version and installs it from npm with its other packages; the plugin installs nothing. This needs an AI tool that can run programs on your computer, such as Claude Code or Cowork.
- **Fetches:** nothing else. The skill has no web addresses in it.

## Help

- Documentation, the agent guide: https://teallemur.com/help/agents.md
- Questions and help: our Discord community, https://discord.gg/YQySmNrT2T
- Security reports: contact@teallemur.com
