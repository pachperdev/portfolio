# Mauricio Pacheco — Portfolio

Hybrid personal portfolio: a static Astro site with a real Flutter app embedded
in an iPhone frame — "the portfolio IS the demo". The same Flutter codebase ships
to Android and iOS.

<!--
CI badges — uncomment once the repo is public:
[![CI](https://github.com/pachperdev/portfolio/actions/workflows/ci.yml/badge.svg)](https://github.com/pachperdev/portfolio/actions/workflows/ci.yml)
[![Deploy](https://github.com/pachperdev/portfolio/actions/workflows/deploy.yml/badge.svg)](https://github.com/pachperdev/portfolio/actions/workflows/deploy.yml)
-->

## Structure

| Path | What it is |
| --- | --- |
| `web/` | Astro static site — Spanish at `/`, English at `/en/` |
| `app/` | Flutter app (`pachper_portfolio`) — embedded in the site and installable on mobile |
| `DESIGN.md` | Full design & architecture spec (palette, sections, content rules, embed contract) |
| `docs/` | Working notes (e.g. the improvement plan) |

## Architecture overview

**Two artifacts, one product.** The Astro site is the SEO-perfect, sub-second
entry point recruiters land on. The Flutter app is the interactive proof — it
runs live inside the hero's iPhone frame and is the same code that ships to the
app stores.

**The embed contract (how the two connect).** The site never pays the Flutter
load cost upfront:

- The Flutter web build is served from `web/public/app/` (base href `/app/`).
- The `PhoneFrame` component renders a lightweight **poster state** first; only
  on tap does it inject `<iframe src="/app/index.html">`.
- The poster renders correctly even when `/app/` is absent (pre-integration), so
  the site always builds green on its own.

**Feature-first Flutter layout.** The app is organized under `lib/src/` as
`core/` (theme tokens, i18n strings, immutable models) and `features/` (home,
experience, projects, skills, keys) — each feature owns its widgets and view logic.

**No state-management package — on purpose.** For an app this size, Flutter's
built-in `ValueNotifier` / `InheritedWidget` cover every need. Adding
Riverpod/Bloc/Provider would be ceremony without payoff and extra supply-chain
surface. The only runtime dependency is `url_launcher`.

## Development

Web (pnpm 11, Node 24 — see `.nvmrc`):

```sh
cd web
pnpm install
pnpm dev
```

App (Flutter 3.41.x via FVM — pinned in `app/.fvmrc`):

```sh
cd app
fvm flutter run
```

## Build & integrate

The site embeds the Flutter build, so build the app first and copy it in:

```sh
cd app && fvm flutter build web --release --base-href /app/
mkdir -p ../web/public/app && cp -R build/web/. ../web/public/app/
cd ../web && pnpm build   # final site in web/dist/
```

`web/public/app/` is gitignored — it is a build artifact regenerated from `app/`.

## Continuous integration

`.github/workflows/ci.yml` runs on every push and pull request to `main`:

- **web** — pnpm 11 + Node 24, `pnpm install --frozen-lockfile`, `pnpm build`,
  uploads `web/dist` as an artifact; a non-blocking `pnpm audit` step surfaces
  advisories.
- **app** — Flutter (version read from `app/.fvmrc`), `flutter analyze`,
  `flutter test`, `flutter build web --release --base-href /app/`.

## Deploy

Hosting: **Cloudflare Pages**, project `pachperdev` → https://pachperdev.pages.dev
(the embedded app is also reachable standalone at https://pachperdev.pages.dev/app/).

`.github/workflows/deploy.yml` runs on every push to `main` (and on manual
`workflow_dispatch`): it builds the Flutter app, copies it into
`web/public/app/`, runs the Astro build, and publishes `web/dist` with Wrangler.
The build happens in Actions because Cloudflare's build image has no Flutter
toolchain — Cloudflare only receives the finished artifact.

### One-time setup (human steps)

1. Create a Cloudflare account (free plan is enough).
2. Create the Pages project — **Direct Upload / Wrangler** type, named
   `pachperdev` (dashboard: Workers & Pages → Create → Pages → Direct Upload, or
   `wrangler pages project create pachperdev`).
3. Create an API token with the **Cloudflare Pages — Edit** permission
   (dashboard: My Profile → API Tokens → Create Token).
4. Copy your **Account ID** (dashboard: Workers & Pages overview, right sidebar).
5. Add both as GitHub repo secrets:

   ```sh
   gh secret set CLOUDFLARE_API_TOKEN
   gh secret set CLOUDFLARE_ACCOUNT_ID
   ```

When a custom domain is purchased, attach it to the same Pages project
(Cloudflare handles DNS + TLS) — subdomains like `app.<domain>` become an option
too. Update `site` in `web/astro.config.mjs` and the sitemap URL in
`web/public/robots.txt` at that point.

**Any static host works too.** After the build & integrate steps above,
`web/dist/` is a plain static bundle — drop it on Netlify, Vercel (static),
S3 + CloudFront, or any file server.

## Supply-chain security

See [`SECURITY.md`](./SECURITY.md). In short: pnpm 11 blocks dependency lifecycle
scripts, a 7-day `minimumReleaseAge` quarantines fresh releases, versions are
exact-pinned with a committed lockfile (`--frozen-lockfile` in CI), and the
Flutter side uses pub.dev only. Renovate (`renovate.json`) automates updates under
the same quarantine.

## Pending

- Complete the one-time Cloudflare setup above (project + secrets), then push to
  `main` to go live at https://pachperdev.pages.dev.
- Purchase the custom domain, attach it to the Pages project, and update `site`
  in `web/astro.config.mjs` and the sitemap URL in `web/public/robots.txt`.
- Publish this repo, uncomment the CI badges above, and update the portfolio
  project card link.
