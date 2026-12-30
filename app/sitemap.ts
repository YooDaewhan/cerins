import type { MetadataRoute } from "next";
import {
  getEnabledLocales,
  getPosts,
  listPublishedPages,
  LOCALE_ONLY_PAGES,
  urlForPage,
} from "@/src/lib/mockRepository";
import { buildLocalizedPath } from "@/src/lib/i18n";
import { SITE_URL } from "@/src/lib/site";
import { COLLAB_TEXT } from "@/src/lib/libraryText";
import { TOOL_LOCALES } from "@/src/lib/tools";
import { visibleTools } from "@/src/lib/toolsServer";

export default async function sitemap(): Promise<MetadataRoute.Sitemap> {
  const [locales, pages] = await Promise.all([getEnabledLocales(), listPublishedPages()]);
  const localeCodes = locales.map((l) => l.code);
  // 0170: mỗi ngôn ngữ chỉ liệt kê bài đã có bản dịch (trước lấy danh sách bài tiếng Hàn cho cả 7 ngôn ngữ → /ru/news/... hiện chữ Hàn)
  const postsByLocale = await Promise.all(localeCodes.map(async (code) => ({ code, posts: await getPosts("news", code) })));

  const slugById = new Map(pages.map((p) => [p.id, p.slug]));
  const parentSlugOf = (p: typeof pages[number]) =>
    p.parent_id != null ? slugById.get(p.parent_id) ?? null : null;

  const localesFor = (slug: string) =>
    LOCALE_ONLY_PAGES[slug] ? locales.filter((l) => LOCALE_ONLY_PAGES[slug].includes(l.code)) : locales;
  const pageEntries: MetadataRoute.Sitemap = pages.flatMap((p) =>
    localesFor(p.slug).map((l) => ({
      url: SITE_URL + urlForPage(p, l.code, parentSlugOf(p)),
      lastModified: new Date(p.updated_at),
      alternates: {
        languages: Object.fromEntries(
          localesFor(p.slug).map((alt) => [alt.code, SITE_URL + urlForPage(p, alt.code, parentSlugOf(p))]),
        ),
      },
    })),
  );

  // 0206: hreflang cho bài viết = các ngôn ngữ có cùng slug
  const postLocales = new Map<string, string[]>();
  for (const { code, posts } of postsByLocale)
    for (const post of posts) postLocales.set(post.slug, [...(postLocales.get(post.slug) ?? []), code]);
  const postEntries: MetadataRoute.Sitemap = postsByLocale.flatMap(({ code, posts }) =>
    posts.map((post) => ({
      url: SITE_URL + buildLocalizedPath(code, `/news/${post.slug}`),
      lastModified: new Date(post.updated_at),
      alternates: {
        languages: Object.fromEntries(
          (postLocales.get(post.slug) ?? [code]).map((alt) => [
            alt,
            SITE_URL + buildLocalizedPath(alt as typeof code, `/news/${post.slug}`),
          ]),
        ),
      },
    })),
  );

  // 0207: Thư Viện (7 ngôn ngữ đều có video + tài liệu) và Tuyển Dụng (chỉ ngôn ngữ có khung cộng tác viên hoặc tin tuyển dụng)
  const jobsByLocale = await Promise.all(localeCodes.map(async (code) => ({ code, n: (await getPosts("jobs", code).catch(() => [])).length })));
  const careerCodes = jobsByLocale.filter(({ code, n }) => n > 0 || COLLAB_TEXT[code]).map(({ code }) => code);
  const fixed = (path: string, codes: typeof localeCodes): MetadataRoute.Sitemap =>
    codes.map((code) => ({
      url: SITE_URL + buildLocalizedPath(code, path),
      alternates: { languages: Object.fromEntries(codes.map((alt) => [alt, SITE_URL + buildLocalizedPath(alt, path)])) },
    }));

  // 0259: Công Cụ Tra Cứu (chỉ VI, EN) + trang riêng từng công cụ đang hiện
  const toolCodes = localeCodes.filter((c) => (TOOL_LOCALES as string[]).includes(c));
  const toolEntries = [
    ...fixed("/tools", toolCodes),
    ...(await visibleTools()).flatMap((t) => fixed(`/tools/${t.slug}`, toolCodes)),
  ];

  return [...pageEntries, ...fixed("/library", localeCodes), ...fixed("/careers", careerCodes), ...toolEntries, ...postEntries];
}
