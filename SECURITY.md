# Security Policy

This is a personal portfolio, but its dependency supply chain is treated as
production. The policy below describes the actual configuration in this repo, not
aspirational intent.

## Supply-chain policy

### Node / web (`web/`)

- **pnpm 11.** Dependency lifecycle scripts (`preinstall` / `install` /
  `postinstall`) are blocked by default, so a compromised transitive package
  cannot execute code during install. Nothing is added to `onlyBuiltDependencies`
  unless strictly required.
- **7-day quarantine.** `minimumReleaseAge: 10080` (minutes) in
  `pnpm-workspace.yaml` refuses versions published less than 7 days ago — a
  freshly published malicious release is not installed before it is caught and
  yanked.
- **Exact pins + frozen lockfile.** `save-exact=true`; `pnpm-lock.yaml` is
  committed; CI runs `pnpm install --frozen-lockfile`, so an install can never
  silently resolve to a different tree than the one reviewed.
- **Minimal tree.** Only `astro`, `@astrojs/sitemap`, and three `@fontsource*`
  font packages. Every addition needs justification.
- **Advisory audit.** CI runs `pnpm audit --audit-level high` (non-blocking) for
  visibility — the lockfile and quarantine are the enforcement, this is the alarm.

### Dart / app (`app/`)

- Dependencies come from **pub.dev only** — zero npm exposure.
- The runtime dependency surface is `url_launcher` only.
- Version constraints are pinned in `pubspec.yaml` and locked in `pubspec.lock`.

### Automation

- Renovate (`renovate.json`) proposes updates for both npm and pub under the same
  7-day `minimumReleaseAge` quarantine. Security advisories are prioritized and
  bypass the grouped-update batching.

## Reporting a vulnerability

Email **pachperdev@gmail.com** with details and reproduction steps. Please do not
open a public issue for a security report. Expect an acknowledgement within a few
days.
