import type { Metadata } from "next";
import { notFound } from "next/navigation";
import {
  getAlternateUrls,
  getPageWithTranslation,
  getPosts,
} from "@/src/lib/mockRepository";
import { buildLocalizedPath, isLocale } from "@/src/lib/i18n";
import Link from "next/link";
import NewsListClient, { type NewsListRow } from "./NewsListClient";
import type { LocaleCode } from "@/src/lib/types";
import { marketLabel } from "@/src/lib/markets";
import { NEWS_UI, isKnowledgeKind, parseTopics, readingMinutes } from "@/src/lib/knowledge";
import { Suspense } from "react";

interface Props {
  params: Promise<{ locale: string }>;
}

export async function generateMetadata({ params }: Props): Promise<Metadata> {
  const { locale } = await params;
  if (!isLocale(locale)) return {};
  const page = await getPageWithTranslation("news", locale as LocaleCode);
  if (!page) return {};
  return {
    title: page.translation.meta_title,
    description: page.translation.meta_description,
    alternates: {
      languages: Object.fromEntries(
        (await getAlternateUrls("news")).map((a) => [a.locale, a.url]),
      ),
    },
  };
}

export default async function NewsListPage({ params }: Props) {
  const { locale } = await params;
  if (!isLocale(locale)) notFound();
  const code = locale as LocaleCode;

  const [root, posts] = await Promise.all([
    getPageWithTranslation("news", code),
    getPosts("news", code),
  ]);
  if (!root) notFound();

  const rows: NewsListRow[] = posts.map((p) => ({
    id: p.id,
    slug: p.slug,
    title: p.title,
    summary: p.summary,
    published_at: p.published_at,
    author: p.author ?? "CERINS",
    category:
      p.category === "regulation" || p.category === "other" || p.category === "knowledge" ? p.category : "company",
    market: marketLabel(p.market, code),
    kind: isKnowledgeKind(p.kind) ? p.kind : "",
    topics: parseTopics(p.topics),
    minutes: p.category === "knowledge" ? readingMinutes(p.content, code) : 0,
    // 카드 이미지: 썸네일 → 본문 첫 이미지 (첫 장만 표시). 없으면 기본 이미지.
    images: Array.from(
      new Set(
        [p.thumbnail, ...Array.from(p.content.matchAll(/<img[^>]+src=["']([^"']+)["']/gi), (m) => m[1])].filter(
          (x): x is string => !!x,
        ),
      ),
    ).slice(0, 5),
  }));

  const u = NEWS_UI[code] ?? NEWS_UI.en;

  return (
    <>
      <div className="bg-white">
        <div className="max-w-6xl mx-auto px-4 sm:px-6 lg:px-8 pt-8">
          <nav className="flex items-center gap-2 text-xs text-gray-400 mb-4">
            <Link href={buildLocalizedPath(code, "/")} className="hover:text-(--brand) transition">{u.home}</Link>
            <span>/</span>
            <span className="text-gray-600">{u.news}</span>
          </nav>
          <h1 className="text-2xl sm:text-3xl font-bold text-[#13233f]">{root.translation.title}</h1>
          {root.translation.subtitle && <p className="mt-2 text-sm text-gray-500">{root.translation.subtitle}</p>}
        </div>
      </div>
      <Suspense>
        <NewsListClient rows={rows} locale={code} />
      </Suspense>
    </>
  );
}
