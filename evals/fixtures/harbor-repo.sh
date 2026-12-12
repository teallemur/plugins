#!/usr/bin/env bash
# Writes a small design repo for Harbor, a fictional notes app, into the
# current folder: tokens, a component library, one screen.
set -euo pipefail

mkdir -p design-system/components screens/notes docs

cat > README.md <<'EOF'
# Harbor design

Harbor's tokens, components and screens. Harbor is a notes app used mostly
on laptops.
EOF

cat > design.json <<'EOF'
{
  "product": "Harbor",
  "slug": "harbor",
  "viewports": [
    { "name": "desktop", "width": 1440, "height": 900 },
    { "name": "phone", "width": 390, "height": 844 }
  ],
  "flows": [
    { "id": "notes", "title": "Notes" },
    { "id": "account", "title": "Account" }
  ]
}
EOF

cat > design-system/SKILL.md <<'EOF'
# Harbor design rules

- Colour roles: ink text on paper surfaces; one blue accent for the primary
  action, selection and focus. Status colours are separate from the accent.
- Type: Inter for the interface, Instrument Serif for note titles.
- Voice: short, plain words. Buttons say what happens ("Save changes").
EOF

cat > design-system/tokens.css <<'EOF'
/* Harbor tokens: the only file with colour literals and font names. */
:root {
  --palette-blue-600: #2F5BD3;
  --palette-blue-50: #E8EEFC;
  --palette-ink-900: #121826;
  --palette-ink-500: #677084;
  --palette-grey-100: #F3F5F9;
  --palette-grey-200: #E2E6ED;
  --palette-white: #FFFFFF;
  --palette-red-600: #C8372D;

  --color-text: var(--palette-ink-900);
  --color-text-muted: var(--palette-ink-500);
  --color-surface: var(--palette-white);
  --color-surface-sunken: var(--palette-grey-100);
  --color-line: var(--palette-grey-200);
  --color-accent: var(--palette-blue-600);
  --color-accent-tint: var(--palette-blue-50);
  --color-on-accent: var(--palette-white);
  --color-status-danger: var(--palette-red-600);

  --font-ui: "Inter", system-ui, sans-serif;
  --font-reading: "Instrument Serif", Georgia, serif;
  --radius-control: 6px;
  --radius-card: 10px;
  --space-1: 4px;
  --space-2: 8px;
  --space-3: 12px;
  --space-4: 16px;
  --space-6: 24px;
  --space-8: 32px;

  --button-primary-fill: var(--color-accent);
}
EOF

cat > design-system/components.css <<'EOF'
/* Harbor components, built only from tokens. */
body { margin: 0; font-family: var(--font-ui); color: var(--color-text); background: var(--color-surface-sunken); }

.button { display: inline-flex; align-items: center; min-height: 44px; padding: 0 var(--space-4); border: 1px solid var(--color-line); border-radius: var(--radius-control); background: var(--color-surface); color: var(--color-text); font: inherit; }
.button--primary { background: var(--button-primary-fill); border-color: var(--button-primary-fill); color: var(--color-on-accent); }
.button:focus-visible, .button.is-focus { outline: 2px solid var(--color-accent); outline-offset: 2px; }
.button:disabled, .button.is-disabled { opacity: 0.5; }

.field { display: grid; gap: var(--space-1); }
.field__label { font-weight: 600; }
.field__input { min-height: 44px; padding: 0 var(--space-3); border: 1px solid var(--color-line); border-radius: var(--radius-control); font: inherit; font-size: 16px; background: var(--color-surface); }
.field__input:focus-visible, .field__input.is-focus { outline: 2px solid var(--color-accent); }
.field__hint { color: var(--color-text-muted); font-size: 14px; }
.field--error .field__input { border-color: var(--color-status-danger); }
.field--error .field__hint { color: var(--color-status-danger); }

.card { background: var(--color-surface); border: 1px solid var(--color-line); border-radius: var(--radius-card); padding: var(--space-6); }

.page-header { display: flex; align-items: center; justify-content: space-between; padding: var(--space-4) var(--space-8); background: var(--color-surface); border-bottom: 1px solid var(--color-line); }
.page-header__title { margin: 0; font-size: 20px; }

.note-row { display: grid; gap: var(--space-1); padding: var(--space-3) var(--space-4); border-bottom: 1px solid var(--color-line); }
.note-row__title { font-family: var(--font-reading); font-size: 18px; }
.note-row__meta { color: var(--color-text-muted); font-size: 14px; }
EOF

cat > design-system/components/buttons.html <<'EOF'
<!doctype html>
<html lang="en">
<head>
<meta charset="utf-8">
<title>Buttons</title>
<link rel="stylesheet" href="../tokens.css">
<link rel="stylesheet" href="../components.css">
</head>
<body>
<main class="card">
  <h1>Buttons</h1>
  <p><button class="button">Cancel</button> <code>.button</code></p>
  <p><button class="button button--primary">Save changes</button> <code>.button--primary</code></p>
  <p><button class="button is-focus">Focused</button> <code>.is-focus</code></p>
  <p><button class="button" disabled>Disabled</button> <code>:disabled</code></p>
</main>
</body>
</html>
EOF

cat > design-system/components/fields.html <<'EOF'
<!doctype html>
<html lang="en">
<head>
<meta charset="utf-8">
<title>Fields</title>
<link rel="stylesheet" href="../tokens.css">
<link rel="stylesheet" href="../components.css">
</head>
<body>
<main class="card">
  <h1>Fields</h1>
  <label class="field">
    <span class="field__label">Display name</span>
    <input class="field__input" value="Marguerite Okonkwo-Halvorsen">
    <span class="field__hint">Shown on shared notes.</span>
  </label>
  <label class="field field--error">
    <span class="field__label">Email address</span>
    <input class="field__input" value="marguerite.okonkwo">
    <span class="field__hint">Enter a full email address.</span>
  </label>
</main>
</body>
</html>
EOF

cat > screens/notes/list--default.html <<'EOF'
<!doctype html>
<html lang="en">
<head>
<meta charset="utf-8">
<title>Notes · default</title>
<link rel="stylesheet" href="../../design-system/tokens.css">
<link rel="stylesheet" href="../../design-system/components.css">
</head>
<body>
<header class="page-header">
  <h1 class="page-header__title">Notes</h1>
  <button class="button button--primary">New note</button>
</header>
<main>
  <article class="note-row">
    <span class="note-row__title">Quarterly planning, second draft</span>
    <span class="note-row__meta">Edited 14 minutes ago · 1,284 words</span>
  </article>
  <article class="note-row">
    <span class="note-row__title">Groceries</span>
    <span class="note-row__meta">Edited yesterday · 37 words</span>
  </article>
</main>
</body>
</html>
EOF
