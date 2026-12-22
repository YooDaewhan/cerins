import type { Metadata } from "next";
import JsonLd, { plainText } from "@/components/JsonLd";
import { notFound } from "next/navigation";
import {
  getAlternateUrls,
  getPageWithTranslation,
  getPosts,
} from "@/src/lib/mockRepository";
import { isLocale } from "@/src/lib/i18n";
import PageHero from "@/components/PageHero";
import FaqListClient, { type FaqListRow } from "./FaqListClient";
import type { LocaleCode } from "@/src/lib/types";
import { brandTitle } from "@/src/lib/seoTitle";

interface Props {
  params: Promise<{ locale: string }>;
}

export async function generateMetadata({ params }: Props): Promise<Metadata> {
  const { locale } = await params;
  if (!isLocale(locale)) return {};
  const page = await getPageWithTranslation("faq", locale as LocaleCode);
  if (!page) return {};
  return {
    title: brandTitle(page.translation.meta_title, page.translation.title),
    description: page.translation.meta_description,
    alternates: {
      languages: Object.fromEntries(
        (await getAlternateUrls("faq")).map((a) => [a.locale, a.url]),
      ),
    },
  };
}

export default async function FaqListPage({ params }: Props) {
  const { locale } = await params;
  if (!isLocale(locale)) notFound();
  const code = locale as LocaleCode;

  const [root, posts] = await Promise.all([
    getPageWithTranslation("faq", code),
    getPosts("faq", code),
  ]);
  if (!root) notFound();

  const rows: FaqListRow[] = posts.map((p) => ({
    id: p.id,
    slug: p.slug,
    title: p.title,
    summary: p.summary,
    content: p.content,
    category: p.category ?? null,
    published_at: p.published_at,
    author: p.author ?? "CERINS",
  }));

  // 0208: JSON-LD FAQPage = các câu hỏi đang hiện trên trang (câu trả lời dạng chữ thuần)
  const faqLd = {
    "@context": "https://schema.org",
    "@type": "FAQPage",
    inLanguage: code,
    mainEntity: rows
      .map((r) => ({ q: r.title, a: plainText(r.content) || (r.summary ?? "") }))
      .filter((x) => x.q && x.a)
      .map((x) => ({ "@type": "Question", name: x.q, acceptedAnswer: { "@type": "Answer", text: x.a } })),
  };

  return (
    <>
      <JsonLd data={faqLd} />
      <PageHero
        title={root.translation.title}
        subtitle={root.translation.subtitle}
        breadcrumb="FAQ"
        tall
        image={root.translation.hero_image}
      />
      <FaqListClient rows={rows} locale={code} />
    </>
  );
}
