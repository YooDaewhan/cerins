import type { Metadata } from "next";
import { notFound } from "next/navigation";
import Link from "next/link";
import { buildLocalizedPath, getEnabledLocales, getPageWithTranslation } from "@/src/lib/mockRepository";
import { isLocale } from "@/src/lib/i18n";
import type { LocaleCode } from "@/src/lib/types";
import { mobileNavText } from "@/src/lib/siteText";
import { PC_CARDS, PC_COUNTRIES, PC_SPECIAL, pcText } from "@/src/lib/productCert";
import { SERVICE_CARDS } from "@/src/lib/productCertCards";
import ProductCertGrid, { type PcCardView } from "@/components/ProductCertGrid";

interface Props {
  params: Promise<{ locale: string }>;
}

const PATH = "/certification/product-certification";

export async function generateMetadata({ params }: Props): Promise<Metadata> {
  const { locale } = await params;
  if (!isLocale(locale)) return {};
  const t = pcText(locale as LocaleCode);
  const locales = await getEnabledLocales();
  return {
    title: `${t.title} | CERINS`,
    description: t.intro,
    alternates: { languages: Object.fromEntries(locales.map((l) => [l.code, buildLocalizedPath(l.code, PATH)])) },
  };
}

export default async function ProductCertificationPage({ params }: Props) {
  const { locale } = await params;
  if (!isLocale(locale)) notFound();
  const code = locale as LocaleCode;
  const t = pcText(code);
  const svc = SERVICE_CARDS[code] ?? SERVICE_CARDS.en;

  // Tên nước + mô tả trang nước theo ngôn ngữ đang xem.
  const [root, ...pages] = await Promise.all(["certification", ...PC_COUNTRIES].map((s) => getPageWithTranslation(s, code)));
  const country = Object.fromEntries(
    PC_COUNTRIES.map((s, i) => [s, { title: pages[i]?.translation.title ?? s, desc: pages[i]?.translation.meta_description ?? "" }]),
  );
  const href = (p: string) => buildLocalizedPath(code, `/certification/${p}`);

  const cards: PcCardView[] = PC_CARDS.map((c) => ({
    id: c.id,
    code: c.code,
    region: c.region,
    role: c.role === "cert" ? t.roleCert : c.role === "consult" ? t.roleConsult : c.role === "support" ? t.roleSupport : null,
    roleCert: c.role === "cert",
    name: "svc" in c.name ? svc[c.name.svc]?.[0] ?? c.code : t.names[c.name.text],
    markets: [...c.markets.map((m) => country[m].title), ...(c.eaeu ? [t.eaeu] : [])].join(" · "),
    desc: "svc" in c.desc ? svc[c.desc.svc]?.[1] ?? "" : country[c.desc.country].desc,
    links: c.links.map((l) =>
      "country" in l
        ? { label: country[l.country].title, href: href(l.country) }
        : { label: l.byCountry ? country[l.byCountry].title : svc[l.svc]?.[0] ?? l.path, href: href(l.path) },
    ),
  }));

  return (
    <div className={`pc${code === "zh" || code === "ja" ? " cjk" : ""}`} lang={code}>
      <section className="pc-hero">
        <div className="pc-w">
          <nav className="pc-crumb">
            <Link href={buildLocalizedPath(code, "/certification")}>{root?.translation.title}</Link>
            <span> › </span>
            {mobileNavText(code).byType}
          </nav>
          <h1>{t.title}</h1>
          <p>{t.intro}</p>
        </div>
      </section>

      <ProductCertGrid cards={cards} all={t.all} regions={t.regions} roleCert={t.roleCert} roleConsult={t.roleConsult} roleSupport={t.roleSupport} />

      <section className="pc-sec alt">
        <div className="pc-w">
          <span className="pc-eb">{t.specEyebrow}</span>
          <h2>{t.specTitle}</h2>
          <div className="pc-tbl-wrap">
            <table className="pc-tbl">
              <thead>
                <tr>
                  <th>{t.colProc}</th>
                  <th>{t.colMarket}</th>
                </tr>
              </thead>
              <tbody>
                {PC_SPECIAL.map((r) => (
                  <tr key={r.svc}>
                    <td>{svc[r.svc]?.[0]}</td>
                    <td>
                      {r.links.map((l) => (
                        <Link key={l.path} href={href(l.path)}>
                          {country[l.country].title}
                        </Link>
                      ))}
                    </td>
                  </tr>
                ))}
              </tbody>
            </table>
          </div>
        </div>
      </section>
    </div>
  );
}
