import type { Metadata } from "next";
import { notFound } from "next/navigation";
import { buildLocalizedPath } from "@/src/lib/mockRepository";
import { isLocale } from "@/src/lib/i18n";
import { CONSENT_LOCALES, consentText } from "@/src/lib/candidateConsent";
import CandidateNotice from "@/components/CandidateNotice";

// 0135: Thông Báo Xử Lý Dữ Liệu Cá Nhân Ứng Viên – chỉ vi/en (ngôn ngữ khác 404).
interface Props {
  params: Promise<{ locale: string }>;
}

export async function generateMetadata({ params }: Props): Promise<Metadata> {
  const { locale } = await params;
  const t = consentText(locale);
  if (!t) return {};
  return {
    title: `${t.pageTitle} | CERINS`,
    alternates: { languages: Object.fromEntries(CONSENT_LOCALES.map((l) => [l, buildLocalizedPath(l, "/careers/privacy")])) },
  };
}

export default async function CandidatePrivacyPage({ params }: Props) {
  const { locale } = await params;
  if (!isLocale(locale)) notFound();
  const t = consentText(locale);
  if (!t) notFound();
  return (
    <div className="cr" lang={locale}>
      <section className="lb-hero cr-hero">
        <div className="lb-w">
          <h1>{t.pageTitle}</h1>
        </div>
      </section>
      <section className="lb-sec">
        <div className="lb-w">
          <CandidateNotice t={t} />
        </div>
      </section>
    </div>
  );
}
