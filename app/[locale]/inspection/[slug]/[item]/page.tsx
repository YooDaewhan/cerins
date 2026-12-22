import type { Metadata } from "next";
import { notFound } from "next/navigation";
import Link from "next/link";
import { InspectionHero, splitBlocks } from "@/components/InspectionParts";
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
import { splitCertLead } from "@/src/lib/certLead";
import { brandTitle } from "@/src/lib/seoTitle";

interface Props {
  params: Promise<{ locale: string; slug: string; item: string }>;
}

export async function generateStaticParams() {
  const [locales, pages] = await Promise.all([
    getEnabledLocales(),
    listPagesByTemplateRaw("inspection"),
  ]);
  const codes = locales.map((l) => l.code);
  const byId = new Map(pages.map((p) => [p.id, p]));
  return pages
    .filter((p) => p.parent_id != null && byId.has(p.parent_id))
    .flatMap((p) =>
      codes.map((locale) => ({
        locale,
        slug: byId.get(p.parent_id!)!.slug,
        item: p.slug,
      })),
    );
}

export async function generateMetadata({ params }: Props): Promise<Metadata> {
  const { locale, item } = await params;
  if (!isLocale(locale)) return {};
  const page = await getPageWithTranslation(item, locale as LocaleCode);
  if (!page) return {};
  return {
    title: brandTitle(page.translation.meta_title, page.translation.title),
    description: page.translation.meta_description,
    alternates: {
      languages: Object.fromEntries(
        (await getAlternateUrls(item)).map((a) => [a.locale, a.url]),
      ),
    },
  };
}

export default async function InspectionItemPage({ params }: Props) {
  const { locale, slug, item } = await params;
  if (!isLocale(locale)) notFound();
  const code = locale as LocaleCode;
  const t = siteText(code).common;

  const parent = await getPageWithTranslation(slug, code);
  if (
    !parent ||
    parent.page.template !== "inspection" ||
    parent.page.parent_id != null ||
    parent.page.slug === "inspection"
  )
    notFound();

  const page = await getPageWithTranslation(item, code);
  if (
    !page ||
    page.page.template !== "inspection" ||
    page.page.parent_id !== parent.page.id
  )
    notFound();

  const [siblings, root] = await Promise.all([
    listPagesByTemplate("inspection", code, parent.page.id),
    getPageWithTranslation("inspection", code),
  ]);
  const { lead, rest } = splitCertLead(page.translation.content);
  const blocks = splitBlocks(rest);
  const parentHref = buildLocalizedPath(code, `/inspection/${slug}`);

  return (
    <div className="gd">
      <InspectionHero
        title={page.translation.title}
        subtitle={page.translation.subtitle}
        lead={lead}
        image={page.translation.hero_image || parent.translation.hero_image}
        crumbs={[
          { label: root?.translation.title ?? t.inspection, href: buildLocalizedPath(code, "/inspection") },
          { label: parent.translation.title, href: parentHref },
          { label: page.translation.title },
        ]}
      />

      <section className="gd-sec alt">
        <div className="gd-w gd-item">
          <aside className="gd-side">
            <h4>
              <Link href={parentHref}>{parent.translation.title}</Link>
            </h4>
            <nav>
              {siblings.map((s) => (
                <Link
                  key={s.page.id}
                  href={buildLocalizedPath(code, `/inspection/${slug}/${s.page.slug}`)}
                  className={s.page.slug === item ? "on" : undefined}
                  aria-current={s.page.slug === item ? "page" : undefined}
                >
                  {s.translation.title}
                </Link>
              ))}
            </nav>
          </aside>

          <div className={`gd-blocks${code === "zh" || code === "ja" ? " cjk" : ""}`} lang={code}>
            {blocks.map((b, k) => (
              <section key={k} className="gd-block" dangerouslySetInnerHTML={{ __html: b }} />
            ))}
          </div>
        </div>
      </section>
    </div>
  );
}
