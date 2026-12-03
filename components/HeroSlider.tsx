"use client";

import { useState, useEffect, useRef, useCallback } from "react";
import { siteText } from "@/src/lib/siteText";
import type { HeroSlide, HeroTag, LocaleCode } from "@/src/lib/types";
import { isVideoUrl } from "@/src/lib/media";
import FeedbackButton, { type FeedbackUser } from "@/components/FeedbackButton";

const INTERVAL = 5500;
const DEFAULT_LOCALE: LocaleCode = "ko";

// 왼쪽 큰 글씨 5개는 서버(page.tsx)에서 슬러그별 제목을 채워 fixedCerts prop 으로 전달.

interface HeroSliderProps {
  slides: HeroSlide[];
  locale: LocaleCode;
  tags?: HeroTag[];
  // 왼쪽 큰 글씨 5개 — 언어판 제목 + 슬러그. 서버에서 채워 전달.
  fixedCerts?: { title: string; slug: string }[];
  // 오른쪽 줄 — certification 국가 목록. 서버에서 채워 전달.
  countries?: { title: string; slug: string }[];
  feedbackUser?: FeedbackUser | null;
  // 우하단 상시 노출 소개 동영상(관리자에서 관리). 비어 있으면 자리표시자만 표시.
  heroVideo?: string;
}

function localized(path: string, locale: LocaleCode): string {
  if (locale === DEFAULT_LOCALE) return path;
  return "/" + locale + path;
}

export default function HeroSlider({ slides, locale, tags = [], fixedCerts = [], countries = [], feedbackUser = null, heroVideo = "" }: HeroSliderProps) {
  const t = siteText(locale).hero;
  const total = slides.length;

  const [current, setCurrent] = useState(0);
  // 우측 하위요소(인증/검사 항목)를 마운트 후 클라이언트에서만 섞어 하이드레이션 불일치 방지.
  const [shownTags, setShownTags] = useState<HeroTag[]>(tags);
  const [progress, setProgress] = useState(0);
  // 우하단 소개 동영상 클릭 시 확대 재생(소리 켜짐). 좌하단 버튼으로 음소거 토글.
  const [expanded, setExpanded] = useState(false);
  const [muted, setMuted] = useState(false);
  const [paused, setPaused] = useState(false);
  const [smallPaused, setSmallPaused] = useState(false);
  const rafRef = useRef<number | null>(null);
  const startRef = useRef<number>(0);

  const displayIdx = current;

  const goTo = useCallback(
    (idx: number) => {
      if (total === 0) return;
      const clamped = ((idx % total) + total) % total;
      if (clamped === current) return;
      setCurrent(clamped);
      setProgress(0);
      startRef.current = performance.now();
    },
    [total, current],
  );

  const prev = useCallback(() => goTo(current - 1), [current, goTo]);
  const next = useCallback(() => goTo(current + 1), [current, goTo]);

  useEffect(() => {
    if (total === 0) return;
    startRef.current = performance.now();
    const tick = (now: number) => {
      const elapsed = now - startRef.current;
      const pct = Math.min(elapsed / INTERVAL, 1);
      setProgress(pct);
      if (pct >= 1) {
        setProgress(0);
        goTo(current + 1);
        return;
      }
      rafRef.current = requestAnimationFrame(tick);
    };
    rafRef.current = requestAnimationFrame(tick);
    return () => {
      if (rafRef.current) cancelAnimationFrame(rafRef.current);
    };
  }, [total, current, goTo]);

  useEffect(() => {
    const onKey = (e: KeyboardEvent) => {
      if (e.key === "Escape") return setExpanded(false);
      if (expanded) return;
      if (e.key === "ArrowLeft") prev();
      if (e.key === "ArrowRight") next();
    };
    window.addEventListener("keydown", onKey);
    return () => window.removeEventListener("keydown", onKey);
  }, [prev, next, expanded]);

  useEffect(() => {
    const a = [...tags];
    for (let i = a.length - 1; i > 0; i--) {
      const j = Math.floor(Math.random() * (i + 1));
      [a[i], a[j]] = [a[j], a[i]];
    }
    setShownTags(a);
  }, [tags]);

  if (total === 0) {
    return (
      <section className="relative w-full h-full overflow-hidden select-none bg-[#0d2244]" />
    );
  }

  const textSlide = slides[displayIdx];

  return (
    <section className="relative w-full h-full overflow-hidden select-none">
      {slides.map((s, i) => {
        const active = i === current;
        const isVideo = isVideoUrl(s.image);
        return (
          <div
            key={s.id}
            className="absolute inset-0 transition-opacity duration-[1200ms] ease-out"
            style={{
              opacity: active ? 1 : 0,
              zIndex: active ? 1 : 0,
              backgroundColor: s.fallback,
            }}
            aria-hidden={!active}
          >
            {isVideo ? (
              <video
                src={s.image}
                className="absolute inset-0 w-full h-full object-cover"
                autoPlay
                muted
                loop
                playsInline
                preload="auto"
              />
            ) : (
              <div
                className="absolute inset-0 bg-cover bg-center"
                style={{ backgroundImage: `url('${s.image}')` }}
              />
            )}
          </div>
        );
      })}

      <div className="absolute inset-0 bg-gradient-to-r from-black/85 via-black/55 to-black/20 z-[2]" />
      <div className="absolute inset-0 bg-gradient-to-t from-black/40 via-transparent to-transparent z-[2]" />

      <div className="absolute left-0 top-0 bottom-0 w-[3px] bg-gradient-to-b from-(--brand) via-[#d6325a] to-(--brand) z-[3]" />

      <div className="relative z-[5] h-full flex items-center">
        <div className="max-w-[1280px] mx-auto w-full px-6 sm:px-10 lg:px-12">
          <div className="lg:grid lg:grid-cols-[minmax(460px,1fr)_minmax(0,auto)] lg:gap-14 lg:items-center">
            <div className="max-w-2xl" key={`text-${displayIdx}`}>
            <div
              className="flex items-center gap-3 mb-6"
              style={{
                animation: "slideUp 0.7s cubic-bezier(.2,.7,.2,1) both",
              }}
            >
              <div className="w-10 h-px bg-(--brand)" />
              <span className="text-xs font-bold tracking-[0.15em] text-(--gold) uppercase whitespace-nowrap">
                {textSlide.eyebrow}
              </span>
            </div>

            <h1
              className="text-3xl sm:text-4xl lg:text-[2.9rem] font-bold text-white leading-[1.15] mb-6"
              style={{
                animation: "slideUp 0.8s cubic-bezier(.2,.7,.2,1) 0.08s both",
              }}
            >
              {textSlide.headline}
            </h1>

            <p
              className="text-gray-200/90 text-base sm:text-lg leading-relaxed mb-9 max-w-xl"
              style={{
                animation: "slideUp 0.8s cubic-bezier(.2,.7,.2,1) 0.18s both",
              }}
            >
              {textSlide.sub}
            </p>

            <div
              className="flex flex-wrap gap-3"
              style={{
                animation: "slideUp 0.8s cubic-bezier(.2,.7,.2,1) 0.28s both",
              }}
            >
              <a
                href={localized("/certification", locale)}
                className="inline-flex items-center gap-2 px-7 py-3.5 border border-white/50 text-white text-sm font-semibold rounded-full hover:bg-white hover:text-(--brand) hover:border-white transition-all duration-300"
              >
                {t.ourServices}
              </a>
              <FeedbackButton
                currentUser={feedbackUser}
                contactHref={localized("/contact", locale)}
                label={siteText(locale).common.contactUs}
              />
            </div>
            </div>

            <div className="hidden lg:flex flex-col gap-7 content-center justify-center lg:mt-28">
              <div className="grid grid-cols-2 gap-x-16 justify-items-end text-right">
                {/* 왼쪽 줄: 큰 글씨 5개는 고정 슬러그, 작은 줄(좌→우 가로)은 새로고침마다 랜덤. */}
                <div className="flex flex-col items-end gap-4">
                  {fixedCerts.map((c, i) => (
                    <a
                      key={c.slug}
                      href={localized(`/certification/russia/${c.slug}`, locale)}
                      className="text-lg font-semibold text-white/90 leading-snug max-w-[240px] hover:text-white transition-colors"
                      style={{
                        animation: `tagFloat 0.6s cubic-bezier(.2,.7,.2,1) ${0.28 + i * 0.04}s both`,
                      }}
                    >
                      {c.title}
                    </a>
                  ))}
                </div>

                {/* 오른쪽 줄: certification 국가 목록 — 각각 /certification/{slug} 로 이동. */}
                <div className="flex flex-col items-end gap-4">
                  {countries.map((c, i) => (
                    <a
                      key={c.slug}
                      href={localized(`/certification/${c.slug}`, locale)}
                      className="text-lg font-semibold text-white/90 leading-snug max-w-[240px] hover:text-white transition-colors"
                      style={{
                        animation: `tagFloat 0.6s cubic-bezier(.2,.7,.2,1) ${0.32 + i * 0.04}s both`,
                      }}
                    >
                      {c.title}
                    </a>
                  ))}
                </div>
              </div>

              {/* 상시 소개 동영상 — 우측. 관리자에서 링크/업로드로 관리. 없으면 검은 자리표시자. */}
              <div
                className="relative w-full min-w-[360px] ml-auto aspect-video rounded-xl bg-black border border-white/15 overflow-hidden"
                style={{
                  transform: "translateX(30%)",
                  animation: "tagFloat 0.6s cubic-bezier(.2,.7,.2,1) 0.4s both",
                }}
              >
                {heroVideo && (
                  <>
                    {/* 영상 클릭 = 일시정지/재생, 우상단 버튼 = 크게 보기 */}
                    <video
                      src={heroVideo}
                      className="absolute inset-0 w-full h-full object-cover cursor-pointer"
                      autoPlay
                      muted
                      loop
                      playsInline
                      preload="auto"
                      onPlay={() => setSmallPaused(false)}
                      onPause={() => setSmallPaused(true)}
                      onClick={(e) => {
                        const v = e.currentTarget;
                        if (v.paused) v.play();
                        else v.pause();
                      }}
                    />
                    {smallPaused && (
                      <span className="pointer-events-none absolute inset-0 flex items-center justify-center bg-black/30">
                        <svg className="w-14 h-14 text-white/90" viewBox="0 0 24 24" fill="currentColor">
                          <path d="M8 5v14l11-7z" />
                        </svg>
                      </span>
                    )}
                    <button
                      type="button"
                      onClick={() => (setMuted(false), setPaused(false), setExpanded(true))}
                      aria-label={t.playVideo}
                      className="absolute top-2.5 right-2.5 w-9 h-9 flex items-center justify-center rounded-full bg-black/50 text-white hover:bg-black/75 transition"
                    >
                      <svg className="w-5 h-5" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth={2} strokeLinecap="round" strokeLinejoin="round">
                        <path d="M4 9V4h5M20 9V4h-5M4 15v5h5M20 15v5h-5" />
                      </svg>
                    </button>
                  </>
                )}
              </div>
            </div>
          </div>
        </div>
      </div>

      <button
        type="button"
        onClick={prev}
        className="group absolute left-4 sm:left-8 top-1/2 -translate-y-1/2 z-[10] w-12 h-12 hidden sm:flex items-center justify-center rounded-full border border-white/30 text-white bg-white/5 backdrop-blur-sm hover:bg-white hover:text-(--brand) hover:border-white transition-all duration-300 hover:scale-110"
        aria-label={t.prevSlide}
      >
        <svg
          className="w-5 h-5 transition-transform duration-300 group-hover:-translate-x-0.5"
          fill="none"
          viewBox="0 0 24 24"
          stroke="currentColor"
        >
          <path
            strokeLinecap="round"
            strokeLinejoin="round"
            strokeWidth={2}
            d="M15 19l-7-7 7-7"
          />
        </svg>
      </button>

      <button
        type="button"
        onClick={next}
        className="group absolute right-4 sm:right-8 top-1/2 -translate-y-1/2 z-[10] w-12 h-12 hidden sm:flex items-center justify-center rounded-full border border-white/30 text-white bg-white/5 backdrop-blur-sm hover:bg-white hover:text-(--brand) hover:border-white transition-all duration-300 hover:scale-110"
        aria-label={t.nextSlide}
      >
        <svg
          className="w-5 h-5 transition-transform duration-300 group-hover:translate-x-0.5"
          fill="none"
          viewBox="0 0 24 24"
          stroke="currentColor"
        >
          <path
            strokeLinecap="round"
            strokeLinejoin="round"
            strokeWidth={2}
            d="M9 5l7 7-7 7"
          />
        </svg>
      </button>

      <div className="absolute bottom-8 left-1/2 -translate-x-1/2 z-[10] flex items-center gap-2 sm:gap-3">
        {slides.map((_, i) => {
          const isCurrent = i === current;
          return (
            <button
              key={i}
              type="button"
              onClick={() => goTo(i)}
              className="group relative h-1 rounded-full overflow-hidden bg-white/25 hover:bg-white/40 transition-all duration-300"
              style={{ width: isCurrent ? 56 : 24 }}
              aria-label={`Slide ${i + 1}`}
            >
              {isCurrent && (
                <span
                  className="absolute inset-y-0 left-0 bg-(--brand)"
                  style={{
                    width: `${progress * 100}%`,
                    transition: "width 0.05s linear",
                  }}
                />
              )}
            </button>
          );
        })}
      </div>

      <div className="absolute bottom-8 right-8 z-[10] text-white/60 text-xs font-mono select-none">
        <span className="text-white font-semibold">
          {String(current + 1).padStart(2, "0")}
        </span>
        <span className="mx-1 text-white/40">/</span>
        {String(total).padStart(2, "0")}
      </div>

      <div className="hidden sm:flex absolute bottom-8 left-8 z-[10] items-center gap-2 text-white/40 text-[10px] tracking-[0.3em] uppercase">
        <div className="w-px h-6 bg-white/30 animate-[scrollHint_1.8s_ease-in-out_infinite]" />
        Scroll
      </div>

      {expanded && heroVideo && (
        <div
          className="fixed inset-0 z-[100] bg-black/95 flex items-center justify-center"
          onClick={() => setExpanded(false)}
        >
          <video
            src={heroVideo}
            className="max-w-[92vw] max-h-[88vh]"
            autoPlay
            loop
            playsInline
            muted={muted}
            onPlay={() => setPaused(false)}
            onPause={() => setPaused(true)}
            onClick={(e) => {
              e.stopPropagation();
              const v = e.currentTarget;
              if (v.paused) v.play();
              else v.pause();
            }}
          />
          {paused && (
            <svg className="pointer-events-none absolute w-20 h-20 text-white/90" viewBox="0 0 24 24" fill="currentColor">
              <path d="M8 5v14l11-7z" />
            </svg>
          )}
          <button
            type="button"
            onClick={(e) => (e.stopPropagation(), setMuted((m) => !m))}
            aria-label={muted ? t.soundOn : t.mute}
            className="absolute bottom-6 left-6 w-11 h-11 flex items-center justify-center rounded-full bg-white/10 text-white hover:bg-white/20 transition"
          >
            <svg className="w-5 h-5" viewBox="0 0 24 24" fill="currentColor">
              <path d="M4 9v6h4l5 5V4L8 9H4z" />
              {muted ? (
                <path d="M16 8l5 5m0-5l-5 5" stroke="currentColor" strokeWidth={2} strokeLinecap="round" fill="none" />
              ) : (
                <path d="M16.5 8.5a5 5 0 010 7M19 6a8.5 8.5 0 010 12" stroke="currentColor" strokeWidth={2} strokeLinecap="round" fill="none" />
              )}
            </svg>
          </button>
          <button
            type="button"
            onClick={() => setExpanded(false)}
            aria-label={t.close}
            className="absolute top-5 right-5 w-10 h-10 flex items-center justify-center rounded-full bg-white/10 text-white hover:bg-white/20 transition"
          >
            <svg className="w-5 h-5" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth={2}>
              <path strokeLinecap="round" d="M6 6l12 12M18 6L6 18" />
            </svg>
          </button>
        </div>
      )}

      <style>{`
        @keyframes slideUp {
          from { opacity: 0; transform: translateY(28px); }
          to   { opacity: 1; transform: translateY(0); }
        }
        @keyframes scrollHint {
          0%, 100% { transform: scaleY(0.6); opacity: 0.4; }
          50%      { transform: scaleY(1);   opacity: 1; }
        }
        @keyframes tagFloat {
          from { opacity: 0; transform: translateY(16px) scale(0.92); }
          to   { opacity: 1; }
        }
      `}</style>
    </section>
  );
}
