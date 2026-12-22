import type { Metadata } from "next";
import { notFound } from "next/navigation";
import {
  getAlternateUrls,
  getPageWithTranslation,
  getPosts,
} from "@/src/lib/mockRepository";
import { buildLocalizedPath, isLocale } from "@/src/lib/i18n";
import NewsListClient, { type NewsListRow } from "./NewsListClient";
import type { LocaleCode } from "@/src/lib/types";
import { marketLabel } from "@/src/lib/markets";
import { isKnowledgeIndustry, isKnowledgeKind, parseTopics } from "@/src/lib/knowledge";
import { getIndustryMap } from "@/src/lib/postIndustry";
import { Suspense } from "react";
import { brandTitle } from "@/src/lib/seoTitle";

interface Props {
  params: Promise<{ locale: string }>;
}

export async function generateMetadata({ params }: Props): Promise<Metadata> {
  const { locale } = await params;
  if (!isLocale(locale)) return {};
  const page = await getPageWithTranslation("news", locale as LocaleCode);
  if (!page) return {};
  return {
    title: brandTitle(page.translation.meta_title, page.translation.title),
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

  const [root, posts, industries] = await Promise.all([
    getPageWithTranslation("news", code),
    getPosts("news", code),
    getIndustryMap("news"),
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
    marketCode: p.market ?? "",
    kind: isKnowledgeKind(p.kind) ? p.kind : "",
    industry: isKnowledgeIndustry(industries.get(p.slug)) ? (industries.get(p.slug) as string) : "",
    topics: parseTopics(p.topics),
    // 카드 이미지: 썸네일 → 본문 첫 이미지 (첫 장만 표시). 없으면 기본 이미지.
    images: Array.from(
      new Set(
        [p.thumbnail, ...Array.from(p.content.matchAll(/<img[^>]+src=["']([^"']+)["']/gi), (m) => m[1])].filter(
          (x): x is string => !!x,
        ),
      ),
    ).slice(0, 5),
  }));


  return (
    <Suspense>
      <NewsListClient
        rows={rows}
        locale={code}
        head={{
          homeHref: buildLocalizedPath(code, "/"),
          title: root.translation.title,
          subtitle: root.translation.subtitle ?? "",
        }}
      />
    </Suspense>
  );
}
