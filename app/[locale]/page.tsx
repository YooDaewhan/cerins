import type { Metadata } from "next";
import { notFound } from "next/navigation";
import HeroSlider from "@/components/HeroSlider";
import ServiceBento from "@/components/ServiceBento";
import { type Step } from "@/components/ServiceProcess";
import ServiceFlatMap from "@/components/ServiceFlatMap";
import { ClientStrip } from "@/components/ServiceValues";
import { siteText } from "@/src/lib/siteText";
import NewsRoom from "@/components/NewsRoom";
import JsonLd, { ORGANIZATION } from "@/components/JsonLd";
import { SITE_URL } from "@/src/lib/site";
import {
  getAlternateUrls,
  getCountryBackgrounds,
  getActiveGreeting,
  getHomeSlides,
  getPageWithTranslation,
  getPosts,
  listCertificationCountries,
  listPartners,
} from "@/src/lib/mockRepository";
import { htmlToPlainText } from "@/src/lib/pageContent";
import { splitCertLead } from "@/src/lib/certLead";

/** Short text for the homepage map panel: the first two sentences of the page intro box,
 *  or, when the page has no intro box, of its first paragraphs (headings and lists skipped). */
function shortIntro(html: string): string {
  const { lead } = splitCertLead(html);
  const source =
    lead ?? ((html.match(/<p[^>]*>[\s\S]*?<\/p>/gi) ?? []).slice(0, 3).join(" ") || html);
  const text = htmlToPlainText(source).replace(/\s+/g, " ").trim();
  const parts = text.match(/[^.!?。]+[.!?。]+/g) ?? [text];
  return parts.slice(0, 2).join(" ").trim().slice(0, 320);
}
import { mapCountriesForSlug } from "@/components/worldGeo";
import { isLocale } from "@/src/lib/i18n";
import type { LocaleCode } from "@/src/lib/types";
import { brandTitle } from "@/src/lib/seoTitle";

interface Props {
  params: Promise<{ locale: string }>;
}

export async function generateMetadata({ params }: Props): Promise<Metadata> {
  const { locale } = await params;
  if (!isLocale(locale)) return {};
  const home = await getPageWithTranslation("home", locale as LocaleCode);
  if (!home) return {};
  return {
    title: brandTitle(home.translation.meta_title, home.translation.title),
    description: home.translation.meta_description,
    alternates: {
      languages: Object.fromEntries(
        (await getAlternateUrls("home")).map((a) => [a.locale, a.url]),
      ),
    },
  };
}

// 0151 (Brian 14/12/2026): tạm ẩn dải "Khách Hàng Và Dự Án" để rà soát pháp lý.
// Dữ liệu bảng partners giữ nguyên; bật lại = đặt true.
const SHOW_CLIENT_STRIP = false;

export default async function HomePage({ params }: Props) {
  const { locale } = await params;
  if (!isLocale(locale)) notFound();
  const code = locale as LocaleCode;

  const [slides, partners, posts, certCountries, countryBgs, greeting] =
    await Promise.all([
      getHomeSlides(code),
      listPartners(),
      getPosts("news", code),
      listCertificationCountries(code),
      getCountryBackgrounds(),
      getActiveGreeting(code),
    ]);

  const certSteps: Step[] | undefined = certCountries.length
    ? certCountries.map((c, i) => {
        const text = htmlToPlainText(c.content);
        return {
          n: String(i + 1).padStart(2, "0"),
          tag: c.subtitle ?? c.title,
          title: c.title,
          overview: c.subtitle ?? text.slice(0, 120),
          desc: shortIntro(c.content) || c.subtitle || "",
          certifications: c.certifications,
          mapCountries: mapCountriesForSlug(c.slug),
          slug: c.slug,
          images: countryBgs[c.slug] ?? [],
        };
      })
    : undefined;

  const snapFull =
    "snap-page snap-start snap-always h-[calc(100dvh-4rem)] flex flex-col justify-center overflow-hidden";

  return (
    <>
      {/* 0208: JSON-LD Organization + WebSite (thông tin ở chân trang) */}
      <JsonLd
        data={{
          "@context": "https://schema.org",
          "@graph": [ORGANIZATION, { "@type": "WebSite", name: "CERINS", url: SITE_URL + "/", inLanguage: code, publisher: { "@id": ORGANIZATION["@id"] } }],
        }}
      />
      {/* 0088: trang 1 = ảnh trượt (gồm các ý của phần "Vì Sao Chọn CERINS" cũ) + dải Khách Hàng Và Dự Án. */}
      <div className={snapFull.replace("justify-center", "justify-start")}>
        <div className="flex-1 min-h-0">
          <HeroSlider slides={slides} locale={code} greeting={greeting} />
        </div>
        {SHOW_CLIENT_STRIP && partners.length > 0 && <ClientStrip partners={partners} label={siteText(code).values.clients} />}
      </div>
      <div className={snapFull}>
        <ServiceBento locale={code} />
      </div>
      <div className={snapFull}>
        <ServiceFlatMap steps={certSteps} locale={code} />
      </div>
      {/* 0174: khối Tin Tức cao vừa nội dung (không chiếm cả màn hình) để footer nằm ngay sau */}
      <div className="snap-page snap-start nt-snap">
        <NewsRoom posts={posts} locale={code} />
      </div>
    </>
  );
}
