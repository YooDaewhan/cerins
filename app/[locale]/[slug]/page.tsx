import type { Metadata } from "next";
import { notFound } from "next/navigation";
import PageHero from "@/components/PageHero";
import CountryLandingBar from "@/components/CountryLandingBar";
import SidePhoto from "@/components/SidePhoto";
import LegalPage, { LEGAL_SLUGS } from "@/components/LegalPage";
import {
  getAlternateUrls,
  getEnabledLocales,
  getPageWithTranslation,
  listPagesByTemplateRaw,
  LOCALE_ONLY_PAGES,
} from "@/src/lib/mockRepository";
import { isLanding, prepareLanding, splitCertLead } from "@/src/lib/certLead";
import { landingText, siteText } from "@/src/lib/siteText";
import { isLocale } from "@/src/lib/i18n";
import type { LocaleCode } from "@/src/lib/types";
import { brandTitle } from "@/src/lib/seoTitle";

// 템플릿 'simple' 전용 최상위 페이지: /{slug} (예: /consulting).
// 정적 세그먼트(/about, /news …)가 우선이므로 기존 라우트와 충돌하지 않는다.
interface Props {
  params: Promise<{ locale: string; slug: string }>;
}

export async function generateStaticParams() {
  const [locales, pages] = await Promise.all([
    getEnabledLocales(),
    listPagesByTemplateRaw("simple"),
  ]);
  const codes = locales.map((l) => l.code);
  return pages.flatMap((p) =>
    codes
      .filter((locale) => !LOCALE_ONLY_PAGES[p.slug] || LOCALE_ONLY_PAGES[p.slug].includes(locale as LocaleCode))
      .map((locale) => ({ locale, slug: p.slug })),
  );
}

export async function generateMetadata({ params }: Props): Promise<Metadata> {
  const { locale, slug } = await params;
  if (!isLocale(locale)) return {};
  const page = await getPageWithTranslation(slug, locale as LocaleCode);
  if (!page || page.page.template !== "simple") return {};
  return {
    title: brandTitle(page.translation.meta_title, page.translation.title),
    description: page.translation.meta_description,
    alternates: {
      languages: Object.fromEntries(
        (await getAlternateUrls(slug))
          .filter((a) => !LOCALE_ONLY_PAGES[slug] || LOCALE_ONLY_PAGES[slug].includes(a.locale as LocaleCode))
          .map((a) => [a.locale, a.url]),
      ),
    },
  };
}

export default async function StandalonePage({ params }: Props) {
  const { locale, slug } = await params;
  if (!isLocale(locale)) notFound();
  const code = locale as LocaleCode;

  if (LOCALE_ONLY_PAGES[slug] && !LOCALE_ONLY_PAGES[slug].includes(code)) notFound();
  const page = await getPageWithTranslation(slug, code);
  if (!page || page.page.template !== "simple") notFound();
  // 0184: Chính Sách Bảo Mật / Điều Khoản Sử Dụng – bố cục pháp lý riêng (mục lục, mục đánh số).
  if ((LEGAL_SLUGS as readonly string[]).includes(slug)) {
    const tabs = (
      await Promise.all(
        LEGAL_SLUGS.map(async (s: string) => {
          const p = s === slug ? page : await getPageWithTranslation(s, code);
          return p && p.page.template === "simple" ? { slug: s, title: p.translation.title } : null;
        }),
      )
    ).filter((x): x is { slug: string; title: string } => x !== null);
    return <LegalPage slug={slug} locale={code} title={page.translation.title} content={page.translation.content} tabs={tabs} />;
  }
  const { lead, rest } = splitCertLead(page.translation.content);

  // Nội dung chia dải (cl-sec) → bố cục landing toàn chiều ngang (như trang Dịch Vụ, Chứng Nhận theo nước).
  if (isLanding(rest)) {
    const { html, sections } = prepareLanding(rest);
    const lt = landingText(code);
    const st = siteText(code);
    return (
      <>
        <PageHero
          title={page.translation.title}
          subtitle={page.translation.subtitle}
          image={page.translation.hero_image}
          tall={slug === "consulting"}
          // 0188: Thử Nghiệm dùng banner lớn như trang Chứng Nhận theo nước (Brian duyệt 21/12).
          upper={slug === "testing"}
          large={slug === "testing"}
        />
        <CountryLandingBar
          sections={sections}
          quoteLabel={lt.quote ?? st.common.requestQuote}
          title={page.translation.title}
          needAdvice={lt.needAdvice}
          ready={lt.ready ?? st.footer.readyToStart}
          tagline={lt.tagline ?? st.footer.tagline}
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
        tall={slug === "certificate-verification" || slug === "complaints-appeals"}
      />
      <div className="max-w-4xl mx-auto px-4 sm:px-6 lg:px-8 py-16 flex flex-col lg:flex-row gap-8 items-start">
        <div className="flex-1 min-w-0">
          {lead && (
            <div
              className="cert-lead bg-white border border-gray-200 rounded-lg px-5 py-4 mb-8"
              dangerouslySetInnerHTML={{ __html: lead }}
            />
          )}
          <div
            className={`post-content news-body ${code === "zh" || code === "ja" ? "cjk " : ""}text-gray-600`}
            lang={code}
            dangerouslySetInnerHTML={{ __html: rest }}
          />
        </div>
        <SidePhoto url={page.translation.side_image} alt={page.translation.title} />
      </div>
    </>
  );
}
