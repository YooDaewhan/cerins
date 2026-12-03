import type { Metadata } from "next";
import { notFound } from "next/navigation";
import HeroSlider from "@/components/HeroSlider";
import ServiceBento from "@/components/ServiceBento";
import { type Step } from "@/components/ServiceProcess";
import ServiceFlatMap from "@/components/ServiceFlatMap";
import ServiceValues from "@/components/ServiceValues";
import PartnerSlider from "@/components/PartnerSlider";
import NewsRoom from "@/components/NewsRoom";
import {
  getAlternateUrls,
  getHeroVideo,
  getCountryBackgrounds,
  getHomeSlides,
  getPageWithTranslation,
  getPosts,
  listCertificationCountries,
  listHeroTags,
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
import { getCurrentUser } from "@/src/lib/auth";
import type { LocaleCode } from "@/src/lib/types";

interface Props {
  params: Promise<{ locale: string }>;
}

export async function generateMetadata({ params }: Props): Promise<Metadata> {
  const { locale } = await params;
  if (!isLocale(locale)) return {};
  const home = await getPageWithTranslation("home", locale as LocaleCode);
  if (!home) return {};
  return {
    title: home.translation.meta_title,
    description: home.translation.meta_description,
    alternates: {
      languages: Object.fromEntries(
        (await getAlternateUrls("home")).map((a) => [a.locale, a.url]),
      ),
    },
  };
}

export default async function HomePage({ params }: Props) {
  const { locale } = await params;
  if (!isLocale(locale)) notFound();
  const code = locale as LocaleCode;

  const [slides, partners, posts, certCountries, heroTags, heroVideo, currentUser, countryBgs] =
    await Promise.all([
      getHomeSlides(code),
      listPartners(),
      getPosts("news", code),
      listCertificationCountries(code),
      listHeroTags(code, 20),
      getHeroVideo(),
      getCurrentUser(),
      getCountryBackgrounds(),
    ]);

  const fixedCertSlugs = [
    "russia-trcu",
    "russia-gost-r",
    "russia-metrology",
    "russia-trcu-ex",
    "russia-fire-safety",
  ];
  const fixedCerts = await Promise.all(
    fixedCertSlugs.map(async (slug) => {
      const p = await getPageWithTranslation(slug, code);
      return { slug, title: p?.translation.title ?? slug };
    }),
  );

  const feedbackUser = currentUser
    ? {
        login_id: currentUser.login_id,
        email: currentUser.email,
        user_level: currentUser.user_level,
        company: currentUser.company,
        job_title: currentUser.job_title,
      }
    : null;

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
      <div className={snapFull}>
        <HeroSlider
          slides={slides}
          locale={code}
          tags={heroTags}
          fixedCerts={fixedCerts}
          // ponytail: 왼쪽 줄(5개)과 높이를 맞추려고 5개까지만.
          countries={certCountries.slice(0, 5).map((c) => ({
            // ponytail: 국가명만 남기려고 꼬리의 "인증/Certification"만 제거. 다른 언어는 제목 그대로.
            title: c.title.replace(/\s*(인증|certification)\s*$/i, ""),
            slug: c.slug,
          }))}
          feedbackUser={feedbackUser}
          heroVideo={heroVideo}
        />
      </div>
      <div className={snapFull}>
        <ServiceBento locale={code} />
      </div>
      <div className={snapFull}>
        <ServiceFlatMap steps={certSteps} locale={code} />
      </div>
      <div className={snapFull}>
        <ServiceValues locale={code} />
      </div>
      <PartnerSlider partners={partners} />
      <div className={snapFull}>
        <NewsRoom posts={posts} locale={code} />
      </div>
    </>
  );
}
