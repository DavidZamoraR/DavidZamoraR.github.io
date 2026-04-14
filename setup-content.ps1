# setup-content.ps1
# Llena los 35 archivos del proyecto Astro con su contenido.
# Ejecutar desde la raíz del proyecto: .\setup-content.ps1

$ErrorActionPreference = 'Stop'

function Write-UTF8NoBom {
  param([string]$Path, [string]$Content)
  $full = Join-Path (Get-Location) $Path
  $dir = Split-Path -Parent $full
  if (-not (Test-Path $dir)) { New-Item -ItemType Directory -Force -Path $dir | Out-Null }
  $utf8NoBom = New-Object System.Text.UTF8Encoding($false)
  [System.IO.File]::WriteAllText($full, $Content, $utf8NoBom)
  Write-Host ('  OK  ' + $Path) -ForegroundColor Green
}

Write-Host 'Escribiendo archivos...' -ForegroundColor Cyan

Write-UTF8NoBom '.github/workflows/deploy.yml' @'
name: Deploy to GitHub Pages

on:
  push:
    branches: [main]
  workflow_dispatch:

permissions:
  contents: read
  pages: write
  id-token: write

concurrency:
  group: pages
  cancel-in-progress: false

jobs:
  build:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - uses: withastro/action@v3

  deploy:
    needs: build
    runs-on: ubuntu-latest
    environment:
      name: github-pages
      url: ${{ steps.deployment.outputs.page_url }}
    steps:
      - id: deployment
        uses: actions/deploy-pages@v4
'@

Write-UTF8NoBom '.gitignore' @'
node_modules/
dist/
.astro/
.DS_Store
.env
.env.*
*.log
'@

Write-UTF8NoBom 'astro.config.mjs' @'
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
'@

Write-UTF8NoBom 'package.json' @'
{
  "name": "davidzamorar-portfolio",
  "type": "module",
  "version": "1.0.0",
  "scripts": {
    "dev": "astro dev",
    "build": "astro build",
    "preview": "astro preview",
    "astro": "astro"
  },
  "dependencies": {
    "@astrojs/mdx": "^4.0.0",
    "@astrojs/sitemap": "^3.2.0",
    "@fontsource/fraunces": "^5.1.0",
    "@fontsource-variable/inter": "^5.1.0",
    "@tailwindcss/vite": "^4.0.0",
    "astro": "^5.0.0",
    "tailwindcss": "^4.0.0"
  }
}
'@

Write-UTF8NoBom 'tsconfig.json' @'
{
  "extends": "astro/tsconfigs/strict",
  "include": [".astro/types.d.ts", "**/*"],
  "exclude": ["dist"]
}
'@

Write-UTF8NoBom 'README.md' @'
# davidzamorar.github.io

Portafolio de David Zamora Ramírez. Astro 5 + Tailwind 4 + MDX, i18n ES/EN.

## Desarrollo

```bash
npm install
npm run dev
```

## Build

```bash
npm run build
```

## Deploy

Push a `main`. GitHub Actions construye y publica a GitHub Pages.
En Settings → Pages, Source debe estar en "GitHub Actions".

## Agregar un proyecto

Crea `src/content/projects/YYYY-slug.mdx` con el frontmatter requerido
(ver `src/content.config.ts`).

## Agregar una publicación

Crea `src/content/publications/slug.md` con el frontmatter requerido.
'@

Write-UTF8NoBom 'src/content.config.ts' @'
import { defineCollection, z } from ''astro:content'';
import { glob } from ''astro/loaders'';

const projects = defineCollection({
  loader: glob({ pattern: ''**/*.{md,mdx}'', base: ''./src/content/projects'' }),
  schema: z.object({
    title: z.string(),
    client: z.string(),
    year: z.number(),
    area: z.enum([''analitica'', ''visualizacion'', ''sig'', ''ddhh-paz'']),
    areas: z.array(z.string()).optional(),
    summary: z.string(),
    thumbnail: z.string().optional(),
    stack: z.array(z.string()).default([]),
    url: z.string().url().optional(),
    lang: z.enum([''es'', ''en'']).default(''es''),
    featured: z.boolean().default(false),
    order: z.number().default(0)
  })
});

const publications = defineCollection({
  loader: glob({ pattern: ''**/*.md'', base: ''./src/content/publications'' }),
  schema: z.object({
    title: z.string(),
    kind: z.enum([''article'', ''report'', ''chapter'', ''book'']),
    year: z.number(),
    venue: z.string(),
    url: z.string().url().optional(),
    lang: z.enum([''es'', ''en'']).default(''es'')
  })
});

const areas = defineCollection({
  loader: glob({ pattern: ''**/*.md'', base: ''./src/content/areas'' }),
  schema: z.object({
    number: z.string(),
    title_es: z.string(),
    title_en: z.string(),
    summary_es: z.string(),
    summary_en: z.string(),
    highlighted: z.boolean().default(false),
    order: z.number()
  })
});

export const collections = { projects, publications, areas };
'@

Write-UTF8NoBom 'src/content/projects/2024-pprp-cali.mdx' @'
---
title: "Política Pública de Reconciliación para la Paz — Cali"
client: "Alcaldía de Cali"
year: 2024
area: "ddhh-paz"
areas: ["SIG", "DDHH"]
summary: "Coordinación técnica, diagnóstico territorial y modelación de riesgo integrando INML, SIEDCO y DANE."
thumbnail: "/assets/imgs/projects/pprp-cali.jpg"
stack: ["QGIS", "Python", "PostGIS", "R"]
featured: true
order: 1
lang: "es"
---

## Contexto

Diseño y coordinación técnica de la PPRP, integrando fuentes oficiales (INML, SIEDCO, DANE) para diagnóstico territorial, modelación de riesgo y soporte a la toma de decisiones.

## Método

Descripción del enfoque metodológico: fuentes, procesamiento, modelos.

## Resultados

Principales hallazgos y productos entregados.
'@

Write-UTF8NoBom 'src/content/projects/2023-cric-cartografia.mdx' @'
---
title: "Cartografía CRIC y análisis territorial"
client: "Consejo Regional Indígena del Cauca"
year: 2023
area: "sig"
areas: ["SIG"]
summary: "Producción de cartografía temática y base geoespacial unificada para el seguimiento territorial del CRIC."
thumbnail: "/assets/imgs/projects/cric.jpg"
stack: ["QGIS", "PostGIS", "GeoPandas"]
featured: true
order: 2
lang: "es"
---

## Contexto

Producción de cartografía temática y base geoespacial unificada para el seguimiento territorial del CRIC, con énfasis en límites, resguardos, red vial y cobertura institucional.
'@

Write-UTF8NoBom 'src/content/projects/2022-elecciones-cali.mdx' @'
---
title: "Elecciones 2023 — Cali: geovisores y storytelling"
client: "Cali Visible"
year: 2023
area: "visualizacion"
areas: ["Visualización", "SIG"]
summary: "Scrollytelling sobre participación y voto territorial con datos oficiales de la Registraduría."
thumbnail: "/assets/imgs/projects/elecciones.jpg"
stack: ["Observable", "D3.js", "GeoPandas"]
featured: true
order: 3
lang: "es"
---

## Contexto

Desarrollo de geovisores y scrollytelling para analizar participación, voto por territorio y variación histórica en Cali 2023.
'@

Write-UTF8NoBom 'src/content/publications/ejemplo-publicacion.md' @'
---
title: "Título de publicación pendiente"
kind: "article"
year: 2024
venue: "Revista pendiente"
lang: "es"
---

Placeholder. Reemplaza con publicaciones reales.
'@

Write-UTF8NoBom 'src/content/areas/analitica.md' @'
---
number: "01"
title_es: "Analítica de datos"
title_en: "Data analytics"
summary_es: "Modelos estadísticos, análisis exploratorio y automatización de reportes con Python y R."
summary_en: "Statistical models, exploratory analysis and automated reporting in Python and R."
highlighted: false
order: 1
---
'@

Write-UTF8NoBom 'src/content/areas/visualizacion.md' @'
---
number: "02"
title_es: "Visualización"
title_en: "Visualization"
summary_es: "Tableros, scrollytelling y piezas interactivas para comunicar hallazgos con rigor."
summary_en: "Dashboards, scrollytelling and interactive pieces to communicate findings rigorously."
highlighted: false
order: 2
---
'@

Write-UTF8NoBom 'src/content/areas/sig.md' @'
---
number: "03"
title_es: "Sistemas de Información Geográfica"
title_en: "Geographic Information Systems"
summary_es: "Cartografía temática, análisis espacial y geovisores para lectura territorial."
summary_en: "Thematic cartography, spatial analysis and geoviewers for territorial reading."
highlighted: false
order: 3
---
'@

Write-UTF8NoBom 'src/content/areas/ddhh-paz.md' @'
---
number: "04"
title_es: "DDHH y construcción de paz"
title_en: "Human rights and peacebuilding"
summary_es: "Monitoreo de derechos, análisis de violencia y apoyo a políticas de reconciliación."
summary_en: "Rights monitoring, violence analysis and support for reconciliation policies."
highlighted: true
order: 4
---
'@

Write-UTF8NoBom 'src/i18n/ui.ts' @'
export const languages = { es: ''ES'', en: ''EN'' } as const;
export const defaultLang = ''es'';
export type Lang = keyof typeof languages;

export const ui = {
  es: {
    ''nav.areas'': ''Áreas'',
    ''nav.projects'': ''Proyectos'',
    ''nav.publications'': ''Publicaciones'',
    ''nav.cv'': ''CV'',
    ''nav.contact'': ''Contacto'',
    ''hero.eyebrow'': ''Consultor independiente · Cali, Colombia'',
    ''hero.title.1'': ''Datos, cartografía y evidencia'',
    ''hero.title.2'': ''para derechos humanos'',
    ''hero.title.3'': ''y construcción de paz.'',
    ''hero.lead'': ''Acompaño a gobiernos, organizaciones sociales y cooperación internacional en el análisis territorial de la violencia, procesos electorales, políticas públicas y monitoreo de derechos.'',
    ''hero.cta.primary'': ''Ver proyectos'',
    ''hero.cta.secondary'': ''Agendar conversación'',
    ''areas.title'': ''Áreas de trabajo'',
    ''projects.title'': ''Proyectos destacados'',
    ''projects.viewAll'': ''Ver todos'',
    ''stack.title'': ''Stack técnico'',
    ''stack.languages'': ''Lenguajes'',
    ''stack.geospatial'': ''Geoespacial'',
    ''stack.visualization'': ''Visualización'',
    ''stack.publishing'': ''Publicación'',
    ''publications.title'': ''Publicaciones recientes'',
    ''publications.archive'': ''Archivo'',
    ''footer.rights'': ''Todos los derechos reservados.''
  },
  en: {
    ''nav.areas'': ''Areas'',
    ''nav.projects'': ''Projects'',
    ''nav.publications'': ''Publications'',
    ''nav.cv'': ''CV'',
    ''nav.contact'': ''Contact'',
    ''hero.eyebrow'': ''Independent consultant · Cali, Colombia'',
    ''hero.title.1'': ''Data, cartography and evidence'',
    ''hero.title.2'': ''for human rights'',
    ''hero.title.3'': ''and peacebuilding.'',
    ''hero.lead'': ''I support governments, civil society organizations and international cooperation in territorial analysis of violence, electoral processes, public policy and rights monitoring.'',
    ''hero.cta.primary'': ''View projects'',
    ''hero.cta.secondary'': ''Schedule a call'',
    ''areas.title'': ''Areas of work'',
    ''projects.title'': ''Featured projects'',
    ''projects.viewAll'': ''View all'',
    ''stack.title'': ''Technical stack'',
    ''stack.languages'': ''Languages'',
    ''stack.geospatial'': ''Geospatial'',
    ''stack.visualization'': ''Visualization'',
    ''stack.publishing'': ''Publishing'',
    ''publications.title'': ''Recent publications'',
    ''publications.archive'': ''Archive'',
    ''footer.rights'': ''All rights reserved.''
  }
} as const;
'@

Write-UTF8NoBom 'src/i18n/utils.ts' @'
import { ui, defaultLang, type Lang } from ''./ui'';

export function getLangFromUrl(url: URL): Lang {
  const [, lang] = url.pathname.split(''/'');
  if (lang in ui) return lang as Lang;
  return defaultLang;
}

export function useTranslations(lang: Lang) {
  return function t(key: keyof typeof ui[''es'']) {
    return ui[lang][key] ?? ui[defaultLang][key];
  };
}

export function localizePath(path: string, lang: Lang): string {
  if (lang === defaultLang) return path;
  return `/${lang}${path}`;
}
'@

Write-UTF8NoBom 'src/layouts/Base.astro' @'
---
import ''../styles/global.css'';
import Header from ''../components/Header.astro'';
import Footer from ''../components/Footer.astro'';
import { getLangFromUrl } from ''../i18n/utils'';

interface Props { title: string; description?: string; }
const { title, description = ''Consultor en analítica, visualización, SIG y derechos humanos.'' } = Astro.props;
const lang = getLangFromUrl(Astro.url);
---
<!doctype html>
<html lang={lang}>
  <head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <meta name="description" content={description} />
    <title>{title}</title>
    <link rel="sitemap" href="/sitemap-index.xml" />
  </head>
  <body>
    <Header />
    <main><slot /></main>
    <Footer />
  </body>
</html>
'@

Write-UTF8NoBom 'src/layouts/Project.astro' @'
---
import Base from ''./Base.astro'';
interface Props { project: any; }
const { project } = Astro.props;
const d = project.data;
---
<Base title={d.title}>
  <article class="max-w-[760px] mx-auto px-7 py-16">
    <div class="eyebrow mb-4">{d.client} · {d.year}</div>
    <h1 class="font-serif text-[40px] leading-[1.1] font-normal mb-6 tracking-tight">{d.title}</h1>
    <p class="text-lg text-[var(--color-ink-soft)] leading-relaxed mb-8">{d.summary}</p>
    <div class="flex gap-2 flex-wrap mb-10 pb-6 border-b border-[var(--color-line)]">
      {d.stack.map((s: string) => (
        <span class="text-[11px] px-2.5 py-1 bg-white border border-[var(--color-line)]">{s}</span>
      ))}
    </div>
    <div class="prose prose-neutral max-w-none font-sans">
      <slot />
    </div>
  </article>
</Base>
'@

Write-UTF8NoBom 'src/components/Header.astro' @'
---
import { getLangFromUrl, useTranslations, localizePath } from ''../i18n/utils'';
import LangSwitcher from ''./LangSwitcher.astro'';
const lang = getLangFromUrl(Astro.url);
const t = useTranslations(lang);
const link = (p: string) => localizePath(p, lang);
---
<header class="flex justify-between items-center px-7 py-5 border-b border-[var(--color-line)]">
  <a href={link(''/'')} class="font-serif text-[15px] font-medium tracking-tight">
    David Zamora Ramírez
  </a>
  <nav class="flex gap-[22px] text-[13px] text-[var(--color-ink-soft)] items-center">
    <a href={`${link(''/'')}#areas`}>{t(''nav.areas'')}</a>
    <a href={`${link(''/'')}#proyectos`}>{t(''nav.projects'')}</a>
    <a href={link(lang === ''en'' ? ''/publications'' : ''/publicaciones'')}>{t(''nav.publications'')}</a>
    <a href={`${link(''/'')}#contacto`}>{t(''nav.contact'')}</a>
    <LangSwitcher />
  </nav>
</header>
'@

Write-UTF8NoBom 'src/components/Footer.astro' @'
---
import { getLangFromUrl, useTranslations } from ''../i18n/utils'';
const lang = getLangFromUrl(Astro.url);
const t = useTranslations(lang);
const year = new Date().getFullYear();
---
<footer id="contacto" class="px-7 py-10 border-t border-[var(--color-line)] text-[13px] text-[var(--color-ink-soft)] flex justify-between flex-wrap gap-4">
  <div>© {year} David Zamora Ramírez. {t(''footer.rights'')}</div>
  <div class="flex gap-5">
    <a href="mailto:david@example.com">Email</a>
    <a href="https://github.com/DavidZamoraR">GitHub</a>
    <a href="https://linkedin.com/in/">LinkedIn</a>
  </div>
</footer>
'@

Write-UTF8NoBom 'src/components/LangSwitcher.astro' @'
---
import { getLangFromUrl } from ''../i18n/utils'';
const lang = getLangFromUrl(Astro.url);
const path = Astro.url.pathname;

const esHref = lang === ''en'' ? path.replace(/^\/en/, '''') || ''/'' : path;
const enHref = lang === ''en'' ? path : `/en${path === ''/'' ? '''' : path}`;
---
<span class="pl-[22px] border-l border-[var(--color-line-strong)] flex gap-3">
  <a href={esHref} class={lang === ''es'' ? ''font-medium text-[var(--color-ink)]'' : ''text-[var(--color-muted)]''}>ES</a>
  <a href={enHref} class={lang === ''en'' ? ''font-medium text-[var(--color-ink)]'' : ''text-[var(--color-muted)]''}>EN</a>
</span>
'@

Write-UTF8NoBom 'src/components/Hero.astro' @'
---
import { getLangFromUrl, useTranslations } from ''../i18n/utils'';
const lang = getLangFromUrl(Astro.url);
const t = useTranslations(lang);
---
<section class="px-7 pt-20 pb-16 max-w-[880px]">
  <div class="eyebrow mb-5">{t(''hero.eyebrow'')}</div>
  <h1 class="font-serif text-[46px] md:text-[52px] leading-[1.08] font-normal mb-5 tracking-tight">
    {t(''hero.title.1'')}<br/>
    {t(''hero.title.2'')}<br/>
    {t(''hero.title.3'')}
  </h1>
  <p class="text-base leading-relaxed text-[var(--color-ink-soft)] max-w-[620px] mb-8">
    {t(''hero.lead'')}
  </p>
  <div class="flex gap-3">
    <a href="#proyectos" class="px-5 py-2.5 bg-[var(--color-ink)] text-[var(--color-cream)] text-[13px]">
      {t(''hero.cta.primary'')} →
    </a>
    <a href="#contacto" class="px-5 py-2.5 border border-[var(--color-ink)] text-[13px]">
      {t(''hero.cta.secondary'')}
    </a>
  </div>
</section>
'@

Write-UTF8NoBom 'src/components/AreasSection.astro' @'
---
import { getCollection } from ''astro:content'';
import { getLangFromUrl, useTranslations } from ''../i18n/utils'';
const lang = getLangFromUrl(Astro.url);
const t = useTranslations(lang);
const areas = (await getCollection(''areas'')).sort((a, b) => a.data.order - b.data.order);
---
<section id="areas" class="px-7 py-12 bg-white border-t border-[var(--color-line)]">
  <div class="flex justify-between items-baseline mb-8">
    <h2 class="font-serif text-[22px] font-medium">{t(''areas.title'')}</h2>
    <span class="text-xs text-[var(--color-muted)]">01 / 04</span>
  </div>
  <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-4 gap-px bg-[var(--color-line)]">
    {areas.map((a) => {
      const title = lang === ''en'' ? a.data.title_en : a.data.title_es;
      const summary = lang === ''en'' ? a.data.summary_en : a.data.summary_es;
      const hl = a.data.highlighted;
      return (
        <article class={`p-6 min-h-[200px] ${hl ? ''bg-[var(--color-cream)]'' : ''bg-white''}`}>
          <div class={`w-7 h-7 flex items-center justify-center font-serif text-[13px] mb-5 border ${hl ? ''bg-[var(--color-accent)] text-[var(--color-cream)] border-[var(--color-accent)]'' : ''border-[var(--color-ink)]''}`}>
            {a.data.number}
          </div>
          <h3 class={`font-serif text-base font-medium mb-2.5 ${hl ? ''text-[var(--color-accent)]'' : ''''}`}>
            {title}
          </h3>
          <p class="text-[13px] leading-[1.55] text-[var(--color-ink-soft)]">{summary}</p>
        </article>
      );
    })}
  </div>
</section>
'@

Write-UTF8NoBom 'src/components/ProjectsSection.astro' @'
---
import { getCollection } from ''astro:content'';
import ProjectCard from ''./ProjectCard.astro'';
import { getLangFromUrl, useTranslations } from ''../i18n/utils'';
const lang = getLangFromUrl(Astro.url);
const t = useTranslations(lang);
const projects = (await getCollection(''projects'', ({ data }) => data.featured))
  .sort((a, b) => a.data.order - b.data.order);
---
<section id="proyectos" class="px-7 py-14 bg-[var(--color-cream)]">
  <div class="flex justify-between items-baseline mb-8">
    <h2 class="font-serif text-[22px] font-medium">{t(''projects.title'')}</h2>
    <span class="text-xs text-[var(--color-muted)]">{t(''projects.viewAll'')} →</span>
  </div>
  <div class="grid grid-cols-1 md:grid-cols-2 gap-5">
    {projects.map((p) => <ProjectCard project={p} />)}
  </div>
</section>
'@

Write-UTF8NoBom 'src/components/ProjectCard.astro' @'
---
import { localizePath, getLangFromUrl } from ''../i18n/utils'';
interface Props { project: any; }
const { project } = Astro.props;
const lang = getLangFromUrl(Astro.url);
const href = localizePath(`/${lang === ''en'' ? ''projects'' : ''proyectos''}/${project.id}`, lang);
---
<a href={href} class="block bg-white group">
  <div class="h-[170px] relative overflow-hidden" style="background: linear-gradient(135deg, #C4B5A0 0%, #8B5A2B 100%);">
    {project.data.thumbnail && (
      <img src={project.data.thumbnail} alt={project.data.title} class="w-full h-full object-cover" />
    )}
    <div class="absolute top-3 left-3 bg-white px-2.5 py-1 text-[10px] tracking-[1px] uppercase">
      {project.data.areas?.join('' · '')}
    </div>
    <div class="absolute bottom-3 right-3 text-[11px] text-white/85">{project.data.year}</div>
  </div>
  <div class="p-5">
    <h3 class="font-serif text-[17px] font-medium mb-2 leading-snug">{project.data.title}</h3>
    <p class="text-[13px] leading-[1.55] text-[var(--color-ink-soft)] mb-3.5">{project.data.summary}</p>
    <div class="flex gap-1.5 flex-wrap">
      <span class="text-[11px] px-2 py-0.5 bg-[var(--color-cream)]">{project.data.client}</span>
      {project.data.stack.slice(0, 2).map((s: string) => (
        <span class="text-[11px] px-2 py-0.5 bg-[var(--color-cream)]">{s}</span>
      ))}
    </div>
  </div>
</a>
'@

Write-UTF8NoBom 'src/components/StackSection.astro' @'
---
import { getLangFromUrl, useTranslations } from ''../i18n/utils'';
const lang = getLangFromUrl(Astro.url);
const t = useTranslations(lang);
const stacks = [
  { key: ''languages'', items: ''Python · R · SQL · JavaScript'' },
  { key: ''geospatial'', items: ''QGIS · ArcGIS · PostGIS · GeoPandas · Leaflet'' },
  { key: ''visualization'', items: ''Plotly · D3 · Observable · PowerBI · Tableau'' },
  { key: ''publishing'', items: ''Quarto · Astro · GitHub Actions'' }
] as const;
---
<section class="px-7 py-14 bg-white border-t border-[var(--color-line)]">
  <h2 class="font-serif text-[22px] font-medium mb-7">{t(''stack.title'')}</h2>
  <div class="grid grid-cols-2 md:grid-cols-4 gap-8">
    {stacks.map(({ key, items }) => (
      <div>
        <div class="eyebrow mb-3 border-b border-[var(--color-accent)] pb-1.5">
          {t(`stack.${key}` as any)}
        </div>
        <div class="text-[13px] leading-[1.9] text-[var(--color-ink-soft)]">{items}</div>
      </div>
    ))}
  </div>
</section>
'@

Write-UTF8NoBom 'src/components/PublicationsSection.astro' @'
---
import { getCollection } from ''astro:content'';
import { getLangFromUrl, useTranslations } from ''../i18n/utils'';
const lang = getLangFromUrl(Astro.url);
const t = useTranslations(lang);
const pubs = (await getCollection(''publications''))
  .sort((a, b) => b.data.year - a.data.year)
  .slice(0, 3);
const kindLabel = (k: string) =>
  ({ article: lang === ''en'' ? ''Article'' : ''Artículo'',
     report: lang === ''en'' ? ''Report'' : ''Reporte'',
     chapter: lang === ''en'' ? ''Chapter'' : ''Capítulo'',
     book: lang === ''en'' ? ''Book'' : ''Libro'' } as any)[k];
---
<section class="px-7 py-14 bg-[var(--color-ink)] text-[var(--color-cream)]">
  <div class="flex justify-between items-baseline mb-7">
    <h2 class="font-serif text-[22px] font-medium text-[var(--color-cream)]">{t(''publications.title'')}</h2>
    <span class="text-xs text-[var(--color-accent-soft)]">{t(''publications.archive'')} →</span>
  </div>
  <div class="grid grid-cols-1 md:grid-cols-3 gap-6">
    {pubs.map((p) => (
      <article class="border-t border-white/20 pt-4">
        <div class="text-[11px] text-[var(--color-accent-soft)] mb-2">
          {kindLabel(p.data.kind)} · {p.data.year}
        </div>
        <h3 class="font-serif text-[15px] leading-snug mb-2.5">
          {p.data.url ? <a href={p.data.url}>{p.data.title}</a> : p.data.title}
        </h3>
        <div class="text-xs text-[var(--color-accent-soft)]">{p.data.venue}</div>
      </article>
    ))}
  </div>
</section>
'@

Write-UTF8NoBom 'src/pages/index.astro' @'
---
import Base from ''../layouts/Base.astro'';
import Hero from ''../components/Hero.astro'';
import AreasSection from ''../components/AreasSection.astro'';
import ProjectsSection from ''../components/ProjectsSection.astro'';
import StackSection from ''../components/StackSection.astro'';
import PublicationsSection from ''../components/PublicationsSection.astro'';
---
<Base title="David Zamora Ramírez — Datos, cartografía y DDHH">
  <Hero />
  <AreasSection />
  <ProjectsSection />
  <StackSection />
  <PublicationsSection />
</Base>
'@

Write-UTF8NoBom 'src/pages/proyectos/[slug].astro' @'
---
import { getCollection, render } from ''astro:content'';
import Project from ''../../layouts/Project.astro'';

export async function getStaticPaths() {
  const projects = await getCollection(''projects'');
  return projects.map((p) => ({ params: { slug: p.id }, props: { project: p } }));
}
const { project } = Astro.props;
const { Content } = await render(project);
---
<Project project={project}>
  <Content />
</Project>
'@

Write-UTF8NoBom 'src/pages/publicaciones/index.astro' @'
---
import Base from ''../../layouts/Base.astro'';
import { getCollection } from ''astro:content'';
const pubs = (await getCollection(''publications'')).sort((a, b) => b.data.year - a.data.year);
---
<Base title="Publicaciones — David Zamora Ramírez">
  <section class="max-w-[760px] mx-auto px-7 py-16">
    <h1 class="font-serif text-[40px] font-normal mb-10">Publicaciones</h1>
    <ul class="divide-y divide-[var(--color-line)]">
      {pubs.map((p) => (
        <li class="py-5">
          <div class="eyebrow mb-1.5">{p.data.kind} · {p.data.year}</div>
          <h2 class="font-serif text-[18px] mb-1">
            {p.data.url ? <a href={p.data.url}>{p.data.title}</a> : p.data.title}
          </h2>
          <div class="text-[13px] text-[var(--color-muted)]">{p.data.venue}</div>
        </li>
      ))}
    </ul>
  </section>
</Base>
'@

Write-UTF8NoBom 'src/pages/en/index.astro' @'
---
import Base from ''../../layouts/Base.astro'';
import Hero from ''../../components/Hero.astro'';
import AreasSection from ''../../components/AreasSection.astro'';
import ProjectsSection from ''../../components/ProjectsSection.astro'';
import StackSection from ''../../components/StackSection.astro'';
import PublicationsSection from ''../../components/PublicationsSection.astro'';
---
<Base title="David Zamora Ramírez — Data, cartography and human rights">
  <Hero />
  <AreasSection />
  <ProjectsSection />
  <StackSection />
  <PublicationsSection />
</Base>
'@

Write-UTF8NoBom 'src/pages/en/projects/[slug].astro' @'
---
import { getCollection, render } from ''astro:content'';
import Project from ''../../../layouts/Project.astro'';

export async function getStaticPaths() {
  const projects = await getCollection(''projects'');
  return projects.map((p) => ({ params: { slug: p.id }, props: { project: p } }));
}
const { project } = Astro.props;
const { Content } = await render(project);
---
<Project project={project}>
  <Content />
</Project>
'@

Write-UTF8NoBom 'src/pages/en/publications/index.astro' @'
---
import Base from ''../../../layouts/Base.astro'';
import { getCollection } from ''astro:content'';
const pubs = (await getCollection(''publications'')).sort((a, b) => b.data.year - a.data.year);
---
<Base title="Publications — David Zamora Ramírez">
  <section class="max-w-[760px] mx-auto px-7 py-16">
    <h1 class="font-serif text-[40px] font-normal mb-10">Publications</h1>
    <ul class="divide-y divide-[var(--color-line)]">
      {pubs.map((p) => (
        <li class="py-5">
          <div class="eyebrow mb-1.5">{p.data.kind} · {p.data.year}</div>
          <h2 class="font-serif text-[18px] mb-1">
            {p.data.url ? <a href={p.data.url}>{p.data.title}</a> : p.data.title}
          </h2>
          <div class="text-[13px] text-[var(--color-muted)]">{p.data.venue}</div>
        </li>
      ))}
    </ul>
  </section>
</Base>
'@

Write-UTF8NoBom 'src/styles/global.css' @'
@import "tailwindcss";
@import "@fontsource-variable/inter";
@import "@fontsource/fraunces/400.css";
@import "@fontsource/fraunces/500.css";

@theme {
  --color-cream: #F5F2EC;
  --color-ink: #1A1A1A;
  --color-ink-soft: #3A3A3A;
  --color-muted: #8A8A8A;
  --color-accent: #8B5A2B;
  --color-accent-soft: #A89680;
  --color-line: rgba(0, 0, 0, 0.08);
  --color-line-strong: rgba(0, 0, 0, 0.15);

  --font-serif: "Fraunces", Georgia, serif;
  --font-sans: "Inter Variable", system-ui, sans-serif;
}

html { background: var(--color-cream); color: var(--color-ink); }
body { font-family: var(--font-sans); font-feature-settings: "ss01", "cv11"; }

.font-serif { font-family: var(--font-serif); font-variation-settings: "SOFT" 30, "WONK" 0; }

.eyebrow {
  font-size: 11px; letter-spacing: 1.5px; text-transform: uppercase;
  color: var(--color-accent); font-weight: 500;
}

a { color: inherit; text-decoration: none; }
a:hover { opacity: 0.7; transition: opacity .2s; }

::selection { background: var(--color-ink); color: var(--color-cream); }
'@

Write-Host ''
Write-Host 'Listo. 35 archivos escritos.' -ForegroundColor Cyan
Write-Host 'Siguiente paso: npm install' -ForegroundColor Yellow