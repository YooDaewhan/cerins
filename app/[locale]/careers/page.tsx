import type { Metadata } from "next";
import { notFound } from "next/navigation";
import { buildLocalizedPath, getEnabledLocales, getPosts } from "@/src/lib/mockRepository";
import { isLocale } from "@/src/lib/i18n";
import type { LocaleCode } from "@/src/lib/types";
import { CAREERS_EMAIL, COLLAB_PHONE, COLLAB_TEXT, libraryText } from "@/src/lib/libraryText";
import { sanitizePostHtml } from "@/src/lib/sanitizeHtml";
import { consentText } from "@/src/lib/candidateConsent";
import CandidateConsentGate from "@/components/CandidateConsentGate";

interface Props {
  params: Promise<{ locale: string }>;
}

export const dynamic = "force-dynamic";

export async function generateMetadata({ params }: Props): Promise<Metadata> {
  const { locale } = await params;
  if (!isLocale(locale)) return {};
  const t = libraryText(locale as LocaleCode);
  const locales = await getEnabledLocales();
  return {
    title: `${t.careers} | CERINS`,
    alternates: { languages: Object.fromEntries(locales.map((l) => [l.code, buildLocalizedPath(l.code, "/careers")])) },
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
  // 0135: vi/en – mọi nút gửi CV phải qua cửa sổ đồng ý (data-consent); ngôn ngữ khác giữ nguyên.
  const consent = consentText(code);
  const gate = (ch: "email" | "zalo" | "whatsapp") => (consent ? { "data-consent": ch } : {});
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
                <a className="cr-chat zalo" href={COLLAB_PHONE.zalo} {...gate("zalo")} target="_blank" rel="noopener noreferrer">
                  Zalo
                </a>
                <a className="cr-chat wa" href={COLLAB_PHONE.whatsapp} {...gate("whatsapp")} target="_blank" rel="noopener noreferrer">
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
              <a className="cr-mail" href={mail()} {...gate("email")}>
                ✉ {CAREERS_EMAIL}
              </a>
            </div>
          ) : (
            <>
              <p className="cr-intro">
                {t.jobsIntro}{" "}
                <a href={mail()} {...gate("email")}>{CAREERS_EMAIL}</a>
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
                    <a className="cr-mail" href={mail(j.title)} {...gate("email")}>
                      ✉ {t.apply}
                    </a>
                  </details>
                ))}
              </div>
            </>
          )}
          {consent && (
            <div className="cr-pd">
              <i aria-hidden>🔒</i>
              <div>
                <b>{consent.boxTitle}</b>
                <p>{consent.boxText}</p>
                <a href={buildLocalizedPath(code, "/careers/privacy")}>{consent.boxLink} ›</a>
              </div>
            </div>
          )}
        </div>
      </section>
      {consent && <CandidateConsentGate t={consent} locale={code} />}
    </div>
  );
}
