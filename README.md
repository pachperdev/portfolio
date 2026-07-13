# Mauricio Pacheco — Portfolio

> A hybrid personal portfolio where **the portfolio IS the demo**: a
> sub-second Astro static site with a real Flutter app running live inside an
> iPhone frame — the same codebase that ships to Android and iOS.

[![CI](https://github.com/pachperdev/portfolio/actions/workflows/ci.yml/badge.svg)](https://github.com/pachperdev/portfolio/actions/workflows/ci.yml)
[![Deploy](https://github.com/pachperdev/portfolio/actions/workflows/deploy.yml/badge.svg)](https://github.com/pachperdev/portfolio/actions/workflows/deploy.yml)

**Live:** [pachperdev.pages.dev](https://pachperdev.pages.dev) ·
[English](https://pachperdev.pages.dev/en/) ·
[the app, standalone](https://pachperdev.pages.dev/app/)

![Portfolio hero — dark fintech theme with the Flutter app in an iPhone frame](.github/assets/hero.png)

## Why it exists

A portfolio for a mobile engineer should not describe the work — it should be
the work. The static site is the SEO-perfect, sub-second entry point recruiters
land on; the hero embeds a real Flutter app they can use live in the browser.
No screenshots pretending to be an app — the app itself.

## Architecture

```mermaid
flowchart LR
    V([Visitor]) --> W["web/ · Astro 7<br/>static site, ~15 KB gzip"]
    W -- "tap: Run the app" --> P["PhoneFrame<br/>poster → coin splash → iframe"]
    P -- "/app/index.html?embed=1" --> A["app/ · Flutter 3.41<br/>same code → iOS + Android"]
```

**Two artifacts, one product.** The Astro site never pays the Flutter load cost
upfront: `PhoneFrame` renders a lightweight poster first and only injects the
`<iframe src="/app/index.html?embed=1">` on an explicit tap — behind a coin
splash that masks boot latency. A `HEAD` preflight means the site still builds
green even when the Flutter build has not been integrated yet.

The Flutter app is feature-first (`lib/src/core/` + `lib/src/features/`) with no
state-management package — `ValueNotifier` / `InheritedWidget` cover an app this
size, and the only runtime dependency is `url_launcher`. Full details in
[DESIGN.md](./DESIGN.md).

![The embedded Flutter app running inside the iPhone frame](.github/assets/app-embed.png)

| Path | What it is |
| --- | --- |
| `web/` | Astro static site — Spanish at `/`, English at `/en/` |
| `app/` | Flutter app (`pachper_portfolio`) — embedded in the site and installable on mobile |
| `DESIGN.md` | Design system and architecture reference |
| `SECURITY.md` | Supply-chain policy |

## Quickstart

Web (pnpm 11, Node 24 — see `.nvmrc`):

```sh
cd web
pnpm install
pnpm dev
```

App (Flutter 3.41 via FVM — pinned in `app/.fvmrc`):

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

`web/public/app/` is gitignored — it is a build artifact regenerated from
`app/`. CI (`.github/workflows/ci.yml`) builds both sides independently on every
push and PR to `main`.

## Security

The dependency supply chain is treated as production: pnpm 11 with lifecycle
scripts denied, a 7-day `minimumReleaseAge` quarantine, exact pins with a frozen
lockfile in CI, and a pub.dev-only Dart side. See [SECURITY.md](./SECURITY.md).

## Deploy

Hosting is **Cloudflare Pages**. Because Cloudflare's build image has no Flutter
toolchain, `.github/workflows/deploy.yml` builds the integrated site in GitHub
Actions (Flutter first, then Astro) and publishes `web/dist` with Wrangler on
every push to `main`.

## License

Code is licensed under the [MIT License](./LICENSE). Site content — copy, CV
documents, and personal brand assets — is not covered by the code license.
