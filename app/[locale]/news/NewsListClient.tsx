"use client";

import { useEffect, useMemo, useState } from "react";
import { useRouter, useSearchParams } from "next/navigation";
import { NEWS_UI, KNOWLEDGE_KINDS, KNOWLEDGE_INDUSTRIES, INDUSTRY_UI, industryLabel, kindLabel } from "@/src/lib/knowledge";

// 0186: so khớp không phân biệt hoa thường và dấu tiếng Việt
const norm = (s: string) => s.toLowerCase().normalize("NFD").replace(/[̀-ͯ]/g, "").replace(/đ/g, "d");
import { siteText } from "@/src/lib/siteText";
import Link from "next/link";
import Pagination from "@/components/Pagination";
import type { LocaleCode } from "@/src/lib/types";
import { stripMarketPrefix } from "@/src/lib/markets";

const DEFAULT_LOCALE: LocaleCode = "ko";
const PER_PAGE = 9;
const VIEW_KEY = "cerins-news-view";

export interface NewsListRow {
  id: number;
  slug: string;
  title: string;
  summary: string;
  published_at: string;
  author: string;
  category: "company" | "regulation" | "knowledge" | "other";
  // 시장 이름 (이미 현재 언어로 번역됨) / Tên thị trường, "" = không có
  market: string;
  // Mã thị trường (vn, eu, global…) – nhãn nước trước tiêu đề
  marketCode: string;
  images: string[];
  // Kiến Thức: loại bài ("" = không có) + chủ đề
  kind: string;
  industry: string; // 0186
  topics: string[];
}

interface NewsListClientProps {
  rows: NewsListRow[];
  locale: LocaleCode;
  // Đầu trang Tin Tức (Kiến Thức: bỏ, chỉ giữ đường dẫn + khung Kiến Thức)
  head: { homeHref: string; title: string; subtitle: string };
}

/** Nhãn nước dạng thẻ trước tiêu đề + tiêu đề đã bỏ "Tên nước:" ở đầu */
function MarketTitle({ row }: { row: NewsListRow }) {
  if (!row.market) return <>{row.title}</>;
  return (
    <>
      <span className={`news-mk${row.marketCode === "global" ? " g" : ""}`}>{row.market}</span>
      {stripMarketPrefix(row.title, row.market)}
    </>
  );
}

type View = "grid" | "list";

/** Card image: first picture of the post (thumbnail or first image in the text). */
function CardImage({ src }: { src: string }) {
  return (
    // eslint-disable-next-line @next/next/no-img-element
    <img
      src={src}
      alt=""
      loading="lazy"
      className="absolute inset-0 w-full h-full object-cover transition-transform duration-500 group-hover:scale-[1.03]"
    />
  );
}

function localized(path: string, locale: LocaleCode): string {
  if (locale === DEFAULT_LOCALE) return path;
  return "/" + locale + path;
}

export default function NewsListClient({ rows, locale, head }: NewsListClientProps) {
  const t = siteText(locale).news;
  const u = NEWS_UI[locale] ?? NEWS_UI.en;
  const iu = INDUSTRY_UI[locale] ?? INDUSTRY_UI.en;
  const router = useRouter();
  const params = useSearchParams();
  const rawCat = params.get("cat");
  const cat: "all" | NewsListRow["category"] =
    rawCat === "company" || rawCat === "regulation" || rawCat === "knowledge" || rawCat === "other" ? rawCat : "all";
  const [page, setPage] = useState(1);
  const [market, setMarket] = useState("");
  const [kind, setKind] = useState("");
  const [topic, setTopic] = useState(""); // 0186: giá trị = ngành
  const [q, setQ] = useState("");
  const [view, setView] = useState<View>("grid");
  const isKnowledge = cat === "knowledge";

  // Đổi loại tin → cập nhật ?cat= (menu Tin Tức trỏ tới /news?cat=...)
  const setCat = (c: string) => {
    const q = new URLSearchParams(params.toString());
    if (c === "all") q.delete("cat");
    else q.set("cat", c);
    const qs = q.toString();
    // Dùng đường dẫn thật trên trình duyệt (có tiền tố ngôn ngữ, vd /vi/news)
    const path = window.location.pathname;
    router.replace(qs ? `${path}?${qs}` : path, { scroll: false });
  };
  useEffect(() => {
    setPage(1);
    setMarket("");
    setKind("");
    setTopic("");
    setQ("");
  }, [cat]);

  // 보기 방식(카드/목록)은 방문자 브라우저에 기억
  useEffect(() => {
    try {
      const v = localStorage.getItem(VIEW_KEY);
      if (v === "list" || v === "grid") setView(v);
    } catch {}
  }, []);
  const changeView = (v: View) => {
    setView(v);
    try {
      localStorage.setItem(VIEW_KEY, v);
    } catch {}
  };

  const inCat = cat === "all" ? rows : rows.filter((r) => r.category === cat);
  const markets = useMemo(() => Array.from(new Set(inCat.map((r) => r.market).filter(Boolean))).sort(), [inCat]);
  const kinds = useMemo(() => KNOWLEDGE_KINDS.filter((k) => inCat.some((r) => r.kind === k)), [inCat]);
  const industries = useMemo(() => KNOWLEDGE_INDUSTRIES.filter((k) => inCat.some((r) => r.industry === k)), [inCat]);
  const qn = norm(q.trim());
  const filtered = inCat.filter(
    (r) =>
      (!market || r.market === market) &&
      (!kind || r.kind === kind) &&
      (!topic || r.industry === topic) &&
      (!qn || norm([r.title, r.summary, ...r.topics].join(" ")).includes(qn)),
  );
  const totalPages = Math.max(1, Math.ceil(filtered.length / PER_PAGE));
  const start = (page - 1) * PER_PAGE;
  const items = filtered.slice(start, start + PER_PAGE);
  const catLabel = (c: NewsListRow["category"]) =>
    c === "regulation" ? t.catRegulation : c === "other" ? t.catOther : c === "knowledge" ? u.catKnowledge : t.catCompany;
  const catColor = (c: NewsListRow["category"]) =>
    c === "regulation" ? "text-[#E2014C]" : c === "other" ? "text-gray-500" : c === "knowledge" ? "text-[#8a6d1f]" : "text-[#4C4C3C]";
  // Dòng phụ dưới thẻ: tin → thị trường; kiến thức → loại bài
  const subLabel = (r: NewsListRow) =>
    r.category === "knowledge" ? kindLabel(r.kind, locale) || r.market : r.market;
  const catOptions: { key: "all" | NewsListRow["category"]; label: string }[] = [
    { key: "all", label: t.filterAll },
    { key: "company", label: t.catCompany },
    { key: "regulation", label: t.catRegulation },
    { key: "knowledge", label: u.catKnowledge },
    { key: "other", label: t.catOther },
  ];
  const resetPage = () => setPage(1);

  return (
    <div className="bg-white">
    <div className="max-w-6xl mx-auto px-4 sm:px-6 lg:px-8 pt-8 pb-16">
      <nav className="flex items-center gap-2 text-xs text-gray-400 mb-4">
        <Link href={head.homeHref} className="hover:text-(--brand) transition">{u.home}</Link>
        <span>/</span>
        {isKnowledge ? (
          <>
            <button type="button" onClick={() => setCat("all")} className="hover:text-(--brand) transition">{u.news}</button>
            <span>/</span>
            <span className="text-gray-600">{u.catKnowledge}</span>
          </>
        ) : (
          <span className="text-gray-600">{u.news}</span>
        )}
      </nav>
      {!isKnowledge && (
        <div className="mb-8">
          <h1 className="text-2xl sm:text-3xl font-bold text-[#13233f]">{head.title}</h1>
          {head.subtitle && <p className="mt-2 text-sm text-gray-500">{head.subtitle}</p>}
        </div>
      )}
      {isKnowledge && (
        <div className="kn-lhead">
          <h2>{u.knowledgeTitle}</h2>
          <p>{u.knowledgeLead}</p>
        </div>
      )}
      {/* Bộ lọc: loại tin (nút bo tròn) + thị trường / loại bài / chủ đề + chuyển lưới/danh sách */}
      <div className="flex flex-wrap items-center gap-3 mb-8">
        <div className="news-chips -mx-4 px-4 sm:mx-0 sm:px-0 w-[calc(100%+2rem)] sm:w-auto flex gap-2 overflow-x-auto sm:flex-wrap" role="tablist" aria-label={u.type}>
          {catOptions.map((o) => (
            <button
              key={o.key}
              type="button"
              role="tab"
              aria-selected={cat === o.key}
              onClick={() => setCat(o.key)}
              className={`shrink-0 rounded-full border px-4 py-2 text-sm font-medium transition-colors ${
                cat === o.key
                  ? "border-[#13233f] bg-[#13233f] text-white"
                  : "border-gray-300 bg-white text-[#13233f] hover:border-[#13233f]"
              }`}
            >
              {o.label}
            </button>
          ))}
        </div>
        {isKnowledge && kinds.length > 1 && (
          <PillSelect icon="kind" label={u.kind} value={kind} onChange={(v) => { setKind(v); resetPage(); }}>
            <option value="">{u.kind}: {u.all}</option>
            {kinds.map((k) => (
              <option key={k} value={k}>{kindLabel(k, locale)}</option>
            ))}
          </PillSelect>
        )}
        {isKnowledge && industries.length > 0 && (
          <PillSelect icon="topic" label={iu.industry} value={topic} onChange={(v) => { setTopic(v); resetPage(); }}>
            <option value="">{iu.industry}: {u.all}</option>
            {industries.map((x) => (
              <option key={x} value={x}>{industryLabel(x, locale)}</option>
            ))}
          </PillSelect>
        )}
        {isKnowledge && (
          <label className="kn-search">
            <svg width="16" height="16" fill="none" viewBox="0 0 24 24" stroke="currentColor" aria-hidden>
              <path strokeLinecap="round" strokeWidth={2.2} d="M21 21l-4.35-4.35M17 11a6 6 0 11-12 0 6 6 0 0112 0z" />
            </svg>
            <input type="search" value={q} onChange={(e) => { setQ(e.target.value); resetPage(); }} placeholder={iu.search} aria-label={iu.search} />
          </label>
        )}
        {!isKnowledge && markets.length > 0 && (
          <PillSelect icon="world" label={u.market} value={market} onChange={(v) => { setMarket(v); resetPage(); }}>
            <option value="">{u.market}: {u.all}</option>
            {markets.map((x) => (
              <option key={x} value={x}>{x}</option>
            ))}
          </PillSelect>
        )}
        <div className="news-view ml-auto flex overflow-hidden rounded-lg border border-gray-300 bg-white" role="group" aria-label="view">
          {(["grid", "list"] as View[]).map((v) => (
            <button
              key={v}
              type="button"
              onClick={() => changeView(v)}
              aria-pressed={view === v}
              title={v === "grid" ? "Grid" : "List"}
              className={`w-10 h-9 flex items-center justify-center transition-colors ${
                view === v ? "is-on bg-[#4C4C3C] text-white" : "text-gray-500 hover:text-[#4C4C3C]"
              }`}
            >
              {v === "grid" ? (
                <svg className="w-4 h-4" viewBox="0 0 24 24" fill="currentColor" aria-hidden>
                  <rect x="3" y="3" width="7" height="7" rx="1" /><rect x="14" y="3" width="7" height="7" rx="1" />
                  <rect x="3" y="14" width="7" height="7" rx="1" /><rect x="14" y="14" width="7" height="7" rx="1" />
                </svg>
              ) : (
                <svg className="w-4 h-4" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth={2.2} strokeLinecap="round" aria-hidden>
                  <path d="M4 6h16M4 12h16M4 18h16" />
                </svg>
              )}
            </button>
          ))}
        </div>
      </div>

      {items.length === 0 && <p className="py-16 text-center text-gray-500">{u.empty}</p>}

      {items.length === 0 ? null : view === "grid" && isKnowledge ? (
        <div className="kn-cards">
          {items.map((item) => (
            <Link key={item.id} href={localized(`/news/${item.slug}`, locale)} className="kn-card">
              <div className="ph">
                {item.images.length > 0 ? (
                  // eslint-disable-next-line @next/next/no-img-element
                  <img src={item.images[0]} alt="" loading="lazy" />
                ) : null}
              </div>
              <div className="bd">
                <div className="mt">
                  {kindLabel(item.kind, locale) && <span className="kd">{kindLabel(item.kind, locale)}</span>}
                </div>
                <h3><MarketTitle row={item} /></h3>
                {item.summary && <p>{item.summary}</p>}
              </div>
            </Link>
          ))}
        </div>
      ) : view === "grid" ? (
        <div className="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-3 gap-5">
          {items.map((item) => (
            <Link
              key={item.id}
              href={localized(`/news/${item.slug}`, locale)}
              className="news-card group flex flex-col overflow-hidden rounded-2xl border border-[#e6e8ec] bg-white shadow-[0_2px_10px_rgba(19,35,63,0.06)] transition-shadow hover:shadow-[0_10px_28px_rgba(19,35,63,0.14)]"
            >
              <div className="relative aspect-[16/9] overflow-hidden bg-[#4C4C3C]">
                {item.images.length > 0 ? (
                  <CardImage src={item.images[0]} />
                ) : (
                  <div className="absolute inset-0 flex flex-col items-center justify-center gap-2">
                    {/* eslint-disable-next-line @next/next/no-img-element */}
                    <img src="/cerins_logo.png" alt="" className="h-11 w-auto rounded-full bg-white px-2 py-1" />
                    <span className="text-[13px] tracking-wide text-[#e4e4dc]">{catLabel(item.category)}</span>
                  </div>
                )}
              </div>
              {/* Thẻ gọn: chỉ ảnh + tiêu đề */}
              <div className="flex flex-1 flex-col px-5 pt-4 pb-5">
                <h3 className="text-[17px] font-bold leading-snug text-[#111827] line-clamp-2 min-h-[2.8em] transition-colors group-hover:text-(--brand)">
                  <MarketTitle row={item} />
                </h3>
              </div>
            </Link>
          ))}
        </div>
      ) : (
        <div className="border border-gray-200 rounded-lg overflow-hidden bg-white">
          <div className="hidden sm:grid grid-cols-[150px_1fr_110px] gap-4 bg-(--brand) text-xs font-semibold text-gray-300 uppercase tracking-wider px-4 py-3">
            <span>{t.colCategory}</span>
            <span>{t.colTitle}</span>
            <span className="text-right">{t.colDate}</span>
          </div>
          {items.map((item) => (
            <Link
              key={item.id}
              href={localized(`/news/${item.slug}`, locale)}
              className="news-row group grid grid-cols-1 sm:grid-cols-[150px_1fr_110px] gap-1 sm:gap-4 items-center px-4 py-3.5 border-b border-gray-100 last:border-b-0 hover:bg-[#faf9f6] transition-colors"
            >
              <span className="hidden sm:block">
                <span
                  className={`news-tag inline-block text-xs font-semibold ${catColor(item.category)}`}
                >
                  {catLabel(item.category)}
                </span>
                {subLabel(item) && <span className="news-mkt block mt-1 text-xs text-gray-500">{subLabel(item)}</span>}
              </span>
              <span>
                <span className="news-title block text-[15px] font-semibold text-gray-900 transition-colors">
                  <MarketTitle row={item} />
                </span>
                <span className="text-[13.5px] text-gray-500 mt-0.5 line-clamp-1">{item.summary}</span>
                <span className="sm:hidden block text-xs text-gray-400 mt-1">
                  {catLabel(item.category)}
                  {subLabel(item) ? ` · ${subLabel(item)}` : ""} · {fmtDate(item.published_at, locale)}
                </span>
              </span>
              <span className="hidden sm:block text-sm text-gray-500 text-right">{fmtDate(item.published_at, locale)}</span>
            </Link>
          ))}
        </div>
      )}

      <Pagination
        currentPage={page}
        totalPages={totalPages}
        onPageChange={(p) => {
          setPage(p);
          window.scrollTo({ top: 0, behavior: "smooth" });
        }}
      />
    </div>
    </div>
  );
}

function fmtDate(d: string, locale: LocaleCode): string {
  const m = /^(\d{4})-(\d{2})-(\d{2})/.exec(d || "");
  if (!m) return d;
  return locale === "ko" || locale === "zh" || locale === "ja" ? `${m[1]}.${m[2]}.${m[3]}` : `${m[3]}/${m[2]}/${m[1]}`;
}

const PILL_ICONS: Record<string, React.ReactNode> = {
  world: <path d="M12 21a9 9 0 1 0 0-18 9 9 0 0 0 0 18Zm-9-9h18M12 3c2.5 2.6 3.8 5.6 3.8 9s-1.3 6.4-3.8 9c-2.5-2.6-3.8-5.6-3.8-9S9.5 5.6 12 3Z" />,
  kind: <path d="M4 6h16M4 12h10M4 18h7" />,
  topic: <path d="M7 7h.01M3 11.6V4a1 1 0 0 1 1-1h7.6a1 1 0 0 1 .7.3l8.4 8.4a1 1 0 0 1 0 1.4l-7.6 7.6a1 1 0 0 1-1.4 0L3.3 12.3a1 1 0 0 1-.3-.7Z" />,
};

function PillSelect({
  icon,
  label,
  value,
  onChange,
  children,
}: {
  icon: keyof typeof PILL_ICONS;
  label: string;
  value: string;
  onChange: (v: string) => void;
  children: React.ReactNode;
}) {
  return (
    <label className="news-filter-select relative inline-flex items-center">
      <span className="sr-only">{label}</span>
      <svg className="pointer-events-none absolute left-3.5 w-4 h-4 text-[#E2014C]" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth={1.8} strokeLinecap="round" strokeLinejoin="round" aria-hidden>
        {PILL_ICONS[icon]}
      </svg>
      <select
        value={value}
        onChange={(e) => onChange(e.target.value)}
        className="appearance-none rounded-full border border-gray-300 bg-white py-2 pl-10 pr-9 text-sm font-medium text-[#13233f] hover:border-[#13233f] focus:border-[#13233f] focus:outline-none cursor-pointer"
      >
        {children}
      </select>
      <svg className="pointer-events-none absolute right-3.5 w-3.5 h-3.5 text-gray-500" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth={2.2} strokeLinecap="round" aria-hidden>
        <path d="m6 9 6 6 6-6" />
      </svg>
    </label>
  );
}
