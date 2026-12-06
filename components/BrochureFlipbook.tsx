"use client";

import { useCallback, useEffect, useRef, useState } from "react";
import type { PDFDocumentLoadingTask, PDFDocumentProxy } from "pdfjs-dist";
import type { LocaleCode } from "@/src/lib/types";

const COVER = "/brochures/cover.jpg"; // ponytail: 3개 언어 공통 표지 한 장

const BROCHURES = [
  { lang: "English", code: "en", file: "/brochures/cerins-2026-en.pdf" },
  { lang: "中文", code: "zh", file: "/brochures/cerins-2026-zh.pdf" },
  { lang: "Tiếng Việt", code: "vi", file: "/brochures/cerins-2026-vi.pdf" },
] as const;

const T: Record<LocaleCode, { heading: string; sub: string; view: string; download: string; loading: string }> = {
  ko: { heading: "회사소개 브로슈어", sub: "CERINS 회사소개서 (2026)", view: "책자 보기", download: "PDF 내려받기", loading: "불러오는 중…" },
  en: { heading: "Company Brochure", sub: "CERINS Company Introduction (2026)", view: "Read", download: "Download PDF", loading: "Loading…" },
  ja: { heading: "会社案内パンフレット", sub: "CERINS 会社紹介 (2026)", view: "見る", download: "PDF ダウンロード", loading: "読み込み中…" },
  zh: { heading: "公司介绍手册", sub: "CERINS 公司介绍 (2026)", view: "阅读", download: "下载 PDF", loading: "加载中…" },
  ru: { heading: "Брошюра о компании", sub: "CERINS Company Introduction (2026)", view: "Смотреть", download: "Скачать PDF", loading: "Загрузка…" },
  kk: { heading: "Компания брошюрасы", sub: "CERINS Company Introduction (2026)", view: "Қарау", download: "PDF жүктеу", loading: "Жүктелуде…" },
  vi: { heading: "Hồ sơ năng lực công ty", sub: "CERINS Company Introduction (2026)", view: "Xem", download: "Tải PDF", loading: "Đang tải…" },
};

// ponytail: 페이지를 캔버스 -> dataURL 로 굽고, 오른쪽 장을 책등(spine) 축으로 rotateY 시켜 넘긴다.
// 넘어가는 장의 앞면 = 지금 오른쪽 쪽, 뒷면 = 새 왼쪽 쪽 — backface-visibility 로 90도에서 교대된다.
// 진짜 종이 휘어짐(page curl)은 별도 라이브러리가 필요 — 요구되면 그때.
async function loadPdf(url: string): Promise<PDFDocumentLoadingTask> {
  const pdfjs = await import("pdfjs-dist");
  pdfjs.GlobalWorkerOptions.workerSrc = "/pdfjs/pdf.worker.min.mjs";
  return pdfjs.getDocument({
    url,
    cMapUrl: "/pdfjs/cmaps/",
    cMapPacked: true,
    standardFontDataUrl: "/pdfjs/standard_fonts/",
    wasmUrl: "/pdfjs/wasm/",
    iccUrl: "/pdfjs/iccs/",
    disableAutoFetch: true, // 340쪽짜리 중국어본을 통째로 받지 않도록
  });
}

async function renderPage(doc: PDFDocumentProxy, n: number): Promise<string> {
  const page = await doc.getPage(n);
  const unit = page.getViewport({ scale: 1 });
  const viewport = page.getViewport({ scale: Math.min(1600 / unit.width, 3) });
  const canvas = document.createElement("canvas");
  canvas.width = viewport.width;
  canvas.height = viewport.height;
  await page.render({ canvas, viewport }).promise;
  return canvas.toDataURL("image/jpeg", 0.9);
}

export default function BrochureFlipbook({ locale }: { locale: LocaleCode }) {
  const t = T[locale];
  const [open, setOpen] = useState<(typeof BROCHURES)[number] | null>(null);

  return (
    <section className="mt-14 pt-10 border-t border-gray-100">
      <h2 className="text-lg font-bold text-(--brand)">{t.heading}</h2>
      <p className="mt-1 text-sm text-gray-500">{t.sub}</p>

      <div className="mt-6 grid grid-cols-1 sm:grid-cols-3 gap-5">
        {[...BROCHURES].sort((a, b) => Number(b.code === locale) - Number(a.code === locale)).map((b) => (
          <button
            key={b.file}
            type="button"
            onClick={() => setOpen(b)}
            className="group text-left rounded-lg border border-gray-200 overflow-hidden hover:border-(--brand) hover:shadow-lg transition"
          >
            <div className="aspect-[4/3] bg-gray-100 overflow-hidden">
              {/* eslint-disable-next-line @next/next/no-img-element */}
              <img src={COVER} alt={b.lang} className="w-full h-full object-cover" />
            </div>
            <div className="px-4 py-3 flex items-center justify-between">
              <span className="text-sm text-gray-600 group-hover:text-(--brand)">
                <b className="font-semibold text-gray-800 group-hover:text-(--brand)">{b.lang}</b> · {t.view}
              </span>
              <svg className="w-4 h-4 text-gray-400 group-hover:text-(--brand)" fill="none" viewBox="0 0 24 24" stroke="currentColor">
                <path strokeLinecap="round" strokeLinejoin="round" strokeWidth={2} d="M9 5l7 7-7 7" />
              </svg>
            </div>
          </button>
        ))}
      </div>

      {open && (
        <Viewer file={open.file} title={`${t.sub} — ${open.lang}`} t={t} onClose={() => setOpen(null)} />
      )}
    </section>
  );
}

/** 펼침면: 왼쪽/오른쪽 쪽 이미지 (없으면 백지) */
type Spread = { left: string | null; right: string | null };

const FLIP_MS = 620;

/** 0089: catalog đọc ngay trong trang (Thư Viện › Tài Liệu), theo ngôn ngữ web: vi → tiếng Việt, zh → tiếng Trung, còn lại → tiếng Anh. */
export function BrochureInline({ locale }: { locale: LocaleCode }) {
  const t = T[locale];
  const b = BROCHURES.find((x) => x.code === locale) ?? BROCHURES.find((x) => x.code === "en")!;
  return <Viewer file={b.file} title={t.heading} t={t} onClose={() => {}} inline />;
}

function Viewer({
  file,
  title,
  t,
  onClose,
  inline = false,
}: {
  file: string;
  title: string;
  t: (typeof T)[LocaleCode];
  onClose: () => void;
  inline?: boolean;
}) {
  // Màn hình hẹp (điện thoại): mỗi lần 1 trang cho dễ đọc.
  const [single, setSingle] = useState(false);
  useEffect(() => {
    if (!inline) return;
    const mq = window.matchMedia("(max-width: 767px)");
    const on = () => setSingle(mq.matches);
    on();
    mq.addEventListener("change", on);
    return () => mq.removeEventListener("change", on);
  }, [inline]);
  const docRef = useRef<PDFDocumentProxy | null>(null);
  const taskRef = useRef<PDFDocumentLoadingTask | null>(null);
  const cache = useRef(new Map<number, string>());
  const busy = useRef(false);
  const [total, setTotal] = useState(0);
  const [start, setStart] = useState(1); // 펼침면 왼쪽 쪽 번호 (1, 3, 5 …)
  const [aspect, setAspect] = useState(16 / 9); // 한 쪽의 가로/세로
  const [base, setBase] = useState<Spread | null>(null);
  const [flip, setFlip] = useState<{ front: string | null; back: string | null; dir: "next" | "prev" } | null>(null);

  const pageImage = useCallback(async (n: number) => {
    const doc = docRef.current;
    if (!doc || n < 1 || n > doc.numPages) return null;
    const hit = cache.current.get(n);
    if (hit) return hit;
    const img = await renderPage(doc, n);
    cache.current.set(n, img);
    return img;
  }, []);

  const spreadOf = useCallback(
    async (s: number): Promise<Spread> => {
      const [left, right] = await Promise.all([pageImage(s), pageImage(s + 1)]);
      return { left, right };
    },
    [pageImage],
  );

  useEffect(() => {
    let dead = false;
    void (async () => {
      const task = await loadPdf(file);
      taskRef.current = task;
      const doc = await task.promise;
      if (dead) {
        void task.destroy();
        return;
      }
      docRef.current = doc;
      setTotal(doc.numPages);
      const unit = (await doc.getPage(1)).getViewport({ scale: 1 });
      setAspect(unit.width / unit.height);
      setBase(await spreadOf(1));
    })();
    return () => {
      dead = true;
      void taskRef.current?.destroy();
      taskRef.current = null;
      docRef.current = null;
    };
  }, [file, spreadOf]);

  const go = useCallback(
    async (dir: "next" | "prev") => {
      const doc = docRef.current;
      if (!doc || busy.current || !base) return;
      const step = single ? 1 : 2;
      const target = dir === "next" ? start + step : start - step;
      if (target < 1 || target > doc.numPages) return;
      if (single) {
        busy.current = true;
        setBase(await spreadOf(target));
        setStart(target);
        busy.current = false;
        void pageImage(dir === "next" ? target + 1 : target - 1).catch(() => {});
        return;
      }
      busy.current = true;
      const next = await spreadOf(target);
      setStart(target);
      if (dir === "next") {
        // 오른쪽 장이 책등을 축으로 왼쪽으로 넘어간다
        setBase({ left: base.left, right: next.right });
        setFlip({ front: base.right, back: next.left, dir });
      } else {
        // 왼쪽에 덮여 있던 장이 오른쪽으로 되넘어온다
        setBase({ left: next.left, right: base.right });
        setFlip({ front: next.right, back: base.left, dir });
      }
      setTimeout(() => {
        setBase(next);
        setFlip(null);
        busy.current = false;
      }, FLIP_MS);
      void spreadOf(dir === "next" ? target + 2 : target - 2).catch(() => {});
    },
    [base, start, spreadOf, single, pageImage],
  );

  useEffect(() => {
    const onKey = (e: KeyboardEvent) => {
      if (e.key === "Escape" && !inline) onClose();
      if (e.key === "ArrowRight") void go("next");
      if (e.key === "ArrowLeft") void go("prev");
    };
    document.addEventListener("keydown", onKey);
    return () => document.removeEventListener("keydown", onKey);
  }, [go, onClose, inline]);

  const pageCls = "absolute inset-0 w-full h-full object-contain bg-white";
  // 슬라이드가 16:9라 펼치면 32:9 — 비율 고정이라 폭/높이 상한이 곧 책 크기다.
  const pages = single ? 1 : 2;
  const bookWidth = inline
    ? `min(100%, calc(70vh * ${(aspect * pages).toFixed(3)}))`
    : `min(99vw, 2400px, calc(94vh * ${(aspect * 2).toFixed(3)}))`;
  const canPrev = start > 1;
  const canNext = total > 0 && start + pages <= total;
  const arrow = (dir: "prev" | "next", ok: boolean) => (
    <button
      type="button"
      onClick={() => void go(dir)}
      disabled={!ok}
      aria-label={dir}
      className="fb-arr"
    >
      <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth={2} strokeLinecap="round" strokeLinejoin="round" aria-hidden>
        <path d={dir === "prev" ? "M15 19l-7-7 7-7" : "M9 5l7 7-7 7"} />
      </svg>
    </button>
  );

  return (
    <div
      className={inline ? "fb-inline" : "fixed inset-0 z-[120] bg-black/80 flex flex-col items-center justify-center p-2"}
      onClick={inline ? undefined : onClose}
    >
      <style>{`
        @keyframes cerins-page-next { from { transform: rotateY(0deg) } to { transform: rotateY(-180deg) } }
        @keyframes cerins-page-prev { from { transform: rotateY(-180deg) } to { transform: rotateY(0deg) } }
      `}</style>

      <div
        className={`w-full flex items-center justify-between text-sm mb-3 ${inline ? "fb-head" : "text-white/80"}`}
        style={{ maxWidth: bookWidth }}
        onClick={(e) => e.stopPropagation()}
      >
        <span className="truncate">{title}</span>
        <div className="flex items-center gap-4 shrink-0">
          <a href={file} download className={inline ? "fb-dl" : "hover:text-white underline underline-offset-4"}>
            {t.download}
            {inline && " ↓"}
          </a>
          {!inline && (
            <button type="button" onClick={onClose} aria-label="close" className="hover:text-white">
              <svg className="w-6 h-6" fill="none" viewBox="0 0 24 24" stroke="currentColor">
                <path strokeLinecap="round" strokeLinejoin="round" strokeWidth={2} d="M6 18L18 6M6 6l12 12" />
              </svg>
            </button>
          )}
        </div>
      </div>

      <div className={inline ? "fb-row" : "contents"}>
      {inline && arrow("prev", canPrev)}
      <div
        className="relative w-full"
        onClick={(e) => e.stopPropagation()}
        style={{ perspective: 3000, maxWidth: bookWidth }}
      >
        <div className="relative bg-white shadow-2xl" style={{ aspectRatio: aspect * pages }}>
          {base ? (
            <>
              {/* 쪽을 직접 눌러 넘긴다 — 왼쪽 쪽은 이전, 오른쪽 쪽은 다음 */}
              <div
                role="button"
                tabIndex={-1}
                aria-label="prev"
                onClick={() => void go(single ? "next" : "prev")}
                className={`absolute left-0 top-0 h-full ${single ? "w-full" : "w-1/2"} overflow-hidden bg-white ${
                  canPrev ? "cursor-pointer" : "cursor-default"
                }`}
              >
                {base.left && (
                  /* eslint-disable-next-line @next/next/no-img-element */
                  <img src={base.left} alt={`page ${start}`} className={pageCls} />
                )}
              </div>
              {!single && (
              <div
                role="button"
                tabIndex={-1}
                aria-label="next"
                onClick={() => void go("next")}
                className={`absolute right-0 top-0 h-full w-1/2 overflow-hidden bg-white ${
                  canNext ? "cursor-pointer" : "cursor-default"
                }`}
              >
                {base.right && (
                  /* eslint-disable-next-line @next/next/no-img-element */
                  <img src={base.right} alt={`page ${start + 1}`} className={pageCls} />
                )}
              </div>
              )}
              {/* 책등 그림자 */}
              {!single && (
                <div className="pointer-events-none absolute inset-y-0 left-1/2 -translate-x-1/2 w-10 bg-gradient-to-r from-black/0 via-black/20 to-black/0" />
              )}
            </>
          ) : (
            <div className="absolute inset-0 flex items-center justify-center text-gray-400 text-sm">{t.loading}</div>
          )}

          {flip && (
            <div
              className="pointer-events-none absolute right-0 top-0 h-full w-1/2 shadow-2xl"
              style={{
                transformOrigin: "left center",
                transformStyle: "preserve-3d",
                animation: `cerins-page-${flip.dir} ${FLIP_MS}ms ease-in-out forwards`,
              }}
            >
              {flip.front && (
                /* eslint-disable-next-line @next/next/no-img-element */
                <img src={flip.front} alt="" className={pageCls} style={{ backfaceVisibility: "hidden" }} />
              )}
              {flip.back && (
                /* eslint-disable-next-line @next/next/no-img-element */
                <img
                  src={flip.back}
                  alt=""
                  className={pageCls}
                  style={{ backfaceVisibility: "hidden", transform: "rotateY(180deg)" }}
                />
              )}
            </div>
          )}
        </div>

      </div>
      {inline && arrow("next", canNext)}
      </div>

      <div className={`mt-3 text-sm tabular-nums ${inline ? "fb-count" : "text-white/70"}`} onClick={(e) => e.stopPropagation()}>
        {single ? start : `${start}–${Math.min(start + 1, total || start + 1)}`} / {total || "…"}
      </div>
    </div>
  );
}
