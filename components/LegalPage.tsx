import Link from "next/link";
import LegalToc from "@/components/LegalToc";
import type { LocaleCode } from "@/src/lib/types";
import { DEFAULT_LOCALE } from "@/src/lib/i18n";

// 0184: bố cục riêng cho 2 trang pháp lý (Chính Sách Bảo Mật, Điều Khoản Sử Dụng).
// Nội dung trong CSDL giữ nguyên: p.lead + dòng "Cập nhật lần cuối" đưa lên đầu trang, mỗi h2 thành một mục đánh số, mục lục bên trái.
export const LEGAL_SLUGS = ["privacy-policy", "terms-of-use"] as const;

const TOC_LABEL: Record<LocaleCode, string> = {
  vi: "Mục Lục",
  en: "Contents",
  ko: "목차",
  ru: "Содержание",
  kk: "Мазмұны",
  zh: "目录",
  ja: "目次",
};

type Section = { n: string; title: string; body: string };

function parse(html: string) {
  let rest = html;
  const leadM = rest.match(/<p class="lead">([\s\S]*?)<\/p>/);
  if (leadM) rest = rest.replace(leadM[0], "");
  const first = rest.search(/<h2[\s>]/);
  const pre = first >= 0 ? rest.slice(0, first) : "";
  const updM = pre.match(/<p>\s*<strong>([\s\S]*?)<\/strong>([\s\S]*?)<\/p>/);
  const parts = (first >= 0 ? rest.slice(first) : rest).split(/<h2[^>]*>([\s\S]*?)<\/h2>/);
  const sections: Section[] = [];
  for (let i = 1; i < parts.length; i += 2) {
    sections.push({
      n: String(sections.length + 1).padStart(2, "0"),
      title: parts[i].replace(/^\s*\d+\.\s*/, ""),
      body: parts[i + 1] ?? "",
    });
  }
  return { lead: leadM?.[1] ?? null, updLabel: updM?.[1] ?? null, updValue: updM?.[2]?.trim() ?? null, sections };
}

const href = (slug: string, locale: LocaleCode) => (locale === DEFAULT_LOCALE ? `/${slug}` : `/${locale}/${slug}`);

export default function LegalPage({
  slug,
  locale,
  title,
  content,
  tabs,
}: {
  slug: string;
  locale: LocaleCode;
  title: string;
  content: string;
  tabs: { slug: string; title: string }[];
}) {
  const { lead, updLabel, updValue, sections } = parse(content);
  return (
    <>
      <section className="lg-head">
        <div className="lg-w">
          {tabs.length > 1 && (
            <nav className="lg-tabs">
              {tabs.map((t) => (
                <Link key={t.slug} href={href(t.slug, locale)} className={t.slug === slug ? "on" : undefined}>
                  {t.title}
                </Link>
              ))}
            </nav>
          )}
          <h1>{title}</h1>
          {lead && <p className="lg-lead" dangerouslySetInnerHTML={{ __html: lead }} />}
          {updLabel && (
            <div className="lg-upd">
              <span dangerouslySetInnerHTML={{ __html: updLabel }} /> <b dangerouslySetInnerHTML={{ __html: updValue ?? "" }} />
            </div>
          )}
        </div>
      </section>
      <div className="lg-body lg-w">
        <LegalToc label={TOC_LABEL[locale] ?? TOC_LABEL.en} items={sections.map((s) => ({ n: s.n, title: s.title }))} />
        <article className={`lg-doc post-content${locale === "zh" || locale === "ja" ? " cjk" : ""}`} lang={locale}>
          {sections.map((s, i) => (
            <section key={s.n} id={`muc-${i + 1}`} className={`lg-sec${i === sections.length - 1 ? " lg-contact" : ""}`}>
              <h2>
                <span className="lg-n">{s.n}</span>
                <span dangerouslySetInnerHTML={{ __html: s.title }} />
              </h2>
              <div dangerouslySetInnerHTML={{ __html: s.body }} />
            </section>
          ))}
        </article>
      </div>
    </>
  );
}
