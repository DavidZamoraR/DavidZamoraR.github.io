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