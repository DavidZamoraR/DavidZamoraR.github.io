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