# Portfolio — Design & Architecture

Design and architecture reference for this portfolio. It documents the ideas
behind the project, the visual system, how the static site and the Flutter app
fit together, and the performance and supply-chain policies the repository
enforces.

## Concept — "the portfolio IS the demo"

A portfolio for a mobile engineer should not *describe* the work — it should
*be* the work. So this project ships two artifacts as one product:

- A **blazing-fast static site** is the entry point: SEO-perfect, sub-second
  load, built for the 30-second recruiter click.
- The hero embeds a **real Flutter app running inside an iPhone frame** —
  visitors use it live in the browser. The same Flutter codebase compiles to
  Android and iOS.

The medium is the message: the fastest way to prove someone builds polished
mobile apps is to hand them a polished mobile app.

## Visual identity

Fintech-premium: a deep navy ground with a gold accent — "bank card" energy,
not startup-generic. Dark theme is the default; light theme is fully designed.
Both are driven by CSS custom properties, `prefers-color-scheme`, and a manual
toggle persisted in `localStorage`.

### Palette

| Token          | Dark (default) | Light     |
|----------------|----------------|-----------|
| `--bg`         | `#0B1526`      | `#F4F7FB` |
| `--surface`    | `#12203A`      | `#FFFFFF` |
| `--surface-2`  | `#182A47`      | `#EAF0F8` |
| `--text`       | `#E9EFF8`      | `#16233A` |
| `--muted`      | `#93A5BE`      | `#5B6B82` |
| `--accent`     | `#E9B44C`      | `#B77E14` |
| `--accent-ink` | `#241A05`      | `#FFFFFF` |
| `--line`       | `#24344F`      | `#DCE4EF` |
| `--navy`       | `#1F3A5F`      | `#1F3A5F` |

Gold `#E9B44C` on `#241A05` ink works as a button on both themes and meets WCAG
AA. Every text/background pair is held to AA.

### Typography (self-hosted, no runtime CDN)

- **Display / headings:** Bricolage Grotesque (variable) — `@fontsource-variable/bricolage-grotesque`
- **Body:** Public Sans (variable) — `@fontsource-variable/public-sans`
- **Mono (eyebrows, labels, numbers):** JetBrains Mono — `@fontsource/jetbrains-mono`

Type rules: running text ≤ 68ch; headings use `text-wrap: balance`; section
eyebrows are mono uppercase with `0.12em` tracking; `tabular-nums` where digits
align.

### Layout & motion

- Max content width 1120px, generous vertical rhythm, flex/grid with `gap`.
- Hero is an asymmetric grid: name, thesis, and CTAs on the left; the iPhone
  frame with the Flutter app on the right.
- Experience is a vertical timeline with gold nodes on a hairline.
- One orchestrated hero entrance plus subtle `IntersectionObserver`
  scroll-reveals — nothing gratuitous. `prefers-reduced-motion` is honored
  everywhere, as are `:focus-visible` states and semantic HTML landmarks.

## Architecture

Two artifacts, one product:

```
portfolio/
├── web/   ← Astro static site (the entry point)
└── app/   ← Flutter app (embedded demo + installable mobile app)
```

The Astro site is the SEO-perfect, sub-second page recruiters land on. The
Flutter app is the interactive proof — it runs live inside the hero's iPhone
frame and is the same code that ships to the app stores.

### Web (`web/`) — Astro

- **Stack:** Astro 7 (static output), TypeScript, zero UI frameworks.
- **Content model:** `src/data/profile.ts` — a typed bilingual content object.
- **SEO:** per-page title/description, canonical, Open Graph + Twitter meta,
  JSON-LD (`Person` + `SoftwareApplication`), `@astrojs/sitemap`, `robots.txt`.
- **Sections:** Hero, Story, Experience, Projects, Skills, AI-First, Contact.

### App (`app/`) — Flutter

- **SDK:** Flutter 3.41 (Dart 3.11) via FVM, pinned in `app/.fvmrc`. Targets
  web, iOS, and Android.
- **Concept:** a fintech-styled interactive résumé that reads like a premium
  banking app whose "account" is a career — an account card, a quick-action
  row, an activity feed of highlights, and a signature **Keys** screen (a
  homage to the Bre-B payment-keys idea: a key connects you to a contact).
- **Layout:** feature-first under `lib/src/` — `core/` (theme tokens, i18n
  strings, immutable models, shared widgets) and `features/` (home, experience,
  projects, skills, keys). Each feature owns its widgets and view logic.
- **No state-management package — on purpose.** For an app this size, Flutter's
  built-in `ValueNotifier` / `InheritedWidget` cover every need. Riverpod, Bloc,
  or Provider would be ceremony without payoff and extra supply-chain surface.
  The only runtime dependency is `url_launcher`.
- **Design:** Material 3 with the same navy/gold tokens as the site, an in-app
  ES/EN toggle (simple map-based strings, no i18n package), and a layout that
  looks right at 390×844 (the iframe) and standalone on phones.

### The embed contract (how the two connect)

The site never pays the Flutter load cost upfront:

- The Flutter web build is served from `web/public/app/` (built with
  `--base-href /app/`). It is a build artifact — gitignored and regenerated
  from `app/`.
- The `PhoneFrame` component renders a lightweight **poster state** first — a
  styled preview of the app with a "Run the real app" button. The page ships
  zero Flutter bytes until the visitor asks for them.
- On tap, the component runs a `HEAD` preflight against `/app/index.html`. If
  the build has not been integrated yet, it silently keeps the poster instead
  of embedding a 404 — so the site always builds and renders green on its own.
- Once the build is present, a **coin splash** covers the screen while Flutter
  boots behind it: a 3D spinning gold coin — MP monogram on the front, a key on
  the back (the Bre-B wink) — held for a minimum floor so the boot latency is
  masked, then faded out. `prefers-reduced-motion` swaps the spin for a static
  coin.
- The iframe is created only after the tap, and the app is warmed with a
  `prefetch` link on the first `pointerenter` / `touchstart` of any launch
  control, so the actual tap starts booting sooner.
- The embed is loaded as `/app/index.html?embed=1`. The `embed=1` flag tells
  the Flutter app to pad its top content clear of the frame's fake notch; the
  same code runs standalone at `/app/` without the extra inset.

## Internationalization

- **Site:** route-based i18n — Spanish (default) at `/`, English at `/en/`,
  with a language toggle in the nav and `hreflang` alternates in `<head>`.
- **App:** an in-app ES/EN toggle backed by a simple string map.
- Copy is neutral, professional Latin-American Spanish and natural professional
  English. Code, identifiers, and comments are English only.

## Performance

**Budget:** initial page ≤ ~100 KB (HTML + CSS + JS, fonts excluded), zero
render-blocking third-party requests, Lighthouse ≥ 95 on every category. The
only heavy asset — Flutter — is lazy by construction.

**Result:** the initial payload lands around **~15 KB gzipped**, and the built
site scores **100** across Performance, Accessibility, Best Practices, and SEO.
The Flutter bytes are never counted against the entry page because they load
only on an explicit tap.

## Supply-chain security

The dependency supply chain is treated as production. See
[`SECURITY.md`](./SECURITY.md) for the reporting policy; the enforcement is:

- **pnpm 11 with lifecycle scripts denied.** `pnpm-workspace.yaml` sets an
  explicit `allowBuilds` deny (`esbuild: false`, `sharp: false`) so no
  dependency can execute install scripts. pnpm 11 requires this decision to be
  explicit.
- **7-day quarantine.** `minimumReleaseAge: 10080` (minutes) refuses versions
  published less than seven days ago — a freshly published malicious release is
  not installed before it can be caught and yanked.
- **Exact pins + frozen lockfile.** `save-exact=true`, a committed
  `pnpm-lock.yaml`, and `pnpm install --frozen-lockfile` in CI, so an install
  can never silently resolve to a different tree than the one reviewed.
- **Minimal tree.** Only `astro`, `@astrojs/sitemap`, and three `@fontsource*`
  packages. Every addition needs justification.
- **Dart side.** Dependencies come from **pub.dev only** (zero npm exposure);
  the runtime surface is `url_launcher` only, pinned in `pubspec.yaml` and
  locked in `pubspec.lock`.
- **Automation.** Renovate proposes npm and pub updates under the same 7-day
  quarantine; security advisories are prioritized and bypass batching.

## Content principles

- Team work is framed as team work — collaborative efforts (such as the Bre-B
  payment-keys pilot) are described as work done with the team, never as
  individual heroics.
- No confidential business metrics appear anywhere in the site or the app.
- Public contact is email, LinkedIn, and GitHub.
