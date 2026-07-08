# Improvement Plan — Round 3 (Excellence Pass)

Goal: this repository will be public and read by recruiters and CTOs — the code itself is
portfolio content. Every workstream below must leave the project measurably better on SEO,
performance, platform currency, security posture, architecture, and operability, without
changing the approved visual design or narrative.

Planned by: orchestrator (Fable). Executed by: three parallel Opus agents, one per
workstream, with disjoint file ownership. Verified by: orchestrator (Lighthouse before/after,
browser checks) + one fresh adversarial reviewer on the full diff.

## Workstream A — Web: platform, SEO, performance (owns `web/`)

- **A1. Astro 5.18 → latest 7.x stable** (≥7 days old per `minimumReleaseAge`). Read the
  official migration guides (5→6→7); update config/APIs (i18n, sitemap integration); keep
  exact version pinning; build must stay zero-error with both locales intact.
- **A2. Fonts**: latin-only subsets, `font-display: swap`, preload the critical display/body
  woff2 used above the fold, drop unused weights/subsets. Measure CSS+font payload delta.
- **A3. SEO**:
  - `og:image` 1200×630: build a branded HTML card (navy/gold identity, name + role + thesis)
    and rasterize it via browser screenshot into `public/og.png`; wire `og:image` +
    `twitter:card=summary_large_image` on both locales.
  - Enrich JSON-LD: `Person` (jobTitle, worksFor→Creditop, knowsAbout, sameAs) and add
    `SoftwareApplication` entries for Creditop and Mi Bancolombia project cards.
  - Audit headings hierarchy, landmarks, link texts, meta descriptions per locale.
  - Keep `site` placeholder TODO (domain pending).
- **A4. Perf micro-work**: warm the Flutter iframe on CTA `pointerenter` (prefetch), confirm
  zero CLS from scroll reveals, identify the LCP element and preload accordingly.
- **A5. Gates**: `pnpm build` clean; Lighthouse ≥95 in all four categories on the built dist.

## Workstream B — Flutter app: platform, performance, architecture, tests (owns `app/`)

- **B1. Platform**: upgrade to Flutter 3.41.5 via FVM (fallback: stay on 3.35.5 if setup
  fails; document why). Latest `url_launcher`. Tightened pubspec constraints.
- **B2. Performance**: const-constructor audit; `RepaintBoundary` only where profiling
  justifies it; release build without source maps; verify icon tree-shaking; evaluate
  `--wasm` dual output (skwasm + JS fallback) and adopt it if the embed still works in
  Chrome/Safari/Firefox — measure build size and startup delta.
- **B3. Architecture refactor** (behavior-identical): feature-first `lib/src/` layout —
  `core/` (theme tokens, i18n strings, immutable models) and `features/` (home, experience,
  projects, skills, keys). No state-management packages — a deliberate, documented choice
  for an app of this size (`ValueNotifier`/`InheritedWidget` suffice). Dartdoc on public
  API, `dart format`, stricter `analysis_options.yaml` (latest flutter_lints + selected
  extra rules).
- **B4. Tests**: keep the existing 3 green; add per-feature widget tests including Llaves
  tap-launch intents (mock url_launcher through its platform interface); meaningful
  coverage without golden-file overkill.
- **B5. Gates**: analyze 0 issues; all tests green; `flutter build web --release
  --base-href /app/` (plus `--wasm` if adopted) succeeds; fresh build copied to
  `web/public/app/`.

## Workstream C — Project ops: CI/CD, security posture, docs (owns root + `.github/`)

- **C1. GitHub Actions**: `ci.yml` — web job (pnpm `--frozen-lockfile`, build) + app job
  (Flutter setup, analyze, test, build web) on push/PR; artifact upload of `web/dist`.
  `deploy-pages.yml` as a ready-but-manual (workflow_dispatch) GitHub Pages deploy.
- **C2. Security posture**: brief `SECURITY.md` documenting the supply-chain policy
  (pnpm lifecycle-script blocking, 7-day `minimumReleaseAge`, exact pins, frozen lockfile
  in CI, pub.dev-only Dart side); `pnpm audit` step in CI; `renovate.json` aligned with the
  same quarantine policy; engines/node pinning.
- **C3. Docs**: README expansion (architecture overview, dev/build/deploy how-to), update
  DESIGN.md status notes, short ARCHITECTURE section covering the app refactor rationale.

## Verification & delivery

1. Baseline captured before execution: Lighthouse scores + dist/app build sizes.
2. After integration: re-run Lighthouse on the built dist, compare; browser smoke test of
   both locales, both themes, hero CTA launch chain, embed.
3. Fresh adversarial review (Opus, independent context) over the full diff; fix criticals.
4. Conventional work-unit commits per workstream.

File-ownership matrix (conflict avoidance): A → `web/` except `public/app/`; B → `app/` +
copy into `web/public/app/`; C → root docs + `.github/` only.
