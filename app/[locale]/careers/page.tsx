import type { Metadata } from "next";
import { notFound } from "next/navigation";
import { buildLocalizedPath, getEnabledLocales, getPosts } from "@/src/lib/mockRepository";
import { isLocale } from "@/src/lib/i18n";
import type { LocaleCode } from "@/src/lib/types";
import { CAREERS_EMAIL, COLLAB_PHONE, COLLAB_TEXT, libraryText } from "@/src/lib/libraryText";
import { sanitizePostHtml } from "@/src/lib/sanitizeHtml";

interface Props {
  params: Promise<{ locale: string }>;
}

export const dynamic = "force-dynamic";

const CAREERS_DESC: Record<string, string> = {
  vi: "Cơ hội việc làm và cộng tác tại CERINS Việt Nam trong lĩnh vực giám định và chứng nhận sản phẩm.",
  en: "Careers at CERINS: job openings and freelance cooperation in inspection and product certification.",
};

export async function generateMetadata({ params }: Props): Promise<Metadata> {
  const { locale } = await params;
  if (!isLocale(locale)) return {};
  const t = libraryText(locale as LocaleCode);
  const locales = await getEnabledLocales();
  const jobs = await Promise.all(locales.map(async (l) => ({ c: l.code, n: (await getPosts("jobs", l.code).catch(() => [])).length })));
  const withContent = jobs.filter(({ c, n }) => n > 0 || COLLAB_TEXT[c]).map(({ c }) => c);
  return {
    title: `${t.careers} | CERINS`,
    // 0221 (Brian duyệt 22/12): mô tả riêng VI/EN; ngôn ngữ khác dùng mô tả mặc định
    ...(CAREERS_DESC[locale] ? { description: CAREERS_DESC[locale] } : {}),
    // 0207: hreflang chỉ cho ngôn ngữ có nội dung (khung cộng tác viên hoặc tin tuyển dụng), giống sitemap
    alternates: { languages: Object.fromEntries(withContent.map((c) => [c, buildLocalizedPath(c, "/careers")])) },
  };
}

// Tin tuyển dụng = bài trong mục "Tuyển Dụng" của admin (board jobs), theo từng ngôn ngữ:
// tin của văn phòng Việt Nam chỉ đăng bản tiếng Việt thì chỉ hiện ở trang tiếng Việt.
export default async function CareersPage({ params }: Props) {
  const { locale } = await params;
  if (!isLocale(locale)) notFound();
  const code = locale as LocaleCode;
  const t = libraryText(code);
  const jobs = await getPosts("jobs", code).catch(() => []);
  const collab = COLLAB_TEXT[code];
  const mail = (subject?: string) => `mailto:${CAREERS_EMAIL}${subject ? `?subject=${encodeURIComponent(subject)}` : ""}`;

  return (
    <div className="cr" lang={code}>
      <section className="lb-hero cr-hero">
        <div className="lb-w">
          <h1>{t.careers}</h1>
        </div>
      </section>
      <section className="lb-sec">
        <div className="lb-w">
          {collab && (
            <div className="cr-collab">
              <h2>{collab.title}</h2>
              <p>{collab.text}</p>
              <ul>
                {collab.roles.map((r) => (
                  <li key={r}>{r}</li>
                ))}
              </ul>
              <div className="cr-collab-ct">
                <b>{collab.contact}</b>
                <a className="cr-chat zalo" href={COLLAB_PHONE.zalo} target="_blank" rel="noopener noreferrer">
                  Zalo
                </a>
                <a className="cr-chat wa" href={COLLAB_PHONE.whatsapp} target="_blank" rel="noopener noreferrer">
                  WhatsApp
                </a>
                <span>{COLLAB_PHONE.display}</span>
              </div>
            </div>
          )}
          {jobs.length === 0 ? (
            <div className="cr-empty">
              <b>{t.noJobsTitle}</b>
              <p>{t.noJobsText}</p>
              <a className="cr-mail" href={mail()}>
                ✉ {CAREERS_EMAIL}
              </a>
            </div>
          ) : (
            <>
              <p className="cr-intro">
                {t.jobsIntro}{" "}
                <a href={mail()}>{CAREERS_EMAIL}</a>
              </p>
              <div className="cr-list">
                {jobs.map((j) => (
                  <details key={j.slug} className="cr-job">
                    <summary>
                      <span>
                        <b>{j.title}</b>
                        {j.summary && <small>{j.summary}</small>}
                      </span>
                      <i aria-hidden>›</i>
                    </summary>
                    <div className="cr-body post-content" dangerouslySetInnerHTML={{ __html: sanitizePostHtml(j.content ?? "") }} />
                    <a className="cr-mail" href={mail(j.title)}>
                      ✉ {t.apply}
                    </a>
                  </details>
                ))}
              </div>
            </>
          )}
        </div>
      </section>
    </div>
  );
}
