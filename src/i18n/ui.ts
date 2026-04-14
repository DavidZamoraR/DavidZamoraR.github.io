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