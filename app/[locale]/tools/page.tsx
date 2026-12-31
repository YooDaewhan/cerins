import type { Metadata } from "next";
import Link from "next/link";
import { notFound } from "next/navigation";
import JsonLd, { breadcrumbList } from "@/components/JsonLd";
import ToolsBrowser, { type ToolCardData } from "@/components/ToolsBrowser";
import { buildLocalizedPath } from "@/src/lib/mockRepository";
import { visibleTools } from "@/src/lib/toolsServer";
import { TOOL_LOCALES, TOOL_MARKET, TOOLS_UI, toolLang, toolLocale, tr, type ToolMarket } from "@/src/lib/tools";

// 0259 (Brian 30/12): trang Công Cụ Tra Cứu. 0264: đủ 7 ngôn ngữ (công cụ ở ko/ru/kk/zh/ja hiện bản EN).
export const dynamic = "force-dynamic";

interface Props {
  params: Promise<{ locale: string }>;
}

export async function generateMetadata({ params }: Props): Promise<Metadata> {
  const { locale } = await params;
  const code = toolLocale(locale);
  if (!code) return {};
  const t = TOOLS_UI[code];
  return {
    title: `${t.title} | CERINS`,
    description: t.lead,
    alternates: { languages: Object.fromEntries(TOOL_LOCALES.map((l) => [l, buildLocalizedPath(l, "/tools")])) },
  };
}

export default async function ToolsPage({ params }: Props) {
  const { locale } = await params;
  const code = toolLocale(locale);
  if (!code) notFound();
  const t = TOOLS_UI[code];
  const tools = await visibleTools();
  const data: ToolCardData[] = tools.map((x) => ({
    slug: x.slug,
    href: buildLocalizedPath(code, `/tools/${x.slug}`),
    icon: x.icon,
    market: x.market,
    marketLabel: TOOL_MARKET[x.market][code],
    name: tr(x.name, code),
    desc: tr(x.desc, code),
    isNew: !!x.isNew,
  }));
  const markets = [...new Set(tools.map((x) => x.market))].map((m: ToolMarket) => ({ key: m, label: TOOL_MARKET[m][code] }));

  return (
    <div className="bg-white">
      <JsonLd
        data={{
          "@context": "https://schema.org",
          ...breadcrumbList([
            { name: t.home, path: buildLocalizedPath(code, "/") },
            { name: t.news, path: buildLocalizedPath(code, "/news") },
            { name: t.title },
          ]),
        }}
      />
      <div className="max-w-6xl mx-auto px-4 sm:px-6 lg:px-8 pt-8 pb-16">
        <nav className="ct-crumb" aria-label="Breadcrumb">
          <Link href={buildLocalizedPath(code, "/")}>{t.home}</Link>
          <span>/</span>
          <Link href={buildLocalizedPath(code, "/news")}>{t.news}</Link>
          <span>/</span>
          {t.title}
        </nav>
        <h1 className="ct-h1">{t.title}</h1>
        <p className="ct-lead">
          {t.lead}
          {/* 0268: chỉ nhắc "giao diện tiếng Anh" khi còn công cụ đang hiện chưa có ngôn ngữ này */}
          {t.enNote && tools.some((x) => toolLang(code, x) !== code) ? ` ${t.enNote}` : ""}
        </p>
        <ToolsBrowser
          tools={data}
          markets={markets}
          t={{
            search: t.search, all: t.all, cards: t.cards, table: t.table, colTool: t.colTool, colMarket: t.colMarket,
            open: t.open, isNew: t.isNew, empty: t.empty,
          }}
        />
      </div>
    </div>
  );
}
