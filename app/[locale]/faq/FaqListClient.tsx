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

const COUNT: Record<LocaleCode, (n: number) => string> = {
  ko: (n) => `질문 ${n}개 · 질문을 클릭하면 답변을 볼 수 있습니다`,
  en: (n) => `${n} questions · click a question to see the answer`,
  ja: (n) => `質問 ${n}件 · 質問をクリックすると回答が表示されます`,
  zh: (n) => `${n} 个问题 · 点击问题查看答案`,
  ru: (n) => `Вопросов: ${n} · нажмите на вопрос, чтобы увидеть ответ`,
  kk: (n) => `Сұрақтар: ${n} · жауапты көру үшін сұрақты басыңыз`,
  vi: (n) => `${n} câu hỏi · bấm vào câu hỏi để xem câu trả lời`,
};

export interface FaqListRow {
  id: number;
  slug: string;
  title: string;
  summary: string;
  content: string;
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
  const [openId, setOpenId] = useState<number | null>(rows[0]?.id ?? null);
  const totalPages = Math.max(1, Math.ceil(rows.length / PER_PAGE));
  const start = (page - 1) * PER_PAGE;
  const items = rows.slice(start, start + PER_PAGE);

  return (
    <section className="qa-wrap">
      <div className="qa-head">
        <span className="qa-chip">{CHIP[locale]}</span>
        <p className="qa-count">{COUNT[locale](rows.length)}</p>
        <Link href={localized("/contact", locale)} className="qa-contact">
          {CONTACT_LABEL[locale]} →
        </Link>
      </div>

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
