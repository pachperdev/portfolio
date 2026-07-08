// @ts-check
import { defineConfig } from 'astro/config';
import sitemap from '@astrojs/sitemap';

// TODO: swap to the custom domain (e.g. https://pachperdev.dev) when purchased —
// Cloudflare custom domains attach to the same Pages project, no redeploy needed.
export default defineConfig({
  site: 'https://pachperdev.pages.dev',
  output: 'static',
  trailingSlash: 'ignore',
  i18n: {
    defaultLocale: 'es',
    locales: ['es', 'en'],
    routing: {
      prefixDefaultLocale: false,
    },
  },
  integrations: [
    sitemap({
      i18n: {
        defaultLocale: 'es',
        locales: {
          es: 'es',
          en: 'en',
        },
      },
    }),
  ],
});
