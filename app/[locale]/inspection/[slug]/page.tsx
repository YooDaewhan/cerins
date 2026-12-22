import type { Metadata } from "next";
import { notFound } from "next/navigation";
import Link from "next/link";
import { InspectionHero, InspectionProcess } from "@/components/InspectionParts";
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
import { siteText, inspectionText } from "@/src/lib/siteText";
import { splitCertLead } from "@/src/lib/certLead";
import { brandTitle } from "@/src/lib/seoTitle";

interface Props {
  params: Promise<{ locale: string; slug: string }>;
}

export async function generateStaticParams() {
  const [locales, pages] = await Promise.all([
    getEnabledLocales(),
    listPagesByTemplateRaw("inspection"),
  ]);
  const codes = locales.map((l) => l.code);
  return pages
    .filter((p) => p.slug !== "inspection" && p.parent_id == null)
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

export default async function InspectionDetailPage({ params }: Props) {
  const { locale, slug } = await params;
  if (!isLocale(locale)) notFound();
  const code = locale as LocaleCode;
  const t = siteText(code).common;

  const page = await getPageWithTranslation(slug, code);
  if (
    !page ||
    page.page.template !== "inspection" ||
    page.page.slug === "inspection" ||
    page.page.parent_id != null
  )
    notFound();

  const [sideNavAll, children] = await Promise.all([
    listPagesByTemplate("inspection", code, null),
    listPagesByTemplate("inspection", code, page.page.id),
  ]);
  const sideNav = sideNavAll.filter((p) => p.page.slug !== "inspection");
  const { lead, itemsTitle, rest } = splitCertLead(page.translation.content);
  const it = inspectionText(code);
  const tabs = [
    { label: it.overview, href: buildLocalizedPath(code, "/inspection"), on: false },
    ...sideNav.map((p) => ({
      label: p.translation.title,
      href: buildLocalizedPath(code, `/inspection/${p.page.slug}`),
      on: p.page.slug === slug,
    })),
  ];
  // Giám Định Bắt Buộc: tiêu đề con dạng "Nước – Hạng Mục" → bảng tra cứu theo nước.
  const rows = children.map((c) => {
    const m = c.translation.title.match(/^(.+?)\s+[–-]\s+(.+)$/);
    return { c, country: m?.[1] ?? "", item: m?.[2] ?? c.translation.title };
  });
  const asTable = slug === "mandatory-inspection" && rows.length > 0 && rows.every((r) => r.country);
  // Trang có bảng tra cứu (Giám Định Bắt Buộc) không hiện phần ghi chú phía dưới (Brian yêu cầu bỏ ô "Lưu Ý").
  const hasRest = !asTable && rest.replace(/<[^>]+>/g, "").trim().length > 0;

  return (
    <div className="gd">
      <InspectionHero
        title={page.translation.title}
        subtitle={page.translation.subtitle}
        lead={lead}
        image={page.translation.hero_image}
        tabs={tabs}
      />

      {(children.length > 0 || hasRest) && (
        <section className="gd-sec alt">
          <div className="gd-w">
            {children.length > 0 && (
              <>
                <span className="gd-eb">{asTable ? it.lookup : it.services}</span>
                <h2 className="gd-h2">{asTable ? it.byCountry : itemsTitle ?? t.detailItems}</h2>
              </>
            )}
            {asTable ? (
              <div className="gd-tbl-wrap">
                <table className="gd-tbl">
                  <thead>
                    <tr>
                      <th>{it.colCountry}</th>
                      <th>{it.colItem}</th>
                      <th>{it.colGoods}</th>
                    </tr>
                  </thead>
                  <tbody>
                    {rows.map(({ c, country, item }) => (
                      <tr key={c.page.id}>
                        <td className="ct"><span />{country}</td>
                        <td>
                          <Link href={buildLocalizedPath(code, `/inspection/${slug}/${c.page.slug}`)}>{item}</Link>
                        </td>
                        <td>{c.translation.meta_description}</td>
                      </tr>
                    ))}
                  </tbody>
                </table>
              </div>
            ) : (
              children.length > 0 && (
                <div className="gd-items">
                  {children.map((c, i) => (
                    <Link key={c.page.id} href={buildLocalizedPath(code, `/inspection/${slug}/${c.page.slug}`)}>
                      <span className="n">{String(i + 1).padStart(2, "0")}</span>
                      <b>{c.translation.title}</b>
                      {c.translation.meta_description && <small>{c.translation.meta_description}</small>}
                    </Link>
                  ))}
                </div>
              )
            )}
            {hasRest && (
              <div
                className={`gd-rest post-content news-body ${code === "zh" || code === "ja" ? "cjk " : ""}`}
                lang={code}
                dangerouslySetInnerHTML={{ __html: rest }}
              />
            )}
          </div>
        </section>
      )}

      <InspectionProcess locale={code} />
    </div>
  );
}
