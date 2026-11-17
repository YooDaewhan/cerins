import type { Metadata } from "next";
import { notFound } from "next/navigation";
import Link from "next/link";
import PageHero from "@/components/PageHero";
import SidePhoto from "@/components/SidePhoto";
import {
  buildLocalizedPath,
  getAlternateUrls,
  getEnabledLocales,
  getPageWithTranslation,
  listPagesByTemplate,
  listPagesByTemplateRaw,
} from "@/src/lib/mockRepository";
import { isLocale } from "@/src/lib/i18n";
import type { LocaleCode } from "@/src/lib/types";
import { siteText } from "@/src/lib/siteText";

// 국가 페이지 본문 맨 앞의 <div class="cert-lead" data-items="…">…</div> 는
// 상단 소개 박스에 표시 (없으면 공통 문구). data-items = 항목 제목 덮어쓰기(예: "Hạng Mục Tư Vấn").
function splitCertLead(html: string): { lead: string | null; itemsTitle: string | null; rest: string } {
  const m = (html || "").match(/^\s*<div class="cert-lead"(?:\s+data-items="([^"]*)")?>([\s\S]*?)<\/div>/);
  if (!m) return { lead: null, itemsTitle: null, rest: html || "" };
  return { lead: m[2], itemsTitle: m[1] || null, rest: html.slice(m[0].length) };
}

interface Props {
  params: Promise<{ locale: string; country: string }>;
}

// ponytail: 인증 항목 slug → 인증 마크. 마크 있는 항목만 등록하면 된다.
const CERT_MARKS: Record<string, string> = {
  "russia-trcu": "/marks/eac.jpg",
  "russia-trcu-ex": "/marks/eac.jpg",
  "russia-gost-r": "/marks/gost-r.jpg",
};

export async function generateStaticParams() {
  const [locales, pages] = await Promise.all([
    getEnabledLocales(),
    listPagesByTemplateRaw("certification"),
  ]);
  const codes = locales.map((l) => l.code);
  return pages
    .filter((p) => p.slug !== "certification" && p.parent_id == null)
    .flatMap((p) => codes.map((locale) => ({ locale, country: p.slug })));
}

export async function generateMetadata({ params }: Props): Promise<Metadata> {
  const { locale, country } = await params;
  if (!isLocale(locale)) return {};
  const page = await getPageWithTranslation(country, locale as LocaleCode);
  if (!page) return {};
  return {
    title: page.translation.meta_title,
    description: page.translation.meta_description,
    alternates: {
      languages: Object.fromEntries(
        (await getAlternateUrls(country)).map((a) => [a.locale, a.url]),
      ),
    },
  };
}

export default async function CertificationDetailPage({ params }: Props) {
  const { locale, country } = await params;
  if (!isLocale(locale)) notFound();
  const code = locale as LocaleCode;
  const t = siteText(code).common;

  const page = await getPageWithTranslation(country, code);
  if (
    !page ||
    page.page.template !== "certification" ||
    page.page.slug === "certification" ||
    page.page.parent_id != null
  )
    notFound();

  const [sideNavAll, children] = await Promise.all([
    listPagesByTemplate("certification", code, null),
    listPagesByTemplate("certification", code, page.page.id),
  ]);
  const sideNav = sideNavAll.filter((p) => p.page.slug !== "certification");
  const { lead, itemsTitle, rest } = splitCertLead(page.translation.content);

  return (
    <>
      <PageHero
        title={page.translation.title}
        subtitle={page.translation.subtitle}
        breadcrumb="Certification"
        image={page.translation.hero_image}
      />

      <div className="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-14">
        <div className="flex flex-col lg:flex-row gap-10">
          <aside className="lg:w-56 flex-shrink-0">
            <div className="bg-[#f8f9fc] border border-gray-100 rounded-lg overflow-hidden">
              <div className="px-4 py-3 bg-[#4C4C3C]">
                <span className="text-xs font-bold text-white uppercase tracking-wider">{t.certification}</span>
              </div>
              <nav className="py-2">
                {sideNav.map((item) => (
                  <Link
                    key={item.page.id}
                    href={buildLocalizedPath(code, `/certification/${item.page.slug}`)}
                    className={`block px-4 py-2.5 text-sm transition-colors border-l-2 ${
                      item.page.slug === country
                        ? "border-[#c9a84c] text-(--brand) font-semibold bg-white"
                        : "border-transparent text-gray-500 hover:text-(--brand) hover:bg-white"
                    }`}
                  >
                    {item.translation.title}
                  </Link>
                ))}
              </nav>
            </div>
          </aside>

          <div className="flex-1 min-w-0">
            {lead ? (
              <div
                className="cert-lead bg-[#f6f5f1] border-l-4 border-[#E2014C] px-5 py-4 mb-8"
                dangerouslySetInnerHTML={{ __html: lead }}
              />
            ) : (
              <div className="bg-[#f0f4fa] border-l-4 border-[#c9a84c] rounded-r-lg px-5 py-4 mb-8">
                <p className="text-sm text-(--brand) font-medium">
                  {t.certIntro.pre}<strong>{page.translation.title}</strong>{t.certIntro.post}
                </p>
              </div>
            )}

            {children.length > 0 && (
              <div className="mb-10">
                <div className="flex items-center gap-3 mb-5">
                  <div className="w-1 h-6 bg-[#c9a84c] rounded" />
                  <h2 className="text-xl font-bold text-(--brand)">{itemsTitle ?? t.certItems}</h2>
                </div>
                <div className="grid grid-cols-1 sm:grid-cols-2 gap-3">
                  {children.map((c) => (
                    <Link
                      key={c.page.id}
                      href={buildLocalizedPath(
                        code,
                        `/certification/${country}/${c.page.slug}`,
                      )}
                      className="group flex items-start justify-between gap-3 border border-gray-200 rounded-lg p-4 hover:border-(--brand) hover:shadow-sm transition-all"
                    >
                      <div className="min-w-0">
                        <h3 className="text-sm font-bold text-(--brand) mb-1 truncate">
                          {c.translation.title}
                        </h3>
                        {c.translation.meta_description && (
                          <p className="text-xs text-gray-500 leading-relaxed line-clamp-2">
                            {c.translation.meta_description}
                          </p>
                        )}
                      </div>
                      <div className="flex items-center gap-2 flex-shrink-0">
                        {CERT_MARKS[c.page.slug] && (
                          /* eslint-disable-next-line @next/next/no-img-element */
                          <img
                            src={CERT_MARKS[c.page.slug]}
                            alt=""
                            className="h-11 w-11 object-contain"
                          />
                        )}
                        <svg
                          className="w-4 h-4 text-gray-300 group-hover:text-(--brand) transition-colors"
                          fill="none"
                          viewBox="0 0 24 24"
                          stroke="currentColor"
                        >
                          <path
                            strokeLinecap="round"
                            strokeLinejoin="round"
                            strokeWidth={2}
                            d="M9 5l7 7-7 7"
                          />
                        </svg>
                      </div>
                    </Link>
                  ))}
                </div>
              </div>
            )}

            <div
              className={`post-content news-body ${code === "zh" || code === "ja" ? "cjk " : ""}text-gray-600`}
              lang={code}
              dangerouslySetInnerHTML={{ __html: rest }}
            />


            <div className="mt-12 bg-(--brand) rounded-lg p-6 flex flex-col sm:flex-row items-start sm:items-center justify-between gap-4">
              <div>
                <p className="text-white font-semibold text-base mb-1">{t.needCertQuote}</p>
                <p className="text-gray-400 text-sm">{t.needCertQuoteDesc}</p>
              </div>
              <Link
                href={buildLocalizedPath(code, "/requests")}
                className="flex-shrink-0 px-6 py-2.5 bg-[#c9a84c] text-(--brand) font-semibold text-sm rounded hover:bg-[#b8973b] transition"
              >
                {t.requestQuote}
              </Link>
            </div>

          </div>
          <SidePhoto
            url={page.translation.side_image}
            alt={page.translation.title}
          />
        </div>
      </div>
    </>
  );
}
