"use client";

import { useState, useEffect, useRef, useCallback } from "react";
import { siteText } from "@/src/lib/siteText";
import { libraryText } from "@/src/lib/libraryText";
import type { HeroSlide, LocaleCode } from "@/src/lib/types";
import { isVideoUrl } from "@/src/lib/media";

const INTERVAL = 5500;
const DEFAULT_LOCALE: LocaleCode = "ko";

interface HeroSliderProps {
  slides: HeroSlide[];
  locale: LocaleCode;
  // 0090: video chúc mừng (admin › Video chúc mừng) – trong khoảng ngày hiện thì là cảnh đầu tiên.
  greeting?: { src: string; title: string } | null;
}

type Scene = { eyebrow: string; pre: string; hi: string; post: string; desc: string; metric: string; video?: string };

function localized(path: string, locale: LocaleCode): string {
  if (locale === DEFAULT_LOCALE) return path;
  return "/" + locale + path;
}

export default function HeroSlider({ slides, locale, greeting = null }: HeroSliderProps) {
  const t = siteText(locale).hero;
  // 0088: 4 cảnh cố định. Cảnh 1 = chữ ảnh trượt đầu tiên trong admin (không câu phụ);
  // cảnh 2–4 = Phạm Vi, Tốc Độ, Uy Tín (chữ của phần "Vì Sao Chọn CERINS" cũ). Ảnh nền vẫn lấy từ admin theo thứ tự.
  const v = siteText(locale).values.slides;
  const base: Scene[] = slides.length
    ? [
        { eyebrow: slides[0].eyebrow, pre: slides[0].headline, hi: "", post: "", desc: "", metric: "" },
        ...(["coverage", "speed", "trust"] as const).map((k) => ({
          eyebrow: v[k].eyebrow,
          ...v[k].title,
          desc: v[k].desc,
          metric: v[k].metric,
        })),
      ]
    : [];
  const scenes: Scene[] =
    greeting && base.length
      ? [{ eyebrow: "", pre: greeting.title, hi: "", post: "", desc: "", metric: "", video: greeting.src }, ...base]
      : base;
  const off = scenes.length - base.length; // số cảnh video đứng trước
  const bgs = scenes.map((_, i) => slides[Math.max(0, i - off) % slides.length]);
  const total = scenes.length;
  const videoRef = useRef<HTMLVideoElement>(null);
  const [vidMs, setVidMs] = useState(8000);
  const [vidMuted, setVidMuted] = useState(true);

  const [current, setCurrent] = useState(0);
  const [progress, setProgress] = useState(0);
  const curIsVideo = !!scenes[current]?.video;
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
      const pct = Math.min(elapsed / (curIsVideo ? vidMs : INTERVAL), 1);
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
  }, [total, current, goTo, curIsVideo, vidMs]);

  // Video chúc mừng: tới cảnh video thì chạy lại từ đầu, rời cảnh thì dừng.
  useEffect(() => {
    const el = videoRef.current;
    if (!el) return;
    if (curIsVideo) {
      el.currentTime = 0;
      void el.play().catch(() => {});
    } else el.pause();
  }, [curIsVideo, current]);

  useEffect(() => {
    const onKey = (e: KeyboardEvent) => {
      if (e.key === "ArrowLeft") prev();
      if (e.key === "ArrowRight") next();
    };
    window.addEventListener("keydown", onKey);
    return () => window.removeEventListener("keydown", onKey);
  }, [prev, next]);


  if (total === 0) {
    return (
      <section className="relative w-full h-full overflow-hidden select-none bg-[#0d2244]" />
    );
  }

  const scene = scenes[displayIdx];

  return (
    <section className="relative w-full h-full overflow-hidden select-none">
      {bgs.map((s, i) => {
        const active = i === current;
        const isVideo = isVideoUrl(s.image);
        return (
          <div
            key={i}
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

      {greeting && (
        <div
          className="hero-greet absolute inset-0 z-[4] transition-opacity duration-700"
          style={{ opacity: curIsVideo ? 1 : 0, pointerEvents: curIsVideo ? "auto" : "none" }}
          aria-hidden={!curIsVideo}
        >
          <video
            ref={videoRef}
            src={greeting.src}
            muted={vidMuted}
            playsInline
            preload="auto"
            aria-label={greeting.title}
            onLoadedMetadata={(e) => {
              const d = e.currentTarget.duration;
              if (Number.isFinite(d) && d > 1) setVidMs(Math.min(d, 60) * 1000);
            }}
          />
          <button
            type="button"
            className="hero-greet-sound"
            onClick={() => setVidMuted((m) => !m)}
            aria-label={vidMuted ? t.soundOn : t.mute}
          >
            <svg viewBox="0 0 24 24" fill="currentColor" aria-hidden>
              <path d="M4 9v6h4l5 5V4L8 9H4z" />
              {vidMuted ? (
                <path d="M16 8l5 5m0-5l-5 5" stroke="currentColor" strokeWidth={2} strokeLinecap="round" fill="none" />
              ) : (
                <path d="M16.5 8.5a5 5 0 010 7M19 6a8.5 8.5 0 010 12" stroke="currentColor" strokeWidth={2} strokeLinecap="round" fill="none" />
              )}
            </svg>
            <span>{vidMuted ? t.soundOn : t.mute}</span>
          </button>
        </div>
      )}

      <div className="relative z-[5] h-full flex items-center">
        <div className="max-w-[1280px] mx-auto w-full px-6 sm:px-10 lg:px-12">
          <div>
            <div className="max-w-2xl" key={`text-${displayIdx}`} style={curIsVideo ? { visibility: "hidden" } : undefined}>
            <div
              className="flex items-center gap-3 mb-6"
              style={{
                animation: "slideUp 0.7s cubic-bezier(.2,.7,.2,1) both",
              }}
            >
              <div className="w-10 h-px bg-(--brand)" />
              <span className="text-xs font-bold tracking-[0.15em] text-(--gold) uppercase whitespace-nowrap">
                {scene.eyebrow}
              </span>
            </div>

            <h1
              className="text-3xl sm:text-4xl lg:text-[2.9rem] font-bold text-white leading-[1.15] mb-6"
              style={{
                animation: "slideUp 0.8s cubic-bezier(.2,.7,.2,1) 0.08s both",
              }}
            >
              {scene.pre}
              {scene.hi && <span className="text-(--gold)">{scene.hi}</span>}
              {scene.post}
            </h1>

            {(scene.desc || scene.metric) && (
              <div
                className="mb-9 max-w-xl"
                style={{
                  animation: "slideUp 0.8s cubic-bezier(.2,.7,.2,1) 0.18s both",
                }}
              >
                {scene.desc && <p className="text-gray-200/90 text-base sm:text-lg leading-relaxed">{scene.desc}</p>}
                {scene.metric && <p className="mt-3 text-sm font-bold tracking-wide text-(--gold)">{scene.metric}</p>}
              </div>
            )}

            <div
              className="flex flex-wrap gap-3"
              style={{
                animation: "slideUp 0.8s cubic-bezier(.2,.7,.2,1) 0.28s both",
              }}
            >
              {/* 0087: nút "Dịch Vụ Của Chúng Tôi" thay bằng nút xem video giới thiệu (video ở trang Thư Viện). */}
              <a
                href={localized("/library", locale)}
                className="inline-flex items-center gap-2.5 pl-1.5 pr-5 py-1.5 border border-white/35 bg-white/10 text-white text-sm font-semibold rounded-full hover:bg-white hover:text-(--brand) transition-all duration-300"
              >
                <span className="w-9 h-9 rounded-full bg-(--brand) flex items-center justify-center">
                  <svg className="w-3.5 h-3.5 text-white" viewBox="0 0 24 24" fill="currentColor" aria-hidden>
                    <path d="M8 5v14l11-7z" />
                  </svg>
                </span>
                {libraryText(locale).watchVideo}
              </a>
            </div>
            </div>
          </div>
        </div>
      </div>

      {/* 0088: nút ‹ › nằm cạnh vạch chuyển ảnh (không còn đè lên chữ tiêu đề ở laptop 1280×720). */}
      <div className="absolute bottom-6 left-1/2 -translate-x-1/2 z-[10] flex items-center gap-2 sm:gap-3">
        <button
          type="button"
          onClick={prev}
          aria-label={t.prevSlide}
          className="mx-1 w-10 h-10 hidden sm:flex items-center justify-center rounded-full border border-white/30 text-white bg-white/5 backdrop-blur-sm hover:bg-white hover:text-(--brand) hover:border-white transition-all duration-300"
        >
          <svg className="w-4 h-4" fill="none" viewBox="0 0 24 24" stroke="currentColor" strokeWidth={2} strokeLinecap="round" strokeLinejoin="round">
            <path d="M15 19l-7-7 7-7" />
          </svg>
        </button>
        {scenes.map((_, i) => {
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
        <button
          type="button"
          onClick={next}
          aria-label={t.nextSlide}
          className="mx-1 w-10 h-10 hidden sm:flex items-center justify-center rounded-full border border-white/30 text-white bg-white/5 backdrop-blur-sm hover:bg-white hover:text-(--brand) hover:border-white transition-all duration-300"
        >
          <svg className="w-4 h-4" fill="none" viewBox="0 0 24 24" stroke="currentColor" strokeWidth={2} strokeLinecap="round" strokeLinejoin="round">
            <path d="M9 5l7 7-7 7" />
          </svg>
        </button>
      </div>

      <div className="absolute bottom-9 right-8 z-[10] text-white/60 text-xs font-mono select-none">
        <span className="text-white font-semibold">
          {String(current + 1).padStart(2, "0")}
        </span>
        <span className="mx-1 text-white/40">/</span>
        {String(total).padStart(2, "0")}
      </div>

      <div className="hidden sm:flex absolute bottom-9 left-8 z-[10] items-center gap-2 text-white/40 text-[10px] tracking-[0.3em] uppercase">
        <div className="w-px h-6 bg-white/30 animate-[scrollHint_1.8s_ease-in-out_infinite]" />
        Scroll
      </div>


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
