# Changelog

## 1.1.0

- The design skill teaches your AI to write a design repo **as pieces**: words,
  colours and shared parts are each written once. You click through the result
  and see each update as a short list of changes. New design repos start this
  way. Design repos you already have stay as they are.
- A new design repo stops at the brief until you agree it.
- For a repo written as pieces, your AI can also run `teallemur look`. It takes
  pictures of your designs with a browser that is already on your computer.
- In a repo written as pieces, `designSystem` in `design.json` names the groups
  that hold the design system, such as component sheets and the brand.
- It is the skill from the tool's `v0.19.0` release. A repo written as pieces
  needs version 0.18 or later of the tool, and `designSystem` needs 0.19 or
  later.
- The listing and the README describe what Teal Lemur's server can now do: your
  AI can invite someone to a workspace by email, and list, accept, decline,
  stop, cancel and resend gifts of a Teal Lemur plan. Accepting a gift charges
  the giver's saved card. In ChatGPT, you accept a gift in the Teal Lemur app.
- The ChatGPT package names the access it asks for and how it signs in, which
  OpenAI needs to read the server's tools.
- For how long your AI's access lasts, the listing and the README point to the
  [privacy policy](https://teallemur.com/privacy/).

## 1.0.1

- The Claude plugin no longer carries an icon file. The directory shows Teal
  Lemur's icon on its listing.
- The ChatGPT package links a video of the plugin at work in Codex, for app
  review.

## 1.0.0

- The Teal Lemur plugin for Claude, Claude Code, ChatGPT and Codex. It
  connects your AI to your hosted Teal Lemur workspaces at
  `https://mcp.teallemur.com/mcp`, and you sign in with your Teal Lemur
  account.
- Ask your AI how your boards and previews are building and who is in your
  workspace, and have it manage your workspace's members.
- The design skill teaches your AI to design in a Teal Lemur design repo, and
  to check and build it with the source-available `teallemur` tool on your
  computer. It is the skill from the tool's `v0.16.0` release.
