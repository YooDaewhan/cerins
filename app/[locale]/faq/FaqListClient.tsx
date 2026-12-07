"use client";

import { useState } from "react";
import Link from "next/link";
import Pagination from "@/components/Pagination";
import type { LocaleCode } from "@/src/lib/types";

const DEFAULT_LOCALE: LocaleCode = "ko";
const PER_PAGE = 10;

// 찾는 답이 없을 때 /contact 문의 폼으로. (상단 '문의' 탭은 서비스 의뢰로 감)
const CONTACT_LABEL: Record<LocaleCode, string> = {
  ko: "문의하기",
  en: "Contact us",
  ja: "お問い合わせ",
  zh: "联系我们",
  ru: "Связаться с нами",
  kk: "Бізбен байланысыңыз",
  vi: "Liên hệ với chúng tôi",
};

const CHIP: Record<LocaleCode, string> = {
  ko: "Q&A",
  en: "Q&A",
  ja: "Q&A",
  zh: "问答",
  ru: "Вопросы и ответы",
  kk: "Сұрақ-жауап",
  vi: "Hỏi & Đáp",
};

// Lĩnh vực câu hỏi (cột posts.category của bảng FAQ). Trống = câu hỏi chung.
const CATS = ["cr", "eac", "ce", "general"] as const;
type Cat = (typeof CATS)[number];
const CAT_LABEL: Record<LocaleCode, Record<"all" | Cat, string>> = {
  vi: { all: "Tất Cả", cr: "Dấu CR", eac: "Dấu EAC", ce: "Dấu CE", general: "Câu Hỏi Chung" },
  en: { all: "All", cr: "CR mark", eac: "EAC mark", ce: "CE mark", general: "General" },
  ko: { all: "전체", cr: "CR 마크", eac: "EAC 마크", ce: "CE 마크", general: "일반" },
  ru: { all: "Все", cr: "Знак CR", eac: "Знак EAC", ce: "Знак CE", general: "Общие вопросы" },
  kk: { all: "Барлығы", cr: "CR белгісі", eac: "EAC белгісі", ce: "CE белгісі", general: "Жалпы сұрақтар" },
  zh: { all: "全部", cr: "CR 标志", eac: "EAC 标志", ce: "CE 标志", general: "一般问题" },
  ja: { all: "すべて", cr: "CRマーク", eac: "EACマーク", ce: "CEマーク", general: "一般" },
};
const catOf = (c?: string | null): Cat => (CATS as readonly string[]).includes(c ?? "") ? (c as Cat) : "general";

export interface FaqListRow {
  id: number;
  slug: string;
  title: string;
  summary: string;
  content: string;
  category?: string | null;
  published_at: string;
  author: string;
}

interface FaqListClientProps {
  rows: FaqListRow[];
  locale: LocaleCode;
}

function localized(path: string, locale: LocaleCode): string {
  if (locale === DEFAULT_LOCALE) return path;
  return "/" + locale + path;
}

export default function FaqListClient({ rows, locale }: FaqListClientProps) {
  const [page, setPage] = useState(1);
  const [cat, setCat] = useState<"all" | Cat>("all");
  const [openId, setOpenId] = useState<number | null>(rows[0]?.id ?? null);
  const present = CATS.filter((c) => rows.some((r) => catOf(r.category) === c));
  const shown = cat === "all" ? rows : rows.filter((r) => catOf(r.category) === cat);
  const totalPages = Math.max(1, Math.ceil(shown.length / PER_PAGE));
  const start = (page - 1) * PER_PAGE;
  const items = shown.slice(start, start + PER_PAGE);
  const pick = (c: "all" | Cat) => {
    setCat(c);
    setPage(1);
    const first = c === "all" ? rows[0] : rows.find((r) => catOf(r.category) === c);
    setOpenId(first?.id ?? null);
  };

  return (
    <section className="qa-wrap">
      <div className="qa-head">
        <span className="qa-chip">{CHIP[locale]}</span>
        <Link href={localized("/contact", locale)} className="qa-contact">
          {CONTACT_LABEL[locale]} →
        </Link>
      </div>

      {present.length > 1 && (
        <div className="qa-tabs" role="tablist">
          {(["all", ...present] as const).map((c) => (
            <button key={c} type="button" role="tab" aria-selected={cat === c} className={"qa-tab" + (cat === c ? " on" : "")} onClick={() => pick(c)}>
              {CAT_LABEL[locale][c]}
            </button>
          ))}
        </div>
      )}

      <div className="qa-list">
        {items.map((item) => {
          const isOpen = openId === item.id;
          return (
            <div key={item.id} className={"qa" + (isOpen ? " open" : "")}>
              <button type="button" className="qa-sum" aria-expanded={isOpen} onClick={() => setOpenId(isOpen ? null : item.id)}>
                <span className="qb">Q</span>
                <span className="qt">{item.title}</span>
                <span className="chev" aria-hidden="true" />
              </button>
              {isOpen && (
                <div className="qa-body">
                  <div className="bub a">
                    <span className="badge">A</span>
                    <div className="post-content" dangerouslySetInnerHTML={{ __html: item.content || `<p>${item.summary}</p>` }} />
                  </div>
                </div>
              )}
            </div>
          );
        })}
      </div>

      {totalPages > 1 && (
        <Pagination
          currentPage={page}
          totalPages={totalPages}
          onPageChange={(p) => {
            setPage(p);
            window.scrollTo({ top: 0, behavior: "smooth" });
          }}
        />
      )}
    </section>
  );
}
