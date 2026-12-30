import type { Metadata } from "next";
import Link from "next/link";
import { notFound } from "next/navigation";
import JsonLd, { breadcrumbList } from "@/components/JsonLd";
import ToolFrameHeight from "@/components/ToolFrameHeight";
import { buildLocalizedPath } from "@/src/lib/mockRepository";
import { toolArticles, visibleTools } from "@/src/lib/toolsServer";
import { TOOL_LOCALES, TOOL_MARKET, TOOLS_UI, fmtToolDate, toolLocale } from "@/src/lib/tools";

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
    title: `${r.tool.name[r.code]} | CERINS`,
    description: r.tool.desc[r.code],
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
  const name = tool.name[code];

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
        <div className="ct-meta">
          <span className={`ct-mk${tool.market === "global" ? " g" : ""}`}>{TOOL_MARKET[tool.market][code]}</span>
          <span className="ct-date">
            {t.updated}: {fmtToolDate(tool.updated)}
          </span>
        </div>
        <div className="ct-wrap">
          <div>
            <iframe
              className="ct-frame"
              src={`${tool.file}?lang=${code}`}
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
                {tool.steps[code].map((s) => (
                  <li key={s}>{s}</li>
                ))}
              </ol>
            </div>
            <div className="ct-box">
              <h2>{t.source}</h2>
              <p>
                {tool.source[code]} {t.updated}: {fmtToolDate(tool.updated)}.
              </p>
            </div>
            <div className="ct-box ct-warn">
              <p>{t.disclaimer}</p>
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
                      <Link href={buildLocalizedPath(code, s.path)}>{s.label[code]}</Link>
                    </li>
                  ))}
                </ul>
              </div>
            )}
            <Link className="ct-cta" href={buildLocalizedPath(code, "/contact")}>
              {t.contact}
            </Link>
          </aside>
        </div>
      </div>
      <ToolFrameHeight />
    </div>
  );
}
