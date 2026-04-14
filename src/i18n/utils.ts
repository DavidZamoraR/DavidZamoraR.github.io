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