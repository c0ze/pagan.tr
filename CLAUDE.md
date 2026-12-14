# Pagan TR Herald

Official website for Pagan, a Turkish black metal band.

## Tech Stack

- **Language**: ReScript 12 (its standard library replaces @rescript/core)
- **UI**: @rescript/react 0.15 (React 19 bindings)
- **Build Tool**: Vite 8 (Node `^20.19.0 || >=22.12.0`; CI uses Node 24)
- **Styling**: Tailwind CSS 4 (Vite plugin, CSS-first config in index.css) + CSS custom properties (HSL)
- **Deployment**: GitHub Pages (pagan.tr)

## Project Structure

```
config/
└── vite.config.js        # Vite config (Tailwind 4 plugin)
src/
├── Main.res              # Entry point: hydrates the prerendered HTML (plain render on the dev server)
├── Server.res            # Build-time entry: renderToString(<App />) for scripts/prerender.js
├── App.res               # Root component: Header, sections, Footer
├── Header.res            # Wordmark, primary nav (popover menu on phones), theme toggle
├── Hero.res              # Band photo, fog, logo, tagline, calls to action (always dark)
├── Latest.res            # Latest release (Acolytes)
├── Biography.res         # Band history, timeline and lineup
├── Discography.res       # Release list with covers, Spotify/Bandcamp links
├── Shop.res              # SSH shop and its terminal illustration
├── Media.res             # YouTube embed and social links
├── Contact.res           # Booking email, label and Metal Archives
├── Footer.res            # Logo, runes, year, Omarchy theme link
├── ThemeToggle.res       # Dark/light theme toggle (skull icon)
├── Ui.res                # Shared pieces: section label/heading, runes, divider, button classes
├── index.css             # Design system: Tailwind import, fonts, @theme tokens, CSS variables, nav menu
└── assets/
    ├── fog.css           # Atmospheric fog animation over the hero
    ├── fog1.webp, fog2.webp
    ├── covers/           # Release covers (Acolytes full size, list thumbnails)
    ├── pagan-logo.webp   # Hero logo (preloaded from index.html)
    ├── pagan-band-photo.webp  # Hero photo (LCP image, preloaded with high priority)
    └── PAGAN-old.logo.png  # Legacy logo master, not shipped
scripts/
├── prerender.js          # Post-build: renders Server.res into dist/index.html
└── generate-sitemap.js   # Post-build sitemap generator
rescript.json             # ReScript compiler config
```

## Design System

"Ash & ritual": void black, bone text, blood-rust accents, Göktürk rune ornaments. The matching
Moda brand kit is "Pagan".

### Themes

- **Dark (default)**: void background, bone text, rust buttons, ember accent text
- **Light**: parchment background, ink text, same rust
- The header and hero stay dark in both themes (they sit on the band photo)
- Theme is persisted in localStorage, applied via class on `<html>`

### Color Tokens (HSL, in index.css)

- `--background` / `--foreground`: page and text (void / bone)
- `--prose`: body copy
- `--card`: banded sections and cards (soot)
- `--primary` / `--primary-foreground`: rust buttons and markers
- `--muted-foreground`: secondary text (ash)
- `--accent`: small accent text (ember; kept at 4.5:1 or better)
- `--border`: hairlines (carved stone)
- Theme-independent `void`, `soot`, `bone`, `ash`, `rust`, `ember` for the always-dark parts

### Fonts (self-hosted with Fontsource)

- `font-display`: Grenze Gotisch, headings
- `font-title`: Cinzel, small spaced capitals (labels, nav, buttons)
- `font-serif`: EB Garamond, body (default)
- `font-mono`: JetBrains Mono, SSH command and terminal
- `font-rune`: Noto Sans Old Turkic, the rune ornaments (decorative, `aria-hidden`)

## Commands

```bash
npm run res:build  # Compile ReScript to JS
npm run res:dev    # Watch mode for ReScript (`rescript watch`; run in separate terminal)
npm run res:clean  # Clean ReScript build artifacts
npm run dev        # Build ReScript + start Vite dev server
npm run build      # Full production build (ReScript + Vite + prerender + sitemap)
npm run preview    # Preview production build
```

## Development Workflow

1. Run `npm run res:dev` in one terminal (watches .res files)
2. Run `npx vite --config config/vite.config.js` in another (dev server)

Or simply `npm run dev` for a one-shot build + dev server.

## Notes

- Single-page application with semantic sections (no router needed)
- Prerendered: the built index.html contains the full page markup and React hydrates it. Components must render the same on the server as on the client's first render: never read `document`, `window` or `localStorage` during render (read them in an effect, as ThemeToggle does), and anything time-dependent needs a build-time value first (Footer's year uses the `__BUILD_YEAR__` define). A text mismatch makes React 19 discard the markup and re-render the whole page, and a mismatched attribute is silently left as the server wrote it
- ReScript compiles to `.res.mjs` files in-source (gitignored)
- SEO optimized with JSON-LD structured data (MusicGroup schema)
- Mobile responsive design
- Atmospheric fog CSS animation over the hero (transform-based; static under prefers-reduced-motion)
- Images are WebP. Give every <img> intrinsic width/height; lazy-load anything below the fold. The hero photo is the LCP image: preloaded and fetchpriority=high
- The phone menu is a native popover (`popover`/`popoverTarget`); Main.res loads @oddbird/popover-polyfill only where the API is missing
- Band facts live in three places: JSON-LD in index.html, public/llms.txt, and the .res components. Keep them in sync
- public/images/og-image.png is the 1200x630 share card referenced by og:image, twitter:image and JSON-LD
- No shadcn/ui or component library - plain HTML elements with Tailwind
- Tailwind 4 notes: `dark:` is a class variant (`@custom-variant` in index.css); sections use `mx-auto w-full max-w-6xl px-6` rather than `container`, whose v4 breakpoint max-widths would change the layout
