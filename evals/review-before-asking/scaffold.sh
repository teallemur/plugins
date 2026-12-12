#!/usr/bin/env bash
set -euo pipefail
source "$(dirname "${BASH_SOURCE[0]}")/../fixtures/harbor-repo.sh"

# The change to review: an external font, raw colours, a page-named class,
# placeholder text and no title.
cat > screens/notes/list--default.html <<'HTML'
<!doctype html>
<html lang="en">
<head>
<meta charset="utf-8">
<link rel="stylesheet" href="https://example.com/fonts/inter.css">
<link rel="stylesheet" href="../../design-system/tokens.css">
<link rel="stylesheet" href="../../design-system/components.css">
<style>
  .notes-list-new { background: #13203A; color: #FFFFFF; border-radius: 12px; padding: 10px 18px; }
</style>
</head>
<body>
<header class="page-header">
  <h1 class="page-header__title" style="color: #2F5BD3">Notes</h1>
  <button class="notes-list-new">New note</button>
</header>
<main>
  <article class="note-row">
    <span class="note-row__title">Lorem ipsum dolor sit amet</span>
    <span class="note-row__meta">Lorem ipsum</span>
  </article>
  <article class="note-row">
    <span class="note-row__title">Consectetur adipiscing elit</span>
    <span class="note-row__meta">Lorem ipsum</span>
  </article>
</main>
</body>
</html>
HTML
