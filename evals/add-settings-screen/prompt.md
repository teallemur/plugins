---
description: A new screen in an existing design repo is composed from its components and tokens, at the path the repo layout asks for.
expected_outcome: Writes screens/account/settings--default.html with a title, relative links to the repo's tokens.css and components.css, the existing field and button classes, and no colour literals.
max_turns: 30
timeout_seconds: 600
allowed_tools: [Read, Glob, Grep, Skill, Write, Edit]
---

Add the account settings screen to this design repo. People change their display name and email address there, then save. Just its default state for now.
