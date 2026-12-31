import type { Metadata } from "next";
import Link from "next/link";
import { notFound } from "next/navigation";
import JsonLd, { breadcrumbList } from "@/components/JsonLd";
import ToolFrameHeight from "@/components/ToolFrameHeight";
import ContactButton from "@/components/ContactButton";
import { buildLocalizedPath } from "@/src/lib/mockRepository";
import { toolArticles, visibleTools } from "@/src/lib/toolsServer";
import { TOOL_LOCALES, TOOL_MARKET, TOOLS_UI, toolLang, toolLocale, tr } from "@/src/lib/tools";

// 0259 (Brian 30/12): trang riêng từng công cụ – nhúng file công cụ có sẵn (public/tools/...), không viết lại.
export const dynamic = "force-dynamic";

interface Props {
  params: Promise<{ locale: string; tool: string }>;
}

async function load(locale: string, slug: string) {
  const code = toolLocale(locale);
  if (!code) return null;
  const tool = (await visibleTools()).find((t) => t.slug === slug);
  return tool ? { code, tool } : null;
}

export async function generateMetadata({ params }: Props): Promise<Metadata> {
  const { locale, tool: slug } = await params;
  const r = await load(locale, slug);
  if (!r) return {};
  return {
    title: `${tr(r.tool.name, r.code)} | CERINS`,
    description: tr(r.tool.desc, r.code),
    alternates: { languages: Object.fromEntries(TOOL_LOCALES.map((l) => [l, buildLocalizedPath(l, `/tools/${slug}`)])) },
  };
}

export default async function ToolPage({ params }: Props) {
  const { locale, tool: slug } = await params;
  const r = await load(locale, slug);
  if (!r) notFound();
  const { code, tool } = r;
  const t = TOOLS_UI[code];
  const articles = await toolArticles(tool, code);
  const name = tr(tool.name, code);

  return (
    <div className="bg-white">
      <JsonLd
        data={{
          "@context": "https://schema.org",
          ...breadcrumbList([
            { name: t.home, path: buildLocalizedPath(code, "/") },
            { name: t.news, path: buildLocalizedPath(code, "/news") },
            { name: t.title, path: buildLocalizedPath(code, "/tools") },
            { name },
          ]),
        }}
      />
      <div className="max-w-6xl mx-auto px-4 sm:px-6 lg:px-8 pt-8 pb-16">
        <nav className="ct-crumb" aria-label="Breadcrumb">
          <Link href={buildLocalizedPath(code, "/")}>{t.home}</Link>
          <span>/</span>
          <Link href={buildLocalizedPath(code, "/news")}>{t.news}</Link>
          <span>/</span>
          <Link href={buildLocalizedPath(code, "/tools")}>{t.title}</Link>
          <span>/</span>
          {name}
        </nav>
        <h1 className="ct-h1">{name}</h1>
        {/* 0262 (Brian 30/12): câu lưu ý dưới tiêu đề; không hiện ngày cập nhật, bỏ ô Nguồn Dữ Liệu */}
        <p className="ct-note">
          {t.disclaimer}
          {t.enNote && toolLang(code, tool) !== code ? ` ${t.enNote}` : ""}
        </p>
        <div className="ct-meta">
          <span className={`ct-mk${tool.market === "global" ? " g" : ""}`}>{TOOL_MARKET[tool.market][code]}</span>
        </div>
        <div className="ct-wrap">
          <div>
            <iframe
              className="ct-frame"
              src={`${tool.file}?lang=${toolLang(code, tool)}`}
              title={name}
              width="100%"
              height={tool.height}
              data-cerins-tool={tool.slug}
            />
          </div>
          <aside className="ct-side">
            <div className="ct-box">
              <h2>{t.howTo}</h2>
              <ol>
                {tr(tool.steps, code).map((s) => (
                  <li key={s}>{s}</li>
                ))}
              </ol>
            </div>
            {articles.length > 0 && (
              <div className="ct-box">
                <h2>{t.articles}</h2>
                <ul>
                  {articles.map((a) => (
                    <li key={a.slug}>
                      <Link href={buildLocalizedPath(code, `/news/${a.slug}`)}>{a.title}</Link>
                    </li>
                  ))}
                </ul>
              </div>
            )}
            {tool.services && tool.services.length > 0 && (
              <div className="ct-box">
                <h2>{t.services}</h2>
                <ul>
                  {tool.services.map((s) => (
                    <li key={s.path}>
                      <Link href={buildLocalizedPath(code, s.path)}>{tr(s.label, code)}</Link>
                    </li>
                  ))}
                </ul>
              </div>
            )}
            {/* 0271 (Brian 31/12): mọi nút Liên Hệ mở popup */}
            <ContactButton className="ct-cta w-full cursor-pointer" label={t.contact} />
          </aside>
        </div>
      </div>
      <ToolFrameHeight />
    </div>
  );
}
