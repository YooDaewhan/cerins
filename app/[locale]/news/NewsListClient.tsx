"use client";

import { useEffect, useMemo, useState } from "react";
import { useRouter, useSearchParams } from "next/navigation";
import { NEWS_UI, KNOWLEDGE_KINDS, kindLabel } from "@/src/lib/knowledge";
import { siteText } from "@/src/lib/siteText";
import Link from "next/link";
import Pagination from "@/components/Pagination";
import type { LocaleCode } from "@/src/lib/types";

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
  images: string[];
  // Kiến Thức: loại bài ("" = không có) + chủ đề
  kind: string;
  topics: string[];
}

interface NewsListClientProps {
  rows: NewsListRow[];
  locale: LocaleCode;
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

export default function NewsListClient({ rows, locale }: NewsListClientProps) {
  const t = siteText(locale).news;
  const u = NEWS_UI[locale] ?? NEWS_UI.en;
  const router = useRouter();
  const params = useSearchParams();
  const rawCat = params.get("cat");
  const cat: "all" | NewsListRow["category"] =
    rawCat === "company" || rawCat === "regulation" || rawCat === "knowledge" || rawCat === "other" ? rawCat : "all";
  const [page, setPage] = useState(1);
  const [market, setMarket] = useState("");
  const [kind, setKind] = useState("");
  const [topic, setTopic] = useState("");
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
  const topics = useMemo(() => Array.from(new Set(inCat.flatMap((r) => r.topics))).sort(), [inCat]);
  const filtered = inCat.filter(
    (r) =>
      (!market || r.market === market) &&
      (!kind || r.kind === kind) &&
      (!topic || r.topics.includes(topic)),
  );
  const totalPages = Math.max(1, Math.ceil(filtered.length / PER_PAGE));
  const start = (page - 1) * PER_PAGE;
  const items = filtered.slice(start, start + PER_PAGE);
  const catLabel = (c: NewsListRow["category"]) =>
    c === "regulation" ? t.catRegulation : c === "other" ? t.catOther : c === "knowledge" ? u.catKnowledge : t.catCompany;
  const catColor = (c: NewsListRow["category"]) =>
    c === "regulation" ? "text-[#E2014C]" : c === "other" ? "text-gray-500" : c === "knowledge" ? "text-[#8a6d1f]" : "text-[#4C4C3C]";
  const tagColor = (c: NewsListRow["category"]) =>
    c === "regulation"
      ? "bg-[#fde6ee] text-[#E2014C]"
      : c === "other"
        ? "bg-gray-100 text-gray-500"
        : c === "knowledge"
          ? "bg-[#f6efdc] text-[#8a6d1f]"
          : "bg-[#efeee8] text-[#4C4C3C]";
  // Dòng phụ dưới thẻ: tin → thị trường; kiến thức → loại bài
  const subLabel = (r: NewsListRow) =>
    r.category === "knowledge" ? kindLabel(r.kind, locale) || r.market : r.market;
  const catOptions: { key: "all" | NewsListRow["category"]; label: string; count: number }[] = [
    { key: "all", label: t.filterAll, count: rows.length },
    { key: "company", label: t.catCompany, count: rows.filter((r) => r.category === "company").length },
    { key: "regulation", label: t.catRegulation, count: rows.filter((r) => r.category === "regulation").length },
    { key: "knowledge", label: u.catKnowledge, count: rows.filter((r) => r.category === "knowledge").length },
    { key: "other", label: t.catOther, count: rows.filter((r) => r.category === "other").length },
  ];
  const resetPage = () => setPage(1);

  return (
    <div className="max-w-6xl mx-auto px-4 sm:px-6 lg:px-8 py-16">
      {isKnowledge && (
        <div className="mb-8 border-l-4 border-[#E2014C] pl-4">
          <h2 className="text-2xl font-bold text-gray-900">{u.knowledgeTitle}</h2>
          <p className="mt-1 text-[15px] text-gray-600 text-justify">{u.knowledgeLead}</p>
        </div>
      )}
      {/* 분류 필터 + 보기 전환 */}
      <div className="flex flex-wrap items-center justify-between gap-3 mb-6">
        <div className="grid grid-cols-2 gap-3 w-full sm:flex sm:flex-wrap sm:items-end sm:w-auto">
          <FilterSelect label={u.type} value={cat} onChange={setCat}>
            {catOptions.map((o) => (
              <option key={o.key} value={o.key}>
                {o.label} ({o.count})
              </option>
            ))}
          </FilterSelect>
          {isKnowledge && (
            <FilterSelect label={u.kind} value={kind} onChange={(v) => { setKind(v); resetPage(); }}>
              <option value="">{u.all}</option>
              {KNOWLEDGE_KINDS.map((k) => (
                <option key={k} value={k}>{kindLabel(k, locale)}</option>
              ))}
            </FilterSelect>
          )}
          {isKnowledge && topics.length > 0 && (
            <FilterSelect label={u.topic} value={topic} onChange={(v) => { setTopic(v); resetPage(); }}>
              <option value="">{u.all}</option>
              {topics.map((x) => (
                <option key={x} value={x}>{x}</option>
              ))}
            </FilterSelect>
          )}
          {!isKnowledge && markets.length > 0 && (
            <FilterSelect label={u.market} value={market} onChange={(v) => { setMarket(v); resetPage(); }}>
              <option value="">{u.all}</option>
              {markets.map((x) => (
                <option key={x} value={x}>{x}</option>
              ))}
            </FilterSelect>
          )}
        </div>
        <div className="news-view flex border border-gray-300" role="group" aria-label="view">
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

      <div className="flex items-center justify-between mb-6">
        <p className="text-sm text-gray-500">
          {t.totalPre}<span className="font-semibold text-(--brand)">{filtered.length}</span>{t.totalPost}
        </p>
        <p className="text-sm text-gray-400">{t.pageOf(page, totalPages)}</p>
      </div>

      {items.length === 0 && <p className="py-16 text-center text-gray-500">{u.empty}</p>}

      {items.length === 0 ? null : view === "grid" ? (
        <div className="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-3 gap-x-6 gap-y-9">
          {items.map((item) => (
            <Link key={item.id} href={localized(`/news/${item.slug}`, locale)} className="news-card group block">
              <div className="relative aspect-[16/10] overflow-hidden bg-[#4C4C3C]">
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
              <div className={`news-cat mt-3 text-[12px] font-semibold uppercase tracking-wide ${catColor(item.category)}`}>
                {catLabel(item.category)}
                {subLabel(item) ? ` · ${subLabel(item)}` : ""}
              </div>
              <h3 className="mt-1 mb-1.5 text-base font-semibold leading-snug text-gray-900 line-clamp-2 transition-colors">
                {item.title}
              </h3>
              <div className="text-[13px] text-gray-500 mb-1.5">{item.published_at}</div>
              <p className="text-sm leading-relaxed text-gray-600 line-clamp-2 text-justify">{item.summary}</p>
            </Link>
          ))}
        </div>
      ) : (
        <div className="border-t-2 border-[#4C4C3C]">
          {items.map((item) => (
            <Link
              key={item.id}
              href={localized(`/news/${item.slug}`, locale)}
              className="news-row group grid grid-cols-1 sm:grid-cols-[150px_1fr_110px] gap-1 sm:gap-4 items-start px-1 py-3.5 border-b border-gray-200 hover:bg-[#faf9f6] transition-colors"
            >
              <span className="hidden sm:block">
                <span
                  className={`news-tag inline-block text-xs font-semibold px-2 py-0.5 ${
                    tagColor(item.category)
                  }`}
                >
                  {catLabel(item.category)}
                </span>
                {subLabel(item) && <span className="news-mkt block mt-1 text-xs text-gray-500">{subLabel(item)}</span>}
              </span>
              <span>
                <span className="news-title block text-[15px] font-semibold text-gray-900 transition-colors">
                  {item.title}
                </span>
                <span className="text-[13.5px] text-gray-500 mt-0.5 line-clamp-1">{item.summary}</span>
                <span className="sm:hidden block text-xs text-gray-400 mt-1">
                  {catLabel(item.category)}
                  {subLabel(item) ? ` · ${subLabel(item)}` : ""} · {item.published_at}
                </span>
              </span>
              <span className="hidden sm:block text-sm text-gray-500 text-right">{item.published_at}</span>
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
  );
}

function FilterSelect({
  label,
  value,
  onChange,
  children,
}: {
  label: string;
  value: string;
  onChange: (v: string) => void;
  children: React.ReactNode;
}) {
  return (
    <label className="news-filter-select flex min-w-0 flex-col gap-1 text-xs font-semibold uppercase tracking-wide text-gray-500">
      {label}
      <select
        value={value}
        onChange={(e) => onChange(e.target.value)}
        className="w-full sm:w-auto sm:min-w-[170px] border border-gray-300 bg-white px-3 py-2 text-sm font-medium normal-case tracking-normal text-gray-800 focus:border-[#4C4C3C] focus:outline-none"
      >
        {children}
      </select>
    </label>
  );
}
