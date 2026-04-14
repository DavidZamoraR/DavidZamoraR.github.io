import { defineConfig } from ''astro/config'';
import mdx from ''@astrojs/mdx'';
import sitemap from ''@astrojs/sitemap'';
import tailwindcss from ''@tailwindcss/vite'';

export default defineConfig({
  site: ''https://davidzamorar.github.io'',
  integrations: [mdx(), sitemap()],
  vite: { plugins: [tailwindcss()] },
  i18n: {
    defaultLocale: ''es'',
    locales: [''es'', ''en''],
    routing: { prefixDefaultLocale: false }
  }
});