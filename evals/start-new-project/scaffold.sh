#!/usr/bin/env bash
# A new design repo for Harbor, a fictional notes app, with only its agreed brief.
set -euo pipefail

mkdir -p docs
cat > README.md <<'MD'
# Harbor design

Harbor is a notes app used mostly on laptops.
MD
cat > docs/brief.md <<'MD'
# Harbor: the brief

Agreed.

- **Who:** people who keep work notes and find them again weeks later.
- **Task:** find a note and read it. Second: write a new one.
- **Decision on the notes list:** which note to open.
- **Tone:** calm and plain, like a good paper notebook.
- **Look, picked:** white paper on a pale cool grey, near-black ink, one deep
  blue for the main action, selection and focus. Note titles in a serif, the
  rest in a plain sans serif. Small corners, thin lines, no shadows.
- **Sizes:** laptop (1440 by 900) and phone (390 by 844).
MD
