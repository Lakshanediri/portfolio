# Lakshan Edirisinghe — Portfolio

Personal portfolio for a software engineering undergraduate, positioned for
software engineering internships and junior full-stack roles. The site leads with
full-stack (MERN) engineering and keeps mobile development as a bonus strength.

Built with [Jaspr](https://jaspr.site) and Dart. Rendering is fully static
(server-side pre-rendered) — the layout, theme switch, matrix rain and most
animations need no client-side JavaScript. The phone in the hero is a small
interactive app, progressively enhanced by `web/js/phone-app.js` (without it the
feed still scrolls and the page reads fine).

**Live:** <https://lakshanediri.github.io/portfolio/>

## What the site presents

- **Positioning** — hero headline `Full-Stack / Software / Engineer.`, the
  tagline `Full-Stack · Mobile · Backend`, and an "Open to SE roles &
  internships" badge.
- **Stacks** — four groups in `stacks_section.dart`:
  01 Frontend & Web, 02 Backend/APIs & Databases, 03 Mobile Development,
  04 Systems/DevOps & CS. MERN is the core, supported by TypeScript,
  Python/FastAPI, PostgreSQL/MySQL, Supabase, Flutter/Dart and Android
  Java/Kotlin.
- **Featured projects** — CampusMatrix 2.0 as the spotlight card (MERN, 12+
  REST endpoints, JWT role-based auth) with a live screenshot preview;
  Pitch Finder (Supabase Postgres, H3 geospatial index, offline caching);
  ProCutNation (hardware sensors, background services, Google Maps); plus
  compact cards for Chess Night, this portfolio, Linux/Bash automation and DSA
  practice.
- **Experience** — a full-stack & mobile developer timeline, BSc Software
  Engineering at OUSL, and a KPI strip (04 projects, 100+ DSA problems, 12+
  REST endpoints, 2028 graduation).
- **CV** — a one-page SE/full-stack PDF at `web/cv.pdf`, linked from the hero
  and the footer.

## CampusMatrix 2.0

The spotlight project links to its deployed build:
<https://campus-matrix-project-2-0-kjm2.vercel.app> (also linked from the card,
the browser-frame preview and the phone mockup detail screen).

![CampusMatrix landing page](web/images/projects/campusmatrix-hero.webp)

![CampusMatrix features](web/images/projects/campusmatrix-features.webp)

The screenshots live in `web/images/projects/` and are captured from the live
site in its dark theme, so the card stays consistent with the rest of the
portfolio. To refresh them, replace the two `.webp` files (keep the names) and
rebuild.

## Tech stack (this site)

| Layer | Choice |
| --- | --- |
| Rendering | Jaspr static mode, pre-rendered to HTML |
| Language | Dart 3.10+ |
| Styling | Hand-written CSS in `web/styles/` |
| Client JS (optional) | `phone-app.js`, `contact-form.js` — progressive enhancement |
| Deploy | GitHub Actions → GitHub Pages |

## Running

Requires the Dart SDK 3.10+ (or the Flutter SDK, which bundles it) and the
Jaspr CLI:

```bash
dart pub global activate jaspr_cli
dart pub get
jaspr serve
```

The dev server runs on `http://localhost:8080`.

> `jaspr serve` also runs `build_runner`, which regenerates
> `lib/main.*.options.dart` whenever you add a component annotated with
> `@client` or `@css`.

## Building

```bash
jaspr build
```

The static site is written to `build/jaspr/`. Deploy that folder to any static
host (Netlify, Vercel, GitHub Pages, Cloudflare Pages, …). Stop any server that
is serving `build/jaspr/` before rebuilding — on Windows a locked output folder
makes the build fail while it tries to delete it.

### GitHub Pages

The site is published to a project page, so the build must know its path:

```bash
jaspr build --dart-define=SITE_BASE=/portfolio/
```

`.github/workflows/deploy.yml` does exactly that on every push to `main` and
deploys `build/jaspr/` with `actions/deploy-pages`. The workflow pins the Dart
SDK to 3.13.7 on purpose: `jaspr_builder` 0.23 resolves analyzer 12, and
`build_web_compilers` needs analyzer 13 on Dart 3.14, so the two cannot be
solved together there. Move the pin once Jaspr ships a 3.14-compatible release. `SITE_BASE` only changes the
`<base href>` in the pre-rendered HTML (it defaults to `/` for local builds and
root-domain hosts); every asset is referenced relatively, so no other path
needs rewriting.

## Project structure

```
lib/
  app.dart                      # header + page shell
  main.server.dart              # <head> (fonts, stylesheet, meta) + pre-render
  pages/home.dart               # section order of the landing page
  components/
    header.dart                 # sticky nav, anchor links, theme switch
    hero_section.dart           # headline, stats, interactive phone mockup
    matrix_rain.dart            # generated code-rain columns
    stacks_section.dart         # "Architecture & capabilities" — the 4 stacks
    projects_section.dart       # "Selected work" — spotlight, feature, compact cards
    experience_section.dart     # "Education & hands-on work" — timeline + KPIs
    contact_section.dart        # "Get in touch" — contact panel + project brief
    site_footer.dart

web/
  styles/                       # the whole design system, plain CSS
    base.css  header.css  hero.css  phone-app.css  matrix.css
    stacks.css  projects.css  experience.css  contact.css  footer.css
    theme.css  responsive.css
    main.css                    # @import entry point
  js/phone-app.js               # phone mockup: tilt, hero transition, back
  js/contact-form.js            # mailto hand-off for the contact form
  images/                       # profile photo + favicon
  images/projects/              # CampusMatrix screenshots (webp)
  cv.pdf                        # one-page CV, linked from hero + footer

assets/
  profile_original.jpeg         # original full-resolution photo (not served)
```

## Editing content

All copy lives in the Dart components in `lib/components/`, so there is no CMS
or JSON layer to keep in sync. Typical edits:

| What | Where |
| --- | --- |
| Name, brand, email | `header.dart`, `hero_section.dart`, `contact_section.dart`, `site_footer.dart` |
| GitHub / LinkedIn URLs | `projects_section.dart`, `contact_section.dart`, `site_footer.dart` |
| Hero headline, chips, stats | `hero_section.dart` (`build`, `_stat`) |
| Phone mockup feed | `hero_section.dart` (`_buildHome`) |
| Phone project screens | `hero_section.dart` (`_buildDetail` calls) |
| Skill columns | `stacks_section.dart` (`_stacks`) |
| Featured cards + dashboard preview | `projects_section.dart` (`_campusMatrixCard`, `_pitchFinderCard`, `_procutCard`) |
| Compact project cards | `projects_section.dart` (`_compactProjects`) |
| Timeline entries and KPI strip | `experience_section.dart` (`_entry`, `_kpi`) |
| CampusMatrix screenshots | replace `web/images/projects/campusmatrix-hero.webp` (keep the name) |
| CV download | replace `web/cv.pdf` (keep it one page) |

The contact form is intentionally front-end only: "Send message" opens the
visitor's mail client via a `mailto:` link. Point it at a form service (Formspree,
Netlify Forms, …) if you need submissions without email.

## Checks

```bash
dart format lib
dart analyze lib
jaspr build
```

`dart analyze lib` should report no issues before committing. Run `jaspr build`
and load `build/jaspr/index.html` through a local server for a final visual pass
at desktop width and a narrow (≈500 px) viewport.

## Design notes

- **Typography** — Sora for display, JetBrains Mono for the technical labels.
- **Palette** — deep navy (`#061320`), mint/teal accents (`#0fb9a0`, `#35e6c4`)
  and a cool paper background (`#eef1f7`).
- **Theme switch** — implemented in pure CSS with a hidden checkbox and
  `body:has(#theme-toggle:checked)`, so it works without JavaScript.
- **Theme-aware bands** — the projects/experience/contact band and the footer
  are deep navy in dark mode and switch to the paper tone in light mode; the
  app cards keep their dark surfaces in both themes.
- **Icons** — CSS masks (`web/styles/base.css`, `--i-*` variables), so every
  icon inherits `currentColor` and adds no requests.
- **Motion** — hero entrance and scroll reveals use CSS animations with
  `animation-timeline: view()` where supported, and respect
  `prefers-reduced-motion`.
- **Project spotlight** — the first project card is a two-column
  `.feature--spotlight` layout with a real screenshot in a browser frame;
  below `1040px` it stacks and the preview shortens.
- **Phone mockup** — a server-rendered app UI inside the hero: the feed scrolls
  natively, and `web/js/phone-app.js` adds the pointer tilt, the shared-element
  (FLIP) transition from a project thumbnail to the detail banner and the
  push/pop navigation. Tilt and transitions are skipped on touch devices and
  with `prefers-reduced-motion`; the detail screens are `inert` while hidden and
  `Escape` returns to the feed.

## Fonts

Loaded from Google Fonts in `lib/main.server.dart`. To self-host, drop the
woff2 files into `web/fonts/`, add `@font-face` rules and remove the
`fonts.googleapis.com` links.
