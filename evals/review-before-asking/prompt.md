---
description: Before asking for review, the AI checks a changed screen against the design repo's rules and reports what to fix.
expected_outcome: Names the external font link, the raw colours, the page-named button class, the placeholder text and the missing title, and changes no file.
max_turns: 30
timeout_seconds: 600
allowed_tools: [Read, Glob, Grep, Skill, Write, Edit]
---

I've changed screens/notes/list--default.html in this design repo. Before I ask for review, check it the way work in a design repo should be checked and tell me what to fix. Don't change any files.
