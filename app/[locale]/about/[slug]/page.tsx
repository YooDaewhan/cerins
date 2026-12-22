import type { Metadata } from "next";
import { notFound } from "next/navigation";
import Link from "next/link";
import PageHero from "@/components/PageHero";
import SidePhoto from "@/components/SidePhoto";
import LocationMap from "@/components/LocationMap";
import { AboutAccreditation, AboutDocsBox, AboutEthics, AboutIntro, AboutVision } from "@/components/about/AboutSections";
import { ABOUT_SLUGS } from "@/src/lib/aboutContent";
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
import { brandTitle } from "@/src/lib/seoTitle";

interface Props {
  params: Promise<{ locale: string; slug: string }>;
}

const CHROME: Record<LocaleCode, { about: string; backToAbout: string; contactUs: string }> = {
  ko: { about: "회사소개", backToAbout: "회사소개로", contactUs: "문의하기" },
  en: { about: "About", backToAbout: "Back to About", contactUs: "Contact Us" },
  ja: { about: "会社概要", backToAbout: "会社概要へ戻る", contactUs: "お問い合わせ" },
  zh: { about: "关于我们", backToAbout: "返回关于我们", contactUs: "联系我们" },
  ru: { about: "О компании", backToAbout: "Назад к разделу", contactUs: "Связаться с нами" },
  kk: { about: "Компания туралы", backToAbout: "Компания туралыға оралу", contactUs: "Байланысу" },
  vi: { about: "Giới thiệu", backToAbout: "Quay lại Giới thiệu", contactUs: "Liên hệ" },
};

export async function generateStaticParams() {
  const [locales, pages] = await Promise.all([
    getEnabledLocales(),
    listPagesByTemplateRaw("about"),
  ]);
  const codes = locales.map((l) => l.code);
  return pages
    .filter((p) => p.slug !== "about")
    .flatMap((p) => codes.map((locale) => ({ locale, slug: p.slug })));
}

export async function generateMetadata({ params }: Props): Promise<Metadata> {
  const { locale, slug } = await params;
  if (!isLocale(locale)) return {};
  const page = await getPageWithTranslation(slug, locale as LocaleCode);
  if (!page) return {};
  return {
    title: brandTitle(page.translation.meta_title, page.translation.title),
    description: page.translation.meta_description,
    alternates: {
      languages: Object.fromEntries(
        (await getAlternateUrls(slug)).map((a) => [a.locale, a.url]),
      ),
    },
  };
}

export default async function AboutDetailPage({ params }: Props) {
  const { locale, slug } = await params;
  if (!isLocale(locale)) notFound();
  const code = locale as LocaleCode;

  const page = await getPageWithTranslation(slug, code);
  if (!page || page.page.template !== "about" || page.page.slug === "about") notFound();

  const allAbout = await listPagesByTemplate("about", code);
  const sideNav = allAbout.filter((p) => p.page.slug !== "about");
  const chrome = CHROME[code];

  return (
    <>
      <PageHero
        plain
        title={page.translation.title}
        subtitle={page.translation.subtitle}
        breadcrumb={chrome.about}
        image={page.translation.hero_image}
      />

      <div className="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-14">
        <div className="flex flex-col lg:flex-row gap-10">
          <aside className="lg:w-56 flex-shrink-0">
            <div className="bg-white border border-gray-300 rounded-md overflow-hidden">
              <div className="px-4 py-3 bg-[#4C4C3C]">
                <span className="text-xs font-bold text-white uppercase tracking-wider">{chrome.about}</span>
              </div>
              <nav>
                {sideNav.map((item) => (
                  <Link
                    key={item.page.id}
                    href={buildLocalizedPath(code, `/about/${item.page.slug}`)}
                    className={`block px-4 py-3 text-[15px] border-b border-[#eceef1] last:border-b-0 transition-colors ${
                      item.page.slug === slug
                        ? "text-(--brand) font-bold bg-[#fdf2f5]"
                        : "text-gray-800 font-medium hover:text-(--brand) hover:bg-[#fdf2f5]"
                    }`}
                  >
                    {item.translation.title}
                  </Link>
                ))}
              </nav>
              <AboutDocsBox locale={code} />
            </div>
          </aside>

          <div className="flex-1 min-w-0">
            {slug === "location" ? (
              <LocationMap locale={code} />
            ) : ABOUT_SLUGS.intro.includes(slug) ? (
              <AboutIntro locale={code} />
            ) : ABOUT_SLUGS.vision.includes(slug) ? (
              <AboutVision locale={code} />
            ) : ABOUT_SLUGS.ethics.includes(slug) ? (
              <AboutEthics locale={code} />
            ) : ABOUT_SLUGS.accr.includes(slug) ? (
              <AboutAccreditation locale={code} />
            ) : (
              <div
                className="post-content text-gray-600"
                dangerouslySetInnerHTML={{ __html: page.translation.content }}
              />
            )}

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
