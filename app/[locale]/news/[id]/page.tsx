import type { Metadata } from "next";
import { splitNewsMedia, knowledgeBody } from "@/src/lib/newsContent";
import NewsGallery from "@/components/NewsGallery";
import { notFound, redirect } from "next/navigation";
import Link from "next/link";
import ContactButton from "@/components/ContactButton";
import JsonLd, { ORGANIZATION, abs, breadcrumbList } from "@/components/JsonLd";
import ToolFrameHeight from "@/components/ToolFrameHeight";
import { getCurrentUser } from "@/src/lib/auth";
import { isAdminLevel } from "@/src/lib/userTypes";
import {
  buildLocalizedPath,
  getEnabledLocales,
  getPostBySlug,
  getPostLocales,
  getPosts,
} from "@/src/lib/mockRepository";
import { isLocale } from "@/src/lib/i18n";
import type { LocaleCode } from "@/src/lib/types";
import { siteText } from "@/src/lib/siteText";
import { marketLabel } from "@/src/lib/markets";
import { NEWS_UI, kindLabel, parseTopics, fmtNewsDate } from "@/src/lib/knowledge";
import { brandTitle } from "@/src/lib/seoTitle";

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
  // Ảnh xem trước khi chia sẻ (Facebook, LinkedIn, Zalo): ảnh đại diện bài, không có thì ảnh đầu tiên trong bài
  const image =
    post.thumbnail ||
    splitNewsMedia(post.content, post.title, post.thumbnail).media.find((m) => m.kind === "img")?.src;
  // 0206: hreflang chỉ cho ngôn ngữ đã có bản dịch bài này
  const [have, enabled] = await Promise.all([getPostLocales("news", id), getEnabledLocales()]);
  const langs = enabled.map((l) => l.code).filter((c) => have.includes(c));
  return {
    alternates: {
      languages: Object.fromEntries(langs.map((c) => [c, buildLocalizedPath(c, `/news/${id}`)])),
    },
    title: brandTitle(post.title),
    description: post.summary,
    openGraph: {
      siteName: "CERINS",
      type: "article",
      title: post.title,
      description: post.summary ?? undefined,
      ...(image ? { images: image } : { images: "/cerins_logo.png" }),
    },
  };
}

export default async function NewsDetailPage({ params }: Props) {
  const { locale, id } = await params;
  if (!isLocale(locale)) notFound();
  const code = locale as LocaleCode;
  const common = siteText(code).common;

  // 0170: bài chưa dịch sang ngôn ngữ đang xem → về danh sách Tin Tức (trước hiện bản tiếng Hàn). Bài không tồn tại ở đâu cả → 404.
  let item = await getPostBySlug("news", id, code);
  // 0220: bài nháp (chưa đăng) chỉ quản trị viên đã đăng nhập xem trước được
  let draft = false;
  if (!item) {
    const user = await getCurrentUser().catch(() => null);
    if (user && isAdminLevel(user.user_level)) {
      item = await getPostBySlug("news", id, code, true);
      draft = !!item;
    }
  }
  if (!item) {
    if (code !== "ko" && (await getPostBySlug("news", id, "ko"))) redirect(buildLocalizedPath(code, "/news"));
    notFound();
  }

  const allPosts = await getPosts("news", item.locale);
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
  let body = isKnowledge ? knowledgeBody(item.content, item.title) : gallery.body;
  if (isKnowledge) {
    let n = 0;
    body = body.replace(/<h2([^>]*)>([\s\S]*?)<\/h2>/gi, (_m, attrs: string, inner: string) => {
      n += 1;
      const id = `muc-${n}`;
      const text = inner.replace(/<[^>]+>/g, "").trim();
      if (text) toc.push({ id, text });
      const cleaned = attrs.replace(/\s(id|data-n)=["'][^"']*["']/gi, "");
      return `<h2 id="${id}" data-n="${String(n).padStart(2, "0")}"${cleaned}>${inner}</h2>`;
    });
  }
  // 0209: ảnh trong bài không có chữ thay thế (alt rỗng/thiếu) → dùng tiêu đề bài
  const altText = item.title.replace(/&/g, "&amp;").replace(/"/g, "&quot;").replace(/</g, "&lt;");
  body = body.replace(/<img\b[^>]*>/gi, (tag) =>
    /\balt\s*=\s*"[^"]+"/i.test(tag) ? tag : tag.replace(/\s+alt\s*=\s*""/i, "").replace(/^<img\b/i, `<img alt="${altText}"`),
  );
  const myTopics = parseTopics(item.topics);
  // Tin liên quan: Kiến Thức → cùng chủ đề / loại bài; tin khác → cùng thị trường, rồi cùng loại tin, rồi mới nhất
  const others = allPosts.filter((p) => p.id !== item.id);
  const related = (
    isKnowledge
      ? others
          .filter((p) => p.category === "knowledge")
          .map((p) => ({
            p,
            score:
              parseTopics(p.topics).filter((x) => myTopics.includes(x)).length * 2 + (p.kind && p.kind === item.kind ? 1 : 0),
          }))
          .sort((a, b) => b.score - a.score)
          .map((x) => x.p)
      : others
          .map((p, i) => ({
            p,
            score: (item.market && p.market === item.market ? 4 : 0) + (p.category === item.category ? 2 : 0) - i / 1000,
          }))
          .sort((a, b) => b.score - a.score)
          .map((x) => x.p)
  ).slice(0, 3);
  const relCat = (c?: string) =>
    c === "regulation" ? nt.catRegulation : c === "other" ? nt.catOther : c === "knowledge" ? u.catKnowledge : nt.catCompany;
  const cta = (item.cta ?? "").trim();

  const heroImg =
    item.thumbnail || gallery.media.find((m) => m.kind === "img")?.src || "";

  // 0208: JSON-LD Article + BreadcrumbList (giống đường dẫn hiển thị). Kiến Thức không ghi ngày (0178 ẩn ngày đăng).
  const pageUrl = buildLocalizedPath(code, `/news/${item.slug}`);
  const ld = (
    <JsonLd
      data={{
        "@context": "https://schema.org",
        "@graph": [
          {
            "@type": "Article",
            headline: item.title,
            ...(item.summary ? { description: item.summary } : {}),
            ...(heroImg ? { image: abs(heroImg) } : {}),
            ...(isKnowledge ? {} : { datePublished: new Date(item.published_at).toISOString(), dateModified: new Date(item.updated_at).toISOString() }),
            inLanguage: code,
            mainEntityOfPage: abs(pageUrl),
            author: { "@type": "Organization", name: author },
            publisher: { "@id": ORGANIZATION["@id"] },
          },
          ORGANIZATION,
          breadcrumbList([
            { name: u.home, path: buildLocalizedPath(code, "/") },
            { name: u.news, path: buildLocalizedPath(code, "/news") },
            ...(isKnowledge ? [{ name: u.catKnowledge, path: buildLocalizedPath(code, "/news?cat=knowledge") }] : []),
            { name: item.title },
          ]),
        ],
      }}
    />
  );

  const extras = (
    <>
      {draft ? (
        <div className="bg-amber-100 border-b border-amber-300 px-4 py-2 text-center text-sm font-semibold text-amber-900">
          Bản nháp – chưa đăng, chỉ quản trị viên đang đăng nhập mới xem được.
        </div>
      ) : (
        ld
      )}
      {item.content.includes("data-cerins-tool") && <ToolFrameHeight />}
    </>
  );

  const relatedSection = related.length > 0 && (
    <section className="mt-10">
      <div className="flex items-center justify-between mb-4">
        <h2 className="text-lg font-bold text-[#13233f]">{isKnowledge ? u.related : u.relatedNews}</h2>
        <Link
          href={buildLocalizedPath(code, isKnowledge ? "/news?cat=knowledge" : "/news")}
          className="rounded-full border border-[#13233f] bg-white px-4 py-1.5 text-sm font-medium text-[#13233f] hover:bg-[#13233f] hover:text-white transition-colors"
        >
          {u.viewAll} ›
        </Link>
      </div>
      <div className="grid grid-cols-1 sm:grid-cols-3 gap-4">
        {related.map((r) => {
          const img = r.thumbnail || splitNewsMedia(r.content, r.title, r.thumbnail).media.find((m) => m.kind === "img")?.src;
          const rm = marketLabel(r.market, code);
          return (
            <Link
              key={r.id}
              href={buildLocalizedPath(code, `/news/${r.slug}`)}
              className="group flex flex-col overflow-hidden rounded-2xl border border-[#dde0e6] bg-white transition-shadow hover:shadow-[0_8px_24px_rgba(19,35,63,0.12)]"
            >
              <div className="relative aspect-[16/9] overflow-hidden bg-[#4C4C3C]">
                {img ? (
                  // eslint-disable-next-line @next/next/no-img-element
                  <img src={img} alt={r.title} loading="lazy" className="absolute inset-0 h-full w-full object-cover" />
                ) : (
                  <div className="absolute inset-0 flex items-center justify-center">
                    {/* eslint-disable-next-line @next/next/no-img-element */}
                    <img src="/cerins_logo.png" alt="" className="h-9 w-auto rounded-full bg-white px-2 py-1" />
                  </div>
                )}
              </div>
              <div className="flex flex-1 flex-col px-4 pt-3 pb-4">
                <span className="text-[11px] font-semibold uppercase tracking-[0.08em] text-[#E2014C]">
                  {isKnowledge ? kindLabel(r.kind, code) || u.catKnowledge : relCat(r.category)}
                  {!isKnowledge && rm ? ` · ${rm}` : ""}
                </span>
                <span className="mt-1 text-sm font-semibold leading-snug text-[#13233f] line-clamp-2">{r.title}</span>
                {!isKnowledge && <span className="mt-auto pt-2 text-xs text-gray-400">{fmtNewsDate(r.published_at, code)}</span>}
              </div>
            </Link>
          );
        })}
      </div>
    </section>
  );

  const ctaSection = cta && (
    <section data-own-cta className="bg-(--cta-bg) text-white">
      {/* Ẩn thanh chung ở footer khi bài có thanh "CERINS đồng hành" riêng */}
      <style>{"footer .footer-cta{display:none}"}</style>
      <div className="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-8 flex flex-col md:flex-row md:items-center justify-between gap-5">
        <div className="max-w-3xl">
          <div className="text-xs font-semibold text-white/60 mb-1">{siteText(code).footer.readyToStart}</div>
          <h3 className="text-xl sm:text-2xl font-bold text-[#c9a84c]">{u.ctaTitle}</h3>
          <p className="mt-2 text-sm leading-relaxed text-white/85 whitespace-pre-line text-justify">{cta}</p>
        </div>
        <ContactButton
          label={common.getQuote}
          className="shrink-0 self-start md:self-center whitespace-nowrap px-6 py-3 rounded-full bg-(--brand) text-white text-sm font-bold hover:opacity-90 transition-opacity"
        />
      </div>
    </section>
  );

  // Kiến Thức: banner ảnh + mục lục cố định bên trái (CSS .kn-* trong globals.css)
  if (isKnowledge) {
    const tocList = toc.map((h) => (
      <li key={h.id}>
        <a href={`#${h.id}`}>{h.text}</a>
      </li>
    ));
    return (
      <div className="bg-white">
        {extras}
        <header className="kn-hero" style={heroImg ? { backgroundImage: `url("${heroImg}")` } : undefined}>
          <div>
            <nav className="kn-crumb">
              <Link href={buildLocalizedPath(code, "/")}>{u.home}</Link>
              <span>/</span>
              <Link href={buildLocalizedPath(code, "/news")}>{u.news}</Link>
              <span>/</span>
              <Link href={buildLocalizedPath(code, "/news?cat=knowledge")}>{u.catKnowledge}</Link>
            </nav>
            <div className="kn-tags">
              <span className="k">{u.catKnowledge}</span>
              {kindLabel(item.kind, code) && <span>{kindLabel(item.kind, code)}</span>}
              {myTopics.map((x) => (
                <span key={x}>#{x}</span>
              ))}
            </div>
            <h1>{item.title}</h1>
            {item.summary && <p className="sum">{item.summary}</p>}
            <div className="kn-meta">
              <span><b>{author}</b></span>
              {/* 0178: Kiến Thức không hiện ngày đăng (Brian 19/12) */}
            </div>
          </div>
        </header>
        <div className="kn-wrap">
          {toc.length >= 2 ? (
            <aside className="kn-toc">
              <div className="t">{u.toc}</div>
              <ol>{tocList}</ol>
            </aside>
          ) : (
            <div />
          )}
          <div className="kn-main" lang={item.locale}>
            {toc.length >= 2 && (
              <details className="kn-mtoc">
                <summary>{u.toc}</summary>
                <ol>{tocList}</ol>
              </details>
            )}
            <div
              lang={code}
              className={`post-content news-body ${code === "zh" || code === "ja" ? "cjk " : ""}text-gray-700 leading-relaxed text-base`}
              dangerouslySetInnerHTML={{ __html: body }}
            />
            {relatedSection}
          </div>
        </div>
        {ctaSection}
      </div>
    );
  }

  return (
    <div className="bg-white">
      {extras}
      <div className="max-w-4xl mx-auto px-4 sm:px-6 lg:px-8 pt-8 pb-14">
        <nav className="flex items-center gap-2 text-xs text-gray-400 mb-6">
          <Link href={buildLocalizedPath(code, "/")} className="hover:text-(--brand) transition">{u.home}</Link>
          <span>/</span>
          <Link href={buildLocalizedPath(code, "/news")} className="hover:text-(--brand) transition">{u.news}</Link>
          <span>/</span>
          <span className="text-gray-600 truncate max-w-xs">{item.title}</span>
        </nav>

        <article className="bg-white border border-[#dde0e6] rounded-2xl overflow-hidden">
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
            <h1 className="text-xl sm:text-2xl font-bold text-[#13233f] leading-snug mb-4">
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
                {fmtNewsDate(item.published_at, code)}
              </span>
            </div>
          </div>

          <div className="px-8 py-8">
            <NewsGallery media={gallery.media} title={item.title} placeholder={catText} />
            {toc.length >= 2 && (
              <nav className="mb-8 border border-gray-200 bg-white px-5 py-4">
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

        {relatedSection}
      </div>

      {ctaSection}
    </div>
  );
}
