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
import { landingText, siteText } from "@/src/lib/siteText";
import { isLanding, prepareLanding, splitCertLead } from "@/src/lib/certLead";
import CountryLandingBar from "@/components/CountryLandingBar";
import { brandTitle } from "@/src/lib/seoTitle";

interface Props {
  params: Promise<{ locale: string; country: string }>;
}

// ponytail: 인증 항목 slug → 인증 마크. 마크 있는 항목만 등록하면 된다.
// Số điện thoại trên thẻ dưới banner (trang nước dạng landing)
const LANDING_PHONE: Record<string, string> = {
  vietnam: "+84 28 3620 2526",
};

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
    title: brandTitle(page.translation.meta_title, page.translation.title),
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

  // Nội dung chia dải (cl-sec) → bố cục landing toàn chiều ngang, không có menu nước bên trái.
  if (isLanding(rest)) {
    const { html, sections } = prepareLanding(rest);
    const lt = landingText(code);
    return (
      <>
        <PageHero
          title={page.translation.title}
          subtitle={page.translation.subtitle}
          image={page.translation.hero_image}
          upper
          large
        />
        <CountryLandingBar
          sections={sections}
          phone={LANDING_PHONE[country]}
          quoteLabel={lt.quote ?? t.requestQuote}
          title={page.translation.title}
          needAdvice={lt.needAdvice}
          ready={lt.ready ?? siteText(code).footer.readyToStart}
          tagline={lt.tagline ?? siteText(code).footer.tagline}
        />
        <div className={`cl${code === "zh" || code === "ja" ? " cjk" : ""}`} lang={code} dangerouslySetInnerHTML={{ __html: html }} />
      </>
    );
  }

  return (
    <>
      <PageHero
        title={page.translation.title}
        subtitle={page.translation.subtitle}
        image={page.translation.hero_image}
        upper
      />

      <div className="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-14">
        <div className="flex flex-col lg:flex-row gap-10">
          <aside className="lg:w-56 flex-shrink-0">
            <div className="bg-white border border-gray-300 rounded-md overflow-hidden">
              <div className="px-4 py-3 bg-[#4C4C3C]">
                <span className="text-xs font-bold text-white uppercase tracking-wider">{t.certification}</span>
              </div>
              <nav>
                {sideNav.map((item) => (
                  <Link
                    key={item.page.id}
                    href={buildLocalizedPath(code, `/certification/${item.page.slug}`)}
                    className={`block px-4 py-3 text-[15px] border-b border-[#eceef1] last:border-b-0 transition-colors ${
                      item.page.slug === country
                        ? "text-(--brand) font-bold bg-[#fdf2f5]"
                        : "text-gray-800 font-medium hover:text-(--brand) hover:bg-[#fdf2f5]"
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
                className="cert-lead bg-white border border-gray-200 rounded-lg px-5 py-4 mb-8"
                dangerouslySetInnerHTML={{ __html: lead }}
              />
            ) : (
              <div className="bg-white border border-gray-200 rounded-lg px-5 py-4 mb-8">
                <p className="text-sm text-(--brand) font-medium">
                  {t.certIntro.pre}<strong>{page.translation.title}</strong>{t.certIntro.post}
                </p>
              </div>
            )}

            {children.length > 0 && (
              <div className="mb-10">
                <div className="flex items-center gap-3 mb-5">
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
                            alt={c.translation.title}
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
