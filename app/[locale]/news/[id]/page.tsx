import type { Metadata } from "next";
import { splitNewsMedia } from "@/src/lib/newsContent";
import NewsGallery from "@/components/NewsGallery";
import { notFound } from "next/navigation";
import Link from "next/link";
import PageHero from "@/components/PageHero";
import {
  buildLocalizedPath,
  getPostBySlug,
  getPosts,
} from "@/src/lib/mockRepository";
import { isLocale } from "@/src/lib/i18n";
import type { LocaleCode } from "@/src/lib/types";
import { siteText } from "@/src/lib/siteText";
import { marketLabel } from "@/src/lib/markets";
import { NEWS_UI, kindLabel, parseTopics, readingMinutes } from "@/src/lib/knowledge";

export const dynamic = "force-dynamic";

interface Props {
  params: Promise<{ locale: string; id: string }>;
}

export async function generateMetadata({ params }: Props): Promise<Metadata> {
  const { locale, id } = await params;
  if (!isLocale(locale)) return {};
  const post =
    (await getPostBySlug("news", id, locale as LocaleCode)) ??
    (await getPostBySlug("news", id, "ko"));
  if (!post) return {};
  return {
    title: `${post.title} — CERINS News`,
    description: post.summary,
  };
}

export default async function NewsDetailPage({ params }: Props) {
  const { locale, id } = await params;
  if (!isLocale(locale)) notFound();
  const code = locale as LocaleCode;
  const t = siteText(code).common;

  const item =
    (await getPostBySlug("news", id, code)) ??
    (await getPostBySlug("news", id, "ko"));
  if (!item) notFound();

  const allPosts = await getPosts("news", item.locale);
  const idx = allPosts.findIndex((p) => p.id === item.id);
  const prev = allPosts[idx + 1] ?? null;
  const next = allPosts[idx - 1] ?? null;
  const nt = siteText(code).news;
  const u = NEWS_UI[code] ?? NEWS_UI.en;
  const isKnowledge = item.category === "knowledge";
  // Kiến Thức: tác giả luôn là "CERINS Teams"
  const author = isKnowledge ? u.author : item.author ?? "CERINS";
  const mkt = marketLabel(item.market, code);
  const gallery = splitNewsMedia(item.content, item.title, item.thumbnail);
  const catText =
    item.category === "regulation"
      ? nt.catRegulation
      : item.category === "other"
        ? nt.catOther
        : isKnowledge
          ? u.catKnowledge
          : nt.catCompany;

  // Kiến Thức: mục lục từ các thẻ <h2>, thời gian đọc, bài liên quan
  const toc: { id: string; text: string }[] = [];
  let body = gallery.body;
  if (isKnowledge) {
    let n = 0;
    body = body.replace(/<h2([^>]*)>([\s\S]*?)<\/h2>/gi, (_m, attrs: string, inner: string) => {
      n += 1;
      const id = `muc-${n}`;
      const text = inner.replace(/<[^>]+>/g, "").trim();
      if (text) toc.push({ id, text });
      const cleaned = attrs.replace(/\sid=["'][^"']*["']/i, "");
      return `<h2 id="${id}"${cleaned}>${inner}</h2>`;
    });
  }
  const minutes = isKnowledge ? readingMinutes(item.content, code) : 0;
  const myTopics = parseTopics(item.topics);
  const related = isKnowledge
    ? allPosts
        .filter((p) => p.id !== item.id && p.category === "knowledge")
        .map((p) => ({
          p,
          score:
            parseTopics(p.topics).filter((x) => myTopics.includes(x)).length * 2 + (p.kind && p.kind === item.kind ? 1 : 0),
        }))
        .sort((a, b) => b.score - a.score)
        .slice(0, 3)
        .map((x) => x.p)
    : [];

  return (
    <>
      <PageHero
        title="News Room"
        subtitle={item.published_at}
        breadcrumb="News"
        image={item.thumbnail}
      />

      <div className="max-w-4xl mx-auto px-4 sm:px-6 lg:px-8 py-14">
        <nav className="flex items-center gap-2 text-xs text-gray-400 mb-8">
          <Link href={buildLocalizedPath(code, "/")} className="hover:text-(--brand) transition">Home</Link>
          <span>/</span>
          <Link href={buildLocalizedPath(code, "/news")} className="hover:text-(--brand) transition">News</Link>
          <span>/</span>
          <span className="text-gray-600 truncate max-w-xs">{item.title}</span>
        </nav>

        <article className="bg-white border border-gray-100 rounded-xl shadow-sm overflow-hidden">
          <div className="border-b border-gray-100 px-8 py-6">
            <div className="flex flex-wrap items-center gap-2 mb-3">
              <span
                className={`text-xs font-semibold px-2.5 py-0.5 rounded ${
                  item.category === "regulation"
                    ? "bg-[#E2014C] text-white"
                    : item.category === "other"
                      ? "bg-gray-500 text-white"
                      : isKnowledge
                        ? "bg-[#f6efdc] text-[#8a6d1f]"
                        : "bg-[#efeee8] text-[#4C4C3C]"
                }`}
              >
                {catText}
              </span>
              {isKnowledge && kindLabel(item.kind, code) && (
                <span className="text-xs font-semibold border border-[#8a6d1f] text-[#8a6d1f] px-2.5 py-0.5 rounded">
                  {kindLabel(item.kind, code)}
                </span>
              )}
              {myTopics.map((x) => (
                <span key={x} className="text-xs text-gray-500 bg-gray-100 px-2 py-0.5 rounded">#{x}</span>
              ))}
              {mkt && (
                <span className="text-xs font-semibold bg-[#4C4C3C] text-white px-2.5 py-0.5 rounded">{mkt}</span>
              )}
            </div>
            <h1 className="text-xl sm:text-2xl font-bold text-(--brand) leading-snug mb-4">
              {item.title}
            </h1>
            <div className="flex flex-wrap items-center gap-4 text-sm text-gray-400">
              <span className="flex items-center gap-1.5">
                <svg className="w-4 h-4" fill="none" viewBox="0 0 24 24" stroke="currentColor">
                  <path strokeLinecap="round" strokeLinejoin="round" strokeWidth={1.5} d="M16 7a4 4 0 11-8 0 4 4 0 018 0zM12 14a7 7 0 00-7 7h14a7 7 0 00-7-7z" />
                </svg>
                {author}
              </span>
              <span className="flex items-center gap-1.5">
                <svg className="w-4 h-4" fill="none" viewBox="0 0 24 24" stroke="currentColor">
                  <path strokeLinecap="round" strokeLinejoin="round" strokeWidth={1.5} d="M8 7V3m8 4V3m-9 8h10M5 21h14a2 2 0 002-2V7a2 2 0 00-2-2H5a2 2 0 00-2 2v12a2 2 0 002 2z" />
                </svg>
                {item.published_at}
              </span>
              {minutes > 0 && (
                <span className="flex items-center gap-1.5">
                  <svg className="w-4 h-4" fill="none" viewBox="0 0 24 24" stroke="currentColor">
                    <path strokeLinecap="round" strokeLinejoin="round" strokeWidth={1.5} d="M12 8v4l3 3m6-3a9 9 0 11-18 0 9 9 0 0118 0z" />
                  </svg>
                  {u.minRead(minutes)}
                </span>
              )}
            </div>
          </div>

          <div className="px-8 py-8">
            <NewsGallery media={gallery.media} title={item.title} placeholder={catText} />
            {toc.length >= 2 && (
              <nav className="mb-8 border border-gray-200 bg-[#faf9f6] px-5 py-4">
                <div className="text-xs font-semibold uppercase tracking-wide text-gray-500 mb-2">{u.toc}</div>
                <ol className="list-decimal pl-5 space-y-1 text-[15px]">
                  {toc.map((h) => (
                    <li key={h.id}>
                      <a href={`#${h.id}`} className="text-[#4C4C3C] hover:text-[#E2014C]">{h.text}</a>
                    </li>
                  ))}
                </ol>
              </nav>
            )}
            <div
              lang={code} className={`post-content news-body ${code === "zh" || code === "ja" ? "cjk " : ""}text-gray-700 leading-relaxed text-base`}
              dangerouslySetInnerHTML={{ __html: body }}
            />
          </div>
        </article>

        {related.length > 0 && (
          <section className="mt-10">
            <h2 className="text-lg font-bold text-gray-900 mb-4">{u.related}</h2>
            <div className="grid grid-cols-1 sm:grid-cols-3 gap-4">
              {related.map((r) => (
                <Link
                  key={r.id}
                  href={buildLocalizedPath(code, `/news/${r.slug}`)}
                  className="block border border-gray-200 p-4 hover:border-[#4C4C3C] transition"
                >
                  <span className="text-[11px] font-semibold uppercase tracking-wide text-[#8a6d1f]">
                    {kindLabel(r.kind, code) || u.catKnowledge}
                  </span>
                  <span className="mt-1 block text-sm font-semibold text-gray-900 line-clamp-3">{r.title}</span>
                </Link>
              ))}
            </div>
          </section>
        )}

        <div className="mt-8 grid grid-cols-1 sm:grid-cols-2 gap-4">
          {prev ? (
            <Link
              href={buildLocalizedPath(code, `/news/${prev.slug}`)}
              className="flex flex-col gap-1 border border-gray-200 rounded-lg p-4 hover:border-(--brand) hover:shadow-sm transition group"
            >
              <span className="text-xs text-gray-400 flex items-center gap-1">
                <svg className="w-3.5 h-3.5" fill="none" viewBox="0 0 24 24" stroke="currentColor">
                  <path strokeLinecap="round" strokeLinejoin="round" strokeWidth={2} d="M15 19l-7-7 7-7" />
                </svg>
                Previous Article
              </span>
              <span className="text-sm font-semibold text-(--brand) group-hover:text-[#c9a84c] transition-colors line-clamp-2">
                {prev.title}
              </span>
            </Link>
          ) : <div />}

          {next ? (
            <Link
              href={buildLocalizedPath(code, `/news/${next.slug}`)}
              className="flex flex-col gap-1 border border-gray-200 rounded-lg p-4 hover:border-(--brand) hover:shadow-sm transition group text-right ml-auto w-full"
            >
              <span className="text-xs text-gray-400 flex items-center gap-1 justify-end">
                Next Article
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
            href={buildLocalizedPath(code, "/news")}
            className="inline-flex items-center gap-1.5 text-sm font-semibold text-(--brand) border border-(--brand) rounded px-5 py-2 hover:bg-(--brand) hover:text-white transition"
          >
            {t.viewAllNews}
          </Link>
        </div>
      </div>
    </>
  );
}
