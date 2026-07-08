# Portfolio — Design & Architecture Spec

Personal portfolio for **Mauricio Andrés Pacheco Pérez** — Mobile Tech Lead (Flutter · Kotlin · Swift), fintech (Bancolombia / Bre-B payment keys pilot, Creditop), AI-First. Cali, Colombia.

**Concept: "the portfolio IS the demo."** A blazing-fast static website is the entry point (SEO-perfect, sub-second load for the 30-second recruiter click), and the hero embeds Mauricio's **real Flutter app running inside an iPhone frame** — visitors use it live in the browser. The same Flutter codebase compiles to Android/iOS.

## Repository layout

```
portfolio/
├── DESIGN.md          ← this spec
├── web/               ← Astro static site (entry point)
└── app/               ← Flutter app (embedded demo + installable mobile app)
```

## Content sources (single source of truth)

- `/Users/pachperdev/.claude/jobs/44d1b743/tmp/generate_cv.py` — `DATA` dict with the FULL bilingual (en/es) approved content: summary, experience bullets, skills, education, languages, contact. Use this verbatim as the base; light adaptation for web tone is fine, inventing facts is NOT.
- `/Users/pachperdev/.claude/jobs/44d1b743/tmp/linkedin-plan.html` — approved LinkedIn narrative (About/headline) for the story section and AI-First copy.

### Hard content rules (user-mandated)

1. Bre-B / Bancolombia work is ALWAYS framed as team work ("colaboré con el equipo" / "worked with the team") — never individual heroics.
2. NEVER expose real Creditop business metrics.
3. NO "open to work" / availability messaging anywhere — the site is public and his current employer can see it. It is a professional showcase, not a job board signal.
4. NO phone number on the public site. Public contact = email (pachperdev@gmail.com), LinkedIn (linkedin.com/in/pachperdev), GitHub (github.com/pachperdev).
5. Spanish copy: neutral professional Latin-American Spanish (no regional slang). English copy: natural professional English.
6. Code, identifiers, and code comments: English only.

## Visual identity

Fintech-premium: deep navy ground (brand continuity with his CV navy #1F3A5F) with a gold accent — "bank card" energy, not startup-generic. Dark theme is the default; light theme fully designed (both via CSS custom properties + `prefers-color-scheme` + a manual toggle persisted in `localStorage`).

### Palette (CSS custom properties)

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

Buttons: gold `#E9B44C` background with `#241A05` text works on BOTH themes (AA contrast). Semantic colors (if needed) are separate from the accent. All text/background pairs must meet WCAG AA.

### Typography (self-hosted, no CDN at runtime)

- **Display / headings:** Bricolage Grotesque (variable) — `@fontsource-variable/bricolage-grotesque`
- **Body:** Public Sans (variable) — `@fontsource-variable/public-sans`
- **Mono (eyebrows, labels, numbers, code):** JetBrains Mono — `@fontsource/jetbrains-mono` (400, 600)

Type rules: running text ≤ 68ch; headings `text-wrap: balance`; section eyebrows in mono uppercase with `letter-spacing: 0.12em`; `font-variant-numeric: tabular-nums` where digits align.

### Layout & motion

- Max content width 1120px, generous vertical rhythm (sections ~96–128px apart), flex/grid + `gap` (no margin soup).
- Hero: asymmetric grid — left: name, thesis, CTAs; right: the iPhone frame with the Flutter app.
- Experience: vertical timeline with gold nodes on a hairline.
- Motion: one orchestrated hero entrance + subtle scroll-reveals via `IntersectionObserver`. Respect `prefers-reduced-motion`. No scattered gratuitous effects.
- Visible `:focus-visible` states everywhere; semantic HTML landmarks.

## Web (`web/`) — Astro static site

- **Stack:** Astro 5 (static output), TypeScript, zero UI frameworks. Hand-author the scaffold (no interactive create-astro).
- **i18n:** route-based. Spanish (default) at `/`, English at `/en/`. Language toggle in the nav. `hreflang` alternates in `<head>`.
- **Content model:** `src/data/profile.ts` — typed bilingual content object (mirrors the `DATA` dict structure).
- **Sections (ES / EN):**
  1. **Hero** — thesis headline (e.g. "Construyo las apps financieras que usan millones de colombianos" / "I build the financial apps millions of Colombians use"), sub with role + Bre-B + Creditop, CTAs: try-the-app (scrolls/points to phone), download CV (ES + EN PDFs), LinkedIn, GitHub. iPhone frame on the right.
  2. **Story** ("La historia") — 3 narrative beats: Bancolombia/Bre-B pilot (team framing) → Tech Lead at Creditop → AI-First way of working.
  3. **Experience** — timeline from `DATA` (Creditop, Capgemini/Bancolombia, Bop, Globant, Freelance).
  4. **Projects** — cards: Creditop app (App Store: https://apps.apple.com/co/app/creditop/id6757621577 · Google Play: https://play.google.com/store/apps/details?id=com.creditop.creditopmobile), Mi Bancolombia (App Store: https://apps.apple.com/us/app/mi-bancolombia/id6526460670 · Google Play: https://play.google.com/store/apps/details?id=co.com.bancolombia.personas.superapp&hl=es_CO), and this portfolio itself (meta-card: Astro + Flutter hybrid, link to repo).
  5. **Skills** — grouped chips (mobile, architecture, AI tooling, CI/CD, languages) from `DATA`.
  6. **AI-First** — short manifesto: how he directs AI tooling to ship faster with senior judgment (source: LinkedIn About).
  7. **Contact + footer** — email, LinkedIn, GitHub. A subtle Bre-B wink is welcome ("una llave te conecta conmigo").
- **Avatar:** "MP" monogram (SVG) — no photo asset available yet; make it easy to swap in a real photo later.
- **CV downloads:** copy `../../CV-Mauricio-Pacheco-ES.pdf` and `../../CV-Mauricio-Pacheco-EN.pdf` into `web/public/cv/`.
- **SEO:** per-page `<title>`/description, canonical, Open Graph + Twitter meta, JSON-LD `Person` (sameAs: LinkedIn, GitHub), `@astrojs/sitemap`, robots.txt. `site` in config: `https://pachperdev.dev` with a `TODO` comment (domain not purchased yet).
- **Performance budget:** initial page ≤ ~100 KB (HTML+CSS+JS, fonts excluded), zero render-blocking third-party requests, Lighthouse ≥ 95 on all categories. The only heavy asset (Flutter) is lazy.

### Flutter embed contract

- The built Flutter web app is served from `web/public/app/` (integration step copies `app/build/web/` there; build uses `--base-href /app/`).
- Component `PhoneFrame`: CSS iPhone frame (≈390×844 logical, scaled responsively) showing a **poster state** (styled preview + "▶ Probar la app real / Run the real app" button). Only on click does it inject `<iframe src="/app/index.html">` — the static page never pays the Flutter load cost upfront.
- The poster must render correctly even if `/app/` doesn't exist yet (pre-integration).

### Dependency security (user requirement — non-negotiable)

- Package manager: **pnpm 11** (Homebrew install). Lifecycle scripts of dependencies are blocked by default (`onlyBuiltDependencies` allowlist only if strictly needed).
- `pnpm-workspace.yaml`: `minimumReleaseAge: 10080` (7-day quarantine for newly published versions — supply-chain attack mitigation).
- `.npmrc`: `save-exact=true`. Commit `pnpm-lock.yaml`. CI installs must use `--frozen-lockfile`.
- Keep the dependency tree minimal: `astro`, `@astrojs/sitemap`, the three @fontsource packages. Nothing else without strong justification.

## App (`app/`) — Flutter

- **SDK:** Flutter 3.35.5 via FVM — binary at `~/fvm/versions/3.35.5/bin/flutter`. Project name `pachper_portfolio`, org `dev.pachper`, platforms: web, ios, android.
- **Concept:** a fintech-styled interactive portfolio — reads like a premium banking app whose "account" is Mauricio's career.
  - **Home:** profile "account card" (monogram, name, role; stats like years of experience and apps shipped — approximate public facts only), quick-action row (Experience, Projects, Skills, Contact), "recent activity" feed of career highlights.
  - **Experience:** timeline list → detail bottom-sheets, content from `DATA`.
  - **Projects:** cards with store links (open via `url_launcher`).
  - **Skills:** grouped chips + a few animated indicators.
  - **Contact — "Llaves" screen (the signature moment):** Bre-B homage. Copy: in Bre-B, a key connects you to an account — here, a key connects you to Mauricio. Keys list: `@pachperdev` → LinkedIn, email key, GitHub key. Tap = launch.
- **Design:** Material 3, dark fintech theme using the same palette tokens (navy ground, gold accent), smooth transitions (Hero animations, animated list entrances), in-app ES/EN toggle (simple map-based strings — no i18n package).
- **Dependencies:** `url_launcher` only. No Firebase, no analytics, nothing else.
- **Layout target:** looks perfect at 390×844 (iframe) and standalone on phones; must not overflow at small widths.
- **Quality gates:** `flutter analyze` clean; `flutter build web --release --base-href /app/` succeeds.

## Integration & delivery

1. Build Flutter web → copy `app/build/web/` → `web/public/app/`.
2. `pnpm build` in `web/` → verify dist, links, both locales.
3. Visual verification in a real browser (both themes, mobile viewport, embed works on tap).
4. Git: single repo at `portfolio/`, work-unit commits, conventional commit messages, no AI attribution.

## Status — Round 3 (excellence pass)

Changelog note. Round 3 hardened platform currency, operability, and security
without changing the approved visual design or narrative. The specification above
remains the source of truth for design and content.

- **Platform versions.** Web upgraded to **Astro 7.x** (from 5.x); app upgraded to
  **Flutter 3.41.5 via FVM** (pinned in `app/.fvmrc`) and refactored into a
  feature-first `lib/src/` layout (`core/` + `features/`) — still no
  state-management package (`ValueNotifier` / `InheritedWidget` only).
- **CI/CD & hosting.** Added `.github/workflows/ci.yml` (web build + Flutter
  analyze/test/build on push and PR to `main`, with `web/dist` artifact upload)
  and `.github/workflows/deploy.yml` (builds the integrated site in Actions and
  deploys it to **Cloudflare Pages** — project `pachperdev`,
  https://pachperdev.pages.dev — on push to `main`). `site` now points at the
  pages.dev origin until the custom domain is purchased.
- **Security & docs.** Added `SECURITY.md` (supply-chain policy + reporting),
  `renovate.json` (npm + pub updates under the same 7-day quarantine), a root
  `.nvmrc` (Node 24), and expanded the README with an architecture overview and
  deploy how-to.
