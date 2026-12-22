import type { Metadata } from "next";
import { notFound } from "next/navigation";
import Link from "next/link";
import { InspectionHero, InspectionProcess, INSPECTION_CARD_IMAGES, firstImage } from "@/components/InspectionParts";
import {
  buildLocalizedPath,
  getAlternateUrls,
  getPageWithTranslation,
  listPagesByTemplate,
} from "@/src/lib/mockRepository";
import { isLocale } from "@/src/lib/i18n";
import type { LocaleCode } from "@/src/lib/types";
import { splitCertLead } from "@/src/lib/certLead";
import { inspectionText } from "@/src/lib/siteText";
import { brandTitle } from "@/src/lib/seoTitle";

interface Props {
  params: Promise<{ locale: string }>;
}

export async function generateMetadata({ params }: Props): Promise<Metadata> {
  const { locale } = await params;
  if (!isLocale(locale)) return {};
  const page = await getPageWithTranslation("inspection", locale as LocaleCode);
  if (!page) return {};
  return {
    title: brandTitle(page.translation.meta_title, page.translation.title),
    description: page.translation.meta_description,
    alternates: {
      languages: Object.fromEntries(
        (await getAlternateUrls("inspection")).map((a) => [a.locale, a.url]),
      ),
    },
  };
}

export default async function InspectionIndexPage({ params }: Props) {
  const { locale } = await params;
  if (!isLocale(locale)) notFound();
  const code = locale as LocaleCode;

  const root = await getPageWithTranslation("inspection", code);
  if (!root) notFound();

  const allInspect = await listPagesByTemplate("inspection", code, null);
  const items = allInspect.filter((p) => p.page.slug !== "inspection");
  const children = await Promise.all(items.map((p) => listPagesByTemplate("inspection", code, p.page.id)));
  // Ô giới thiệu lấy từ nội dung trang gốc (.cert-lead), không còn câu cố định trong code
  const { lead } = splitCertLead(root.translation.content);
  const t = inspectionText(code);
  const tabs = [
    { label: t.overview, href: buildLocalizedPath(code, "/inspection"), on: true },
    ...items.map((p) => ({ label: p.translation.title, href: buildLocalizedPath(code, `/inspection/${p.page.slug}`), on: false })),
  ];

  return (
    <div className="gd">
      <InspectionHero
        title={root.translation.title}
        subtitle={root.translation.subtitle}
        lead={lead}
        image={root.translation.hero_image}
        tabs={tabs}
      />
      <section className="gd-sec alt">
        <div className="gd-w">
          <span className="gd-eb">{t.services}</span>
          <h2 className="gd-h2">{t.chooseType}</h2>
          <div className="gd-types">
            {items.map((svc, i) => {
              const href = buildLocalizedPath(code, `/inspection/${svc.page.slug}`);
              const img = firstImage(svc.translation.side_image) || INSPECTION_CARD_IMAGES[svc.page.slug] || firstImage(root.translation.hero_image);
              return (
                <div key={svc.page.id} className="gd-type">
                  <Link href={href} className="ph" style={{ backgroundImage: `url('${img}')` }} aria-label={svc.translation.title}>
                    <b>{String(i + 1).padStart(2, "0")}</b>
                  </Link>
                  <div className="bd">
                    <h3><Link href={href}>{svc.translation.title}</Link></h3>
                    {svc.translation.meta_description && <p>{svc.translation.meta_description}</p>}
                    {children[i].length > 0 && (
                      <ul>
                        {children[i].slice(0, 5).map((c) => (
                          <li key={c.page.id}>
                            <Link href={buildLocalizedPath(code, `/inspection/${svc.page.slug}/${c.page.slug}`)}>{c.translation.title}</Link>
                          </li>
                        ))}
                      </ul>
                    )}
                    <Link href={href} className="go">{t.viewDetail}</Link>
                  </div>
                </div>
              );
            })}
          </div>
        </div>
      </section>
      <InspectionProcess locale={code} />
      {t.statement && (
        <section className="gd-sec gd-note-sec">
          <div className="gd-w">
            <ul className="gd-note">
              <li>{t.statement}</li>
            </ul>
          </div>
        </section>
      )}
    </div>
  );
}
