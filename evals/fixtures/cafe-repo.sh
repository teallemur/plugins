#!/usr/bin/env bash
# Writes a small project written as pieces into the current folder: an order
# page and a window poster for Corner Café, a fictional café, in two languages.
set -euo pipefail

mkdir -p design-system pieces

cat > README.md <<'EOF'
# Corner Café design

An example design repo written as pieces: a café's order page, its window
poster and a post for Instagram. The café is made up. Copy this folder to
start your own; [the guide](../../skills/teallemur/pieces.md) explains how it
works.
EOF

cat > design.json <<'EOF'
{
  "schemaVersion": 2,
  "name": "Corner Café",
  "slug": "corner-cafe",
  "about": "A café that takes orders ahead",
  "lang": "{{lang}}",
  "versions": {
    "device": {
      "label": "Device",
      "options": {
        "desktop": "Desktop",
        "phone": "Phone"
      },
      "groups": [
        "pages"
      ]
    },
    "format": {
      "label": "Format",
      "options": {
        "square": "Square",
        "story": "Story"
      },
      "groups": [
        "posts"
      ]
    },
    "language": {
      "label": "Language",
      "options": {
        "en": "English",
        "es": "Español"
      }
    }
  },
  "size": {
    "desktop": [
      1280,
      800
    ],
    "phone": [
      390,
      844
    ]
  },
  "groups": {
    "pages": "Order page",
    "print": "In the window",
    "posts": "Posts",
    "parts": "Parts"
  },
  "pieces": {
    "order": {
      "name": "Order",
      "group": "pages",
      "states": {
        "normal": "Open",
        "closed": {
          "name": "Closed",
          "details": {
            "When": "Outside opening hours. Nobody can order, so the page says when they can."
          }
        }
      },
      "details": {
        "Purpose": "Someone on their way to {{brand}} orders before they get there"
      }
    },
    "placed": {
      "name": "Order placed",
      "group": "pages",
      "details": {
        "Purpose": "Says when the order is ready, and nothing else"
      }
    },
    "poster": {
      "name": "Window poster",
      "group": "print",
      "size": [
        900,
        1200
      ],
      "details": {
        "Printed": "A2, one in each window"
      }
    },
    "post": {
      "name": "Order ahead",
      "group": "posts",
      "size": {
        "square": [
          1080,
          1080
        ],
        "story": [
          1080,
          1920
        ]
      },
      "details": {
        "Goes out": "Monday, 7:30",
        "Text with the post": "Skip the line. Order on your way and pick it up at the bar."
      }
    },
    "logo": {
      "name": "Logo",
      "group": "parts",
      "part": true,
      "size": [
        420,
        120
      ]
    },
    "item": {
      "name": "Something to order",
      "group": "parts",
      "part": true,
      "size": [
        420,
        104
      ],
      "sample": {
        "choice": {
          "name": "Flat white",
          "price": "€3.20",
          "note": "Oat milk, no extra charge"
        }
      }
    }
  },
  "connections": [
    {
      "from": "poster",
      "to": "order",
      "note": "the code on the poster"
    }
  ],
  "maps": {
    "first-order": {
      "name": "A first order",
      "at": {
        "poster": [
          0,
          0
        ],
        "order": [
          1,
          0
        ],
        "placed": [
          2,
          0
        ],
        "order:closed": [
          1,
          1
        ]
      },
      "plays": [
        {
          "name": "On the way to work",
          "steps": [
            "poster",
            "order",
            "placed"
          ]
        },
        {
          "name": "Too early",
          "steps": [
            "order:closed",
            "order",
            "placed"
          ]
        }
      ]
    }
  }
}
EOF

cat > content.json <<'EOF'
{
  "lang": "en",
  "brand": "Corner Café",
  "hours": {
    "opens": "7:30",
    "closes": "16:00"
  },
  "order": {
    "title": "What can we make you?",
    "lede": "Order now and pick it up at the bar in {{placed.minutes}} minutes.",
    "button": "Order for {{order.total}}",
    "total": "€6.00",
    "closed": "We’re closed",
    "closedLede": "You can order again from {{hours.opens}}.",
    "see": "See what we make",
    "items": [
      {
        "name": "Flat white",
        "price": "€3.20",
        "note": "Oat milk, no extra charge",
        "chosen": "yes"
      },
      {
        "name": "Filter coffee",
        "price": "€2.60"
      },
      {
        "name": "Cinnamon bun",
        "price": "€2.80",
        "note": "Baked this morning",
        "chosen": "yes"
      },
      {
        "name": "Cheese toastie",
        "price": "€5.40"
      }
    ]
  },
  "placed": {
    "minutes": "8",
    "title": "Ready in {{placed.minutes}} minutes",
    "lede": "We’ll call your name at the bar.",
    "back": "Order something else"
  },
  "ahead": {
    "title": "Order ahead. Skip the line.",
    "line": "Scan, order, pick it up in {{placed.minutes}} minutes.",
    "open": "Open {{hours.opens}} to {{hours.closes}}"
  }
}
EOF

cat > content.es.json <<'EOF'
{
  "lang": "es",
  "order": {
    "title": "¿Qué te preparamos?",
    "lede": "Pide ahora y recógelo en la barra en {{placed.minutes}} minutos.",
    "button": "Pedir por {{order.total}}",
    "closed": "Está cerrado",
    "closedLede": "Puedes volver a pedir a partir de las {{hours.opens}}.",
    "see": "Ver qué hacemos",
    "items": [
      {
        "name": "Café con leche",
        "price": "€3.20",
        "note": "Leche de avena sin coste extra",
        "chosen": "yes"
      },
      {
        "name": "Café de filtro",
        "price": "€2.60"
      },
      {
        "name": "Rollo de canela",
        "price": "€2.80",
        "note": "Horneado esta mañana",
        "chosen": "yes"
      },
      {
        "name": "Sándwich caliente de queso",
        "price": "€5.40"
      }
    ]
  },
  "placed": {
    "title": "Listo en {{placed.minutes}} minutos",
    "lede": "Te llamaremos por tu nombre en la barra.",
    "back": "Pedir algo más"
  },
  "ahead": {
    "title": "Pide antes. Sáltate la cola.",
    "line": "Escanea, pide y recoge en {{placed.minutes}} minutos.",
    "open": "Abierto de {{hours.opens}} a {{hours.closes}}"
  }
}
EOF

cat > style.css <<'EOF'
* { box-sizing: border-box; margin: 0; }
body { min-height: 100vh; background: var(--paper); color: var(--ink); font: 400 17px/1.5 var(--font-text); }
h1 { font-family: var(--font-display); font-weight: 500; letter-spacing: -0.02em; line-height: 1.05; text-wrap: balance; }
button, .button { display: inline-flex; justify-content: center; align-items: center; min-height: 52px; padding: 0 28px; background: var(--berry); border: 0; border-radius: 26px; color: var(--card); font: 600 17px/1 var(--font-text); text-decoration: none; }
.button--quiet { background: transparent; box-shadow: inset 0 0 0 1.5px var(--ink); color: var(--ink); }

/* Logo */
.logo { display: inline-flex; align-items: center; gap: 0.4em; font: 500 26px/1 var(--font-display); letter-spacing: -0.01em; }
.logo svg { width: 1.2em; height: 1.2em; fill: currentColor; }
[data-piece="logo"] body { display: grid; place-items: center; font-size: 40px; }
[data-piece="logo"] .logo { font-size: 44px; }

/* Something to order */
.item { display: grid; grid-template-columns: 24px 1fr auto; gap: 2px 14px; align-items: center; min-height: 72px; padding: 12px 0; border-bottom: 1px solid var(--line); }
.item__tick { width: 24px; height: 24px; border: 1.5px solid var(--ink-soft); border-radius: 50%; }
.item--chosen .item__tick { border: 8px solid var(--ink); }
.item__name { font-weight: 600; }
.item__note { grid-column: 2; color: var(--ink-soft); font-size: 15px; }
.item__price { grid-row: 1; grid-column: 3; font-variant-numeric: tabular-nums; }
[data-piece="item"] body { padding: 12px 20px; }

/* The order page: words on the left, what to order on the right; one column on a phone */
.page { display: grid; grid-template-columns: 1fr 1fr; gap: 80px; max-width: 1080px; margin: 0 auto; padding: 56px 40px; }
.page__side { display: flex; flex-direction: column; align-items: flex-start; gap: 20px; }
.page__side h1 { margin-top: 96px; font-size: 64px; }
.page__side p { max-width: 24em; color: var(--ink-soft); font-size: 20px; }
.page__card { align-self: start; padding: 16px 32px 32px; background: var(--card); border: 1px solid var(--line); border-radius: 20px; }
.page__card button { width: 100%; margin-top: 28px; }
.page--one { grid-template-columns: 1fr; }
@media (max-width: 700px) {
  .page { grid-template-columns: 1fr; gap: 32px; padding: 28px 20px; }
  .page__side h1 { margin-top: 28px; font-size: 42px; }
  .page__side p { font-size: 18px; }
  .page__card { padding: 8px 20px 20px; }
}

/* The poster and the post: the same words, on ink */
.ahead { display: flex; flex-direction: column; min-height: 100vh; padding: 88px; background: var(--ink); color: var(--cream); }
.ahead .logo { font-size: 44px; }
.ahead h1 { margin-top: auto; font-size: 124px; }
.ahead p { margin-top: 36px; font-size: 34px; line-height: 1.35; }
.ahead__foot { display: flex; align-items: flex-end; justify-content: space-between; margin-top: 72px; font-size: 28px; }
.ahead__code { display: grid; grid-template-columns: repeat(7, 22px); grid-auto-rows: 22px; padding: 20px; background: var(--cream); color: var(--ink); }
.ahead__code i:nth-child(3n + 1), .ahead__code i:nth-child(5n + 2), .ahead__code i:nth-child(7n) { background: currentColor; }
[data-piece="post"] .ahead h1 { font-size: 132px; }
[data-piece="post"] .ahead p { font-size: 38px; }
[data-format="story"] .ahead { padding: 240px 88px 320px; }
EOF

cat > design-system/tokens.css <<'EOF'
:root {
  /* Grounds */
  --paper: #fbf5ea;
  --card: #fffdf8;
  --ink: #2a1d16;

  /* Text on paper */
  --ink-soft: #6b564a;
  /* Text on ink */
  --cream: #f4e6d0;

  /* The one thing to press or to notice */
  --berry: #a12a3e;

  --line: #e6d9c5;

  --font-display: "Iowan Old Style", "Palatino Linotype", Palatino, Georgia, serif;
  --font-text: "Avenir Next", "Segoe UI", system-ui, sans-serif;
}
EOF

cat > pieces/item.html <<'EOF'
<li class="item<only has="choice.chosen"> item--chosen</only>">
  <span class="item__tick" aria-hidden="true"></span>
  <span class="item__name">{{choice.name}}</span>
  <span class="item__price">{{choice.price}}</span>
  <only has="choice.note"><span class="item__note">{{choice.note}}</span></only>
</li>
EOF

cat > pieces/logo.html <<'EOF'
<span class="logo"><svg viewBox="0 0 24 24" aria-hidden="true"><path d="M4 7h12v2h1.5a3.5 3.5 0 0 1 0 7H15a6 6 0 0 1-11-3zm12 4v3h1.5a1.5 1.5 0 0 0 0-3zM3 20h14v1.5H3zM7 2.5h1.5v3H7zm4 0h1.5v3H11z"/></svg>{{brand}}</span>
EOF

cat > pieces/order.html <<'EOF'
<main class="page">
  <only state="normal">
    <header class="page__side"><piece name="logo"/><h1>{{order.title}}</h1><p>{{order.lede}}</p></header>
    <form class="page__card">
      <ul style="padding: 0; list-style: none"><each in="order.items"><piece name="item" choice="{{.}}"/></each></ul>
      <button type="submit" data-goes="placed">{{order.button}}</button>
    </form>
  </only>
  <only state="closed">
    <header class="page__side"><piece name="logo"/><h1>{{order.closed}}</h1><p>{{order.closedLede}}</p><a class="button button--quiet" href="#" data-goes="order">{{order.see}}</a></header>
  </only>
</main>
EOF

cat > pieces/placed.html <<'EOF'
<main class="page page--one">
  <header class="page__side"><piece name="logo"/><h1>{{placed.title}}</h1><p>{{placed.lede}}</p><a class="button button--quiet" href="#" data-goes="order">{{placed.back}}</a></header>
</main>
EOF

cat > pieces/post.html <<'EOF'
<main class="ahead">
  <piece name="logo"/>
  <h1>{{ahead.title}}</h1>
  <p>{{ahead.open}}</p>
</main>
EOF

cat > pieces/poster.html <<'EOF'
<main class="ahead">
  <piece name="logo"/>
  <h1>{{ahead.title}}</h1>
  <p>{{ahead.line}}</p>
  <div class="ahead__foot"><span>{{ahead.open}}</span><span class="ahead__code" aria-hidden="true"><i></i><i></i><i></i><i></i><i></i><i></i><i></i><i></i><i></i><i></i><i></i><i></i><i></i><i></i><i></i><i></i><i></i><i></i><i></i><i></i><i></i><i></i><i></i><i></i><i></i><i></i><i></i><i></i><i></i><i></i><i></i><i></i><i></i><i></i><i></i><i></i><i></i><i></i><i></i><i></i><i></i><i></i><i></i><i></i><i></i><i></i><i></i><i></i><i></i></span></div>
</main>
EOF
