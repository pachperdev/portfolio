# Mauricio Pacheco — Portfolio

Hybrid personal portfolio: a static Astro site with a real Flutter app embedded in an iPhone frame — "the portfolio IS the demo". The same Flutter codebase ships to Android and iOS.

## Structure

| Path | What it is |
| --- | --- |
| `web/` | Astro 5 static site — Spanish at `/`, English at `/en/` |
| `app/` | Flutter app (`pachper_portfolio`) — embedded in the site and installable on mobile |
| `DESIGN.md` | Full design & architecture spec (palette, sections, content rules, embed contract) |

## Development

Web (pnpm 11):

```sh
cd web
pnpm install
pnpm dev
```

App (Flutter 3.35.5 via FVM):

```sh
cd app
fvm flutter run
```

## Build & integrate

```sh
cd app && ~/fvm/versions/3.35.5/bin/flutter build web --release --base-href /app/
mkdir -p ../web/public/app && cp -R build/web/. ../web/public/app/
cd ../web && pnpm build   # final site in web/dist/
```

`web/public/app/` is gitignored — it is a build artifact regenerated from `app/`.

## Supply-chain security

- pnpm 11 blocks dependency lifecycle scripts (no allowlisted builds).
- `minimumReleaseAge: 10080` — 7-day quarantine before newly published versions can be installed.
- Exact-pinned versions and a committed lockfile; use `pnpm install --frozen-lockfile` in CI.
- The Flutter side uses pub.dev only — zero npm exposure.

## Pending

- Purchase the domain and update `site` in `web/astro.config.mjs` and `web/public/robots.txt`.
- Add `og:image` (1200×630 branded card) for social link previews.
- Publish this repo and update the portfolio project card link.
