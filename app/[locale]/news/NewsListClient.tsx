"use client";

import { useState } from "react";
import { siteText } from "@/src/lib/siteText";
import Link from "next/link";
import Pagination from "@/components/Pagination";
import type { LocaleCode } from "@/src/lib/types";

const DEFAULT_LOCALE: LocaleCode = "ko";
const PER_PAGE = 5;

export interface NewsListRow {
  id: number;
  slug: string;
  title: string;
  summary: string;
  published_at: string;
  author: string;
  category: "company" | "regulation";
}

interface NewsListClientProps {
  rows: NewsListRow[];
  locale: LocaleCode;
}

function localized(path: string, locale: LocaleCode): string {
  if (locale === DEFAULT_LOCALE) return path;
  return "/" + locale + path;
}

export default function NewsListClient({ rows, locale }: NewsListClientProps) {
  const t = siteText(locale).news;
  const [page, setPage] = useState(1);
  const [cat, setCat] = useState<"all" | "company" | "regulation">("all");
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
    <div className="max-w-5xl mx-auto px-4 sm:px-6 lg:px-8 py-16">
      {/* 분류 필터 */}
      <div className="flex flex-wrap gap-2 mb-6" role="tablist">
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

      <div className="flex items-center justify-between mb-6">
        <p className="text-sm text-gray-500">
          {t.totalPre}<span className="font-semibold text-(--brand)">{filtered.length}</span>{t.totalPost}
        </p>
        <p className="text-sm text-gray-400">
          {t.pageOf(page, totalPages)}
        </p>
      </div>

      <div className="border border-gray-200 rounded-lg overflow-hidden">
        <div className="hidden sm:grid grid-cols-[60px_1fr_160px_110px] bg-(--brand) text-xs font-semibold text-gray-300 uppercase tracking-wider px-4 py-3">
          <span>{t.colNo}</span>
          <span>{t.colTitle}</span>
          <span>{t.colCategory}</span>
          <span>{t.colDate}</span>
        </div>

        <div className="divide-y divide-gray-100">
          {items.map((item, idx) => (
            <div
              key={item.id}
              className={`grid grid-cols-1 sm:grid-cols-[60px_1fr_160px_110px] items-center gap-1 sm:gap-0 px-4 py-4 hover:bg-[#f8f9fc] transition-colors ${
                idx % 2 === 0 ? "bg-white" : "bg-gray-50/50"
              }`}
            >
              <span className="hidden sm:block text-sm text-gray-400 font-mono">{item.id}</span>
              <div>
                <Link
                  href={localized(`/news/${item.slug}`, locale)}
                  className="text-sm font-semibold text-(--brand) hover:text-(--brand) transition-colors leading-snug"
                >
                  {item.title}
                </Link>
                <p className="text-xs text-gray-400 mt-0.5 line-clamp-1">{item.summary}</p>
                <p className="sm:hidden text-xs text-gray-400 mt-1">
                  No.{item.id} · {catLabel(item.category)} · {item.published_at}
                </p>
              </div>
              <span className="hidden sm:block">
                <span
                  className={`news-tag inline-block text-xs font-semibold px-2 py-0.5 ${
                    item.category === "regulation" ? "bg-[#fde6ee] text-[#E2014C]" : "bg-[#efeee8] text-[#4C4C3C]"
                  }`}
                >
                  {catLabel(item.category)}
                </span>
              </span>
              <span className="hidden sm:block text-sm text-gray-400">{item.published_at}</span>
            </div>
          ))}
        </div>
      </div>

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
