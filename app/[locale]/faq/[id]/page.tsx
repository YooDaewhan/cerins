import type { Metadata } from "next";
import JsonLd, { breadcrumbList } from "@/components/JsonLd";
import { notFound, redirect } from "next/navigation";
import Link from "next/link";
import PageHero from "@/components/PageHero";
import {
  buildLocalizedPath,
  getPostBySlug,
  getPageWithTranslation,
  getPosts,
} from "@/src/lib/mockRepository";
import { isLocale } from "@/src/lib/i18n";
import type { LocaleCode } from "@/src/lib/types";
import { brandTitle } from "@/src/lib/seoTitle";

export const dynamic = "force-dynamic";

interface Props {
  params: Promise<{ locale: string; id: string }>;
}

export async function generateMetadata({ params }: Props): Promise<Metadata> {
  const { locale, id } = await params;
  if (!isLocale(locale)) return {};
  const post = await getPostBySlug("faq", id, locale as LocaleCode);
  if (!post) return {};
  return {
    title: brandTitle(post.title),
    description: post.summary,
  };
}

export default async function FaqDetailPage({ params }: Props) {
  const { locale, id } = await params;
  if (!isLocale(locale)) notFound();
  const code = locale as LocaleCode;

  // Câu hỏi chưa có bản dịch ngôn ngữ này -> về danh sách Hỏi Đáp (không hiện bản tiếng Hàn)
  const item = await getPostBySlug("faq", id, code);
  if (!item) redirect(buildLocalizedPath(code, "/faq"));

  const allPosts = await getPosts("faq", item.locale);
  const idx = allPosts.findIndex((p) => p.id === item.id);
  const prev = allPosts[idx + 1] ?? null;
  const next = allPosts[idx - 1] ?? null;
  const root = await getPageWithTranslation("faq", code);

  return (
    <>
      {/* 0208: BreadcrumbList giống đường dẫn hiển thị (Home / FAQ / câu hỏi) */}
      <JsonLd
        data={{
          "@context": "https://schema.org",
          ...breadcrumbList([
            { name: "Home", path: buildLocalizedPath(code, "/") },
            { name: "FAQ", path: buildLocalizedPath(code, "/faq") },
            { name: item.title },
          ]),
        }}
      />
      <PageHero
        title={root?.translation.title ?? "FAQ"}
        subtitle={root?.translation.subtitle}
        breadcrumb="FAQ"
        tall
        image={root?.translation.hero_image}
      />

      <div className="max-w-4xl mx-auto px-4 sm:px-6 lg:px-8 py-14">
        <nav className="flex items-center gap-2 text-xs text-gray-400 mb-8">
          <Link href={buildLocalizedPath(code, "/")} className="hover:text-(--brand) transition">Home</Link>
          <span>/</span>
          <Link href={buildLocalizedPath(code, "/faq")} className="hover:text-(--brand) transition">FAQ</Link>
          <span>/</span>
          <span className="text-gray-600 truncate max-w-xs">{item.title}</span>
        </nav>

        <div className="qa open qa-detail">
          <h1 className="qa-sum">
            <span className="qb">Q</span>
            <span className="qt">{item.title}</span>
          </h1>
          <div className="qa-body">
            <div className="bub a">
              <span className="badge">A</span>
              <div
                className="post-content"
                dangerouslySetInnerHTML={{ __html: item.content || `<p>${item.summary}</p>` }}
              />
            </div>
          </div>
        </div>

        <div className="mt-8 grid grid-cols-1 sm:grid-cols-2 gap-4">
          {prev ? (
            <Link
              href={buildLocalizedPath(code, `/faq/${prev.slug}`)}
              className="flex flex-col gap-1 border border-gray-200 rounded-lg p-4 hover:border-(--brand) hover:shadow-sm transition group"
            >
              <span className="text-xs text-gray-400 flex items-center gap-1">
                <svg className="w-3.5 h-3.5" fill="none" viewBox="0 0 24 24" stroke="currentColor">
                  <path strokeLinecap="round" strokeLinejoin="round" strokeWidth={2} d="M15 19l-7-7 7-7" />
                </svg>
                Previous Question
              </span>
              <span className="text-sm font-semibold text-(--brand) group-hover:text-[#c9a84c] transition-colors line-clamp-2">
                {prev.title}
              </span>
            </Link>
          ) : <div />}

          {next ? (
            <Link
              href={buildLocalizedPath(code, `/faq/${next.slug}`)}
              className="flex flex-col gap-1 border border-gray-200 rounded-lg p-4 hover:border-(--brand) hover:shadow-sm transition group text-right ml-auto w-full"
            >
              <span className="text-xs text-gray-400 flex items-center gap-1 justify-end">
                Next Question
                <svg className="w-3.5 h-3.5" fill="none" viewBox="0 0 24 24" stroke="currentColor">
                  <path strokeLinecap="round" strokeLinejoin="round" strokeWidth={2} d="M9 5l7 7-7 7" />
                </svg>
              </span>
              <span className="text-sm font-semibold text-(--brand) group-hover:text-[#c9a84c] transition-colors line-clamp-2">
                {next.title}
              </span>
            </Link>
          ) : <div />}
        </div>

        <div className="mt-6 text-center">
          <Link
            href={buildLocalizedPath(code, "/faq")}
            className="inline-flex items-center gap-1.5 text-sm font-semibold text-(--brand) border border-(--brand) rounded px-5 py-2 hover:bg-(--brand) hover:text-white transition"
          >
            ← View All FAQ
          </Link>
        </div>
      </div>
    </>
  );
}
