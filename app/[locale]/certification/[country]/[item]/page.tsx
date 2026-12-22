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
import { isLanding, prepareLanding } from "@/src/lib/certLead";
import { brandTitle, titleCountry } from "@/src/lib/seoTitle";

// 0127: trang có banner cao hơn để ảnh rõ hơn (Brian duyệt 08/12/2026 cho trang CE).
const TALL_HERO_ITEMS = new Set(["cemark"]);

interface Props {
  params: Promise<{ locale: string; country: string; item: string }>;
}

export async function generateStaticParams() {
  const [locales, pages] = await Promise.all([
    getEnabledLocales(),
    listPagesByTemplateRaw("certification"),
  ]);
  const codes = locales.map((l) => l.code);
  const byId = new Map(pages.map((p) => [p.id, p]));
  return pages
    .filter((p) => p.parent_id != null && byId.has(p.parent_id))
    .flatMap((p) =>
      codes.map((locale) => ({
        locale,
        country: byId.get(p.parent_id!)!.slug,
        item: p.slug,
      })),
    );
}

export async function generateMetadata({ params }: Props): Promise<Metadata> {
  const { locale, country, item } = await params;
  if (!isLocale(locale)) return {};
  const page = await getPageWithTranslation(item, locale as LocaleCode);
  if (!page) return {};
  return {
    title: brandTitle(page.translation.meta_title, page.translation.title, titleCountry(country, locale as LocaleCode)),
    description: page.translation.meta_description,
    alternates: {
      languages: Object.fromEntries(
        (await getAlternateUrls(item)).map((a) => [a.locale, a.url]),
      ),
    },
  };
}

export default async function CertificationItemPage({ params }: Props) {
  const { locale, country, item } = await params;
  if (!isLocale(locale)) notFound();
  const code = locale as LocaleCode;
  const t = siteText(code).common;

  const parent = await getPageWithTranslation(country, code);
  if (
    !parent ||
    parent.page.template !== "certification" ||
    parent.page.parent_id != null ||
    parent.page.slug === "certification"
  )
    notFound();

  const page = await getPageWithTranslation(item, code);
  if (
    !page ||
    page.page.template !== "certification" ||
    page.page.parent_id !== parent.page.id
  )
    notFound();

  const siblings = await listPagesByTemplate(
    "certification",
    code,
    parent.page.id,
  );

  // 0176: nội dung chia dải (cl-sec) → bố cục landing toàn chiều ngang; menu trái thay bằng thanh các trang cùng nước.
  if (isLanding(page.translation.content)) {
    const { html } = prepareLanding(page.translation.content);
    return (
      <>
        <PageHero
          title={page.translation.title}
          subtitle={page.translation.subtitle}
          image={page.translation.hero_image ?? parent.translation.hero_image}
          tall={TALL_HERO_ITEMS.has(item)}
        />
        <nav className="cl-otp" aria-label={parent.translation.title}>
          <div className="cl-otp-in">
            <span className="cl-otp-label">
              <Link href={buildLocalizedPath(code, `/certification/${country}`)}>{parent.translation.title}</Link>
            </span>
            <div className="cl-otp-links">
              {siblings.map((s) => (
                <Link
                  key={s.page.id}
                  className={s.page.slug === item ? "on" : undefined}
                  aria-current={s.page.slug === item ? "page" : undefined}
                  href={buildLocalizedPath(code, `/certification/${country}/${s.page.slug}`)}
                >
                  {s.translation.title}
                </Link>
              ))}
            </div>
          </div>
        </nav>
        <div className={`cl${code === "zh" || code === "ja" ? " cjk" : ""}`} lang={code} dangerouslySetInnerHTML={{ __html: html }} />
      </>
    );
  }

  return (
    <>
      <PageHero
        title={page.translation.title}
        subtitle={page.translation.subtitle}
        breadcrumb={`Certification · ${parent.translation.title}`}
        image={page.translation.hero_image ?? parent.translation.hero_image}
        tall={TALL_HERO_ITEMS.has(item)}
      />

      <div className="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-14">
        <div className="flex flex-col lg:flex-row gap-10">
          <aside className="lg:w-56 flex-shrink-0">
            <div className="bg-white border border-gray-300 rounded-md overflow-hidden">
              <div className="px-4 py-3 bg-[#4C4C3C]">
                <span className="text-xs font-bold text-white uppercase tracking-wider">
                  {parent.translation.title}
                </span>
              </div>
              <nav>
                {siblings.map((s) => (
                  <Link
                    key={s.page.id}
                    href={buildLocalizedPath(
                      code,
                      `/certification/${country}/${s.page.slug}`,
                    )}
                    className={`block px-4 py-3 text-[15px] border-b border-[#eceef1] last:border-b-0 transition-colors ${
                      s.page.slug === item
                        ? "text-(--brand) font-bold bg-[#fdf2f5]"
                        : "text-gray-800 font-medium hover:text-(--brand) hover:bg-[#fdf2f5]"
                    }`}
                  >
                    {s.translation.title}
                  </Link>
                ))}
              </nav>
            </div>
          </aside>

          <div className="flex-1 min-w-0">
            <div
              className={`post-content news-body ${code === "zh" || code === "ja" ? "cjk " : ""}text-gray-600`}
              lang={code}
              dangerouslySetInnerHTML={{ __html: page.translation.content }}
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
