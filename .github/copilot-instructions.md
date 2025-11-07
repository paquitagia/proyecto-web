## Purpose

This project is a small static website for "Pizzería D’ Milan" (HTML + CSS + images). The goal of these instructions is to help an AI coding agent be immediately productive by pointing out the project's structure, patterns, common fixes, and how to run/preview locally.

## Big picture

- Type: Static multi-page site (no build tooling, no JS framework). Source files live at the repo root.
- Key files/directories: `index.html`, `css/estilos.css`, `img/`, `pages/` (contains `menu.html`, `carrito.html`, `promociones.html`).
- The design uses a shared CSS file (`estilos.css`) and repeated header/footer markup across pages.

## What to know about structure & conventions

- Header: `header#Header` + `.menu` are used consistently. When editing navigation, update all pages in `pages/` and `index.html`.
- Cards: `.card` and `.grid-menu` are the primary content containers for menu/promotions.
- Images: kept in `img/` and referenced via relative paths; currency and copy are in Spanish (e.g. `S/ 32.00`).

## Known patterns & gotchas (be specific)

- Relative path inconsistencies: some pages use `../css/estilos.css`, others use `/css/estilos.css`. When changing links, prefer consistent patterns. Two safe options:
  - Use site-root relative paths (`/css/estilos.css`) and serve from an HTTP server (recommended for local preview), or
  - Keep directory-relative links but update all pages together (e.g. `../css/estilos.css` when file is in `pages/`).
- Navigation links inside `pages/*.html` sometimes point to `pages/menu.html` (which is incorrect from within `pages/`). Prefer `./menu.html` for same-folder links or `../index.html` for root.
- No JavaScript currently; adding interactive behavior should include a single `js/` folder and be referenced consistently from each page.

## How to preview locally (developer workflow)

- No build step. To preview, serve the folder over HTTP to avoid problems with root-relative paths and CORS for assets. Example quick methods:
  - VS Code Live Server extension (recommended for rapid edits).
  - Python: `python -m http.server 5500` run in the project root and open `http://localhost:5500`.

## Integration points

- External links: WhatsApp (`https://wa.me/51923715669`) and Facebook appear in footers. Leave these unchanged unless asked.
- Image sources: some image tags reference external URLs — prefer local copies in `img/` when preparing an offline preview or final packaging.

## Editing guidance for AI agents

- Make only atomic, small edits (one logical change per PR). When fixing paths or header/menu structure, update all pages in `index.html` and `pages/*.html`.
- When adding new styles, prefer appending to `css/estilos.css` and keep selectors specific (the project uses simple class names like `.card`, `.menu`, `.logo`).
- Preserve Spanish copy by default. If text needs translation, flag it as a separate PR.

## Examples (copy/paste snippets to follow patterns)

- Correct header link to stylesheet from `pages/` files:

  `<link rel="stylesheet" href="../css/estilos.css">`

- Correct header link from site root (`index.html`):

  `<link rel="stylesheet" href="/css/estilos.css">`

- Typical card markup (used across menu and promos):

  `<div class="card">
     <img src="../img/menu1.jpg" alt="...">
     <h2>Pizza</h2>
     <p>Descripción</p>
     <span>S/ 32.00</span>
   </div>`

## PR checklist for agents

- Run a local preview and verify navigation and CSS load correctly for `index.html` and each page in `pages/`.
- Fix any broken relative links by updating all affected files.
- If you add assets, copy them into `img/` and update references.

---

If anything above is unclear or you'd like me to include extra instructions (linting, automated previews, or a tiny README with local-serve commands), tell me which area to expand and I'll iterate.
