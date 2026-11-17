"use client";

import { useEffect, useState } from "react";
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
  category: "company" | "regulation";
  images: string[];
}

interface NewsListClientProps {
  rows: NewsListRow[];
  locale: LocaleCode;
}

type View = "grid" | "list";

/** Card image: crossfades between several pictures when the post has more than one. */
function CardImages({ images }: { images: string[] }) {
  const [idx, setIdx] = useState(0);
  useEffect(() => {
    if (images.length < 2) return;
    if (typeof window !== "undefined" && window.matchMedia?.("(prefers-reduced-motion: reduce)").matches) return;
    const delay = 3500 + Math.floor(Math.random() * 1500); // stagger cards so they don't all switch together
    const id = window.setInterval(() => setIdx((i) => (i + 1) % images.length), delay);
    return () => window.clearInterval(id);
  }, [images.length]);
  return (
    <>
      {images.map((src, i) => (
        // eslint-disable-next-line @next/next/no-img-element
        <img
          key={src}
          src={src}
          alt=""
          loading="lazy"
          className={`absolute inset-0 w-full h-full object-cover transition-[opacity,transform] duration-700 group-hover:scale-[1.03] ${
            i === idx ? "opacity-100" : "opacity-0"
          }`}
        />
      ))}
      {images.length > 1 && (
        <span className="absolute bottom-2 right-2.5 flex gap-1" aria-hidden>
          {images.map((_, i) => (
            <i key={i} className={`block h-1.5 rounded-full transition-all ${i === idx ? "w-4 bg-white" : "w-1.5 bg-white/60"}`} />
          ))}
        </span>
      )}
    </>
  );
}

function localized(path: string, locale: LocaleCode): string {
  if (locale === DEFAULT_LOCALE) return path;
  return "/" + locale + path;
}

export default function NewsListClient({ rows, locale }: NewsListClientProps) {
  const t = siteText(locale).news;
  const [page, setPage] = useState(1);
  const [cat, setCat] = useState<"all" | "company" | "regulation">("all");
  const [view, setView] = useState<View>("grid");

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

  const filtered = cat === "all" ? rows : rows.filter((r) => r.category === cat);
  const totalPages = Math.max(1, Math.ceil(filtered.length / PER_PAGE));
  const start = (page - 1) * PER_PAGE;
  const items = filtered.slice(start, start + PER_PAGE);
  const catLabel = (c: NewsListRow["category"]) => (c === "regulation" ? t.catRegulation : t.catCompany);
  const filters: { key: "all" | "company" | "regulation"; label: string; count: number }[] = [
    { key: "all", label: t.filterAll, count: rows.length },
    { key: "company", label: t.catCompany, count: rows.filter((r) => r.category === "company").length },
    { key: "regulation", label: t.catRegulation, count: rows.filter((r) => r.category === "regulation").length },
  ];

  return (
    <div className="max-w-6xl mx-auto px-4 sm:px-6 lg:px-8 py-16">
      {/* 분류 필터 + 보기 전환 */}
      <div className="flex flex-wrap items-center justify-between gap-3 mb-6">
        <div className="flex flex-wrap gap-2" role="tablist">
          {filters.map((f) => (
            <button
              key={f.key}
              type="button"
              role="tab"
              aria-selected={cat === f.key}
              onClick={() => {
                setCat(f.key);
                setPage(1);
              }}
              className={`news-filter px-4 py-2 text-sm font-medium border transition-colors ${
                cat === f.key
                  ? "is-on bg-[#4C4C3C] border-[#4C4C3C] text-white"
                  : "border-gray-300 text-gray-700 hover:border-[#4C4C3C]"
              }`}
            >
              {f.label}
              <span className={`ml-1.5 text-xs ${cat === f.key ? "text-white/70" : "text-gray-400"}`}>{f.count}</span>
            </button>
          ))}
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

      {view === "grid" ? (
        <div className="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-3 gap-x-6 gap-y-9">
          {items.map((item) => (
            <Link key={item.id} href={localized(`/news/${item.slug}`, locale)} className="news-card group block">
              <div className="relative aspect-[16/10] overflow-hidden bg-[#4C4C3C]">
                {item.images.length > 0 ? (
                  <CardImages images={item.images} />
                ) : (
                  <div className="absolute inset-0 flex flex-col items-center justify-center gap-2">
                    {/* eslint-disable-next-line @next/next/no-img-element */}
                    <img src="/cerins_logo.png" alt="" className="h-11 w-auto rounded-full bg-white px-2 py-1" />
                    <span className="text-[13px] tracking-wide text-[#e4e4dc]">{catLabel(item.category)}</span>
                  </div>
                )}
                <span
                  className={`absolute top-2.5 left-2.5 text-xs font-semibold px-2 py-0.5 ${
                    item.category === "regulation" ? "bg-[#E2014C] text-white" : "bg-[#efeee8] text-[#4C4C3C]"
                  }`}
                >
                  {catLabel(item.category)}
                </span>
              </div>
              <h3 className="mt-3 mb-1.5 text-base font-semibold leading-snug text-gray-900 line-clamp-2 group-hover:text-(--brand) transition-colors">
                {item.title}
              </h3>
              <div className="text-[13px] text-gray-500 mb-1.5">{item.published_at}</div>
              <p className="text-sm leading-relaxed text-gray-600 line-clamp-2">{item.summary}</p>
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
                    item.category === "regulation" ? "bg-[#fde6ee] text-[#E2014C]" : "bg-[#efeee8] text-[#4C4C3C]"
                  }`}
                >
                  {catLabel(item.category)}
                </span>
              </span>
              <span>
                <span className="block text-[15px] font-semibold text-gray-900 group-hover:text-(--brand) transition-colors">
                  {item.title}
                </span>
                <span className="text-[13.5px] text-gray-500 mt-0.5 line-clamp-1">{item.summary}</span>
                <span className="sm:hidden block text-xs text-gray-400 mt-1">
                  {catLabel(item.category)} · {item.published_at}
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
