import type { Metadata } from "next";
import { notFound } from "next/navigation";
import Link from "next/link";
import {
  buildLocalizedPath,
  getAlternateUrls,
  getPageWithTranslation,
  listPagesByTemplate,
} from "@/src/lib/mockRepository";
import { isLocale } from "@/src/lib/i18n";
import type { LocaleCode } from "@/src/lib/types";
import { megaText, certPageText, COUNTRY_IMAGES, COUNTRY_TAG } from "@/src/lib/megaMenu";

interface Props {
  params: Promise<{ locale: string }>;
}

export async function generateMetadata({ params }: Props): Promise<Metadata> {
  const { locale } = await params;
  if (!isLocale(locale)) return {};
  const page = await getPageWithTranslation("certification", locale as LocaleCode);
  if (!page) return {};
  return {
    title: page.translation.meta_title,
    description: page.translation.meta_description,
    alternates: {
      languages: Object.fromEntries(
        (await getAlternateUrls("certification")).map((a) => [a.locale, a.url]),
      ),
    },
  };
}

export default async function CertificationIndexPage({ params }: Props) {
  const { locale } = await params;
  if (!isLocale(locale)) notFound();
  const code = locale as LocaleCode;
  const t = certPageText(code);
  const tags = megaText(code).tags;

  const root = await getPageWithTranslation("certification", code);
  if (!root) notFound();

  const allCert = await listPagesByTemplate("certification", code, null);
  const items = allCert.filter((p) => p.page.slug !== "certification");

  return (
    <>
      {/* 0172 (Brian duyệt 18/12): banner đám mây chữ CERTIFICATION, không lớp phủ; tên trang + phụ đề ở dải navy bên dưới.
          Ảnh điện thoại riêng (khổ 3:2) để chữ lớn không bị cắt. Các trang nước giữ banner ảnh như cũ. */}
      <div className="cert-cloud">
        <picture>
          <source media="(max-width: 767px)" srcSet="/images/hero/certification-cloud-m.jpg" />
          <img src="/images/hero/certification-cloud.jpg" alt="" />
        </picture>
      </div>
      <div className="bg-[#0a1f44] text-white">
        <div className="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-3 sm:flex sm:items-baseline sm:gap-3">
          <h1 className="text-lg sm:text-xl font-bold">{root.translation.title}</h1>
          {root.translation.subtitle && <p className="text-sm text-white/75">{root.translation.subtitle}</p>}
        </div>
      </div>
      <div className="max-w-6xl mx-auto px-4 sm:px-6 lg:px-8 py-16">
        <p className="text-gray-500 text-sm max-w-2xl mb-10">{t.intro}</p>
        {/* 0167: khung nước có ảnh địa danh + nhãn (Brian duyệt 18/12) */}
        <div className="cx-grid">
          {items.map((c) => {
            const img = COUNTRY_IMAGES[c.page.slug];
            const tag = COUNTRY_TAG[c.page.slug];
            return (
              <Link key={c.page.id} href={buildLocalizedPath(code, `/certification/${c.page.slug}`)} className="cx">
                <div className="cx-ph" style={img ? { backgroundImage: `url('${img}')` } : undefined}>
                  <b>{c.translation.title}</b>
                  {tag && <em className={`cx-tag cx-tag-${tag.kind}`}>{tags[tag.key]}</em>}
                </div>
                <div className="cx-bd">{c.translation.meta_description}</div>
                <div className="cx-ft">
                  <span className="cx-btn">
                    {t.view}
                    <svg width="14" height="14" fill="none" viewBox="0 0 24 24" stroke="currentColor" aria-hidden>
                      <path strokeLinecap="round" strokeLinejoin="round" strokeWidth={2.4} d="M9 5l7 7-7 7" />
                    </svg>
                  </span>
                </div>
              </Link>
            );
          })}
        </div>
      </div>
    </>
  );
}
