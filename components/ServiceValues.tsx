"use client";

import { useEffect, useRef, useState } from "react";
import type { ReactNode } from "react";
import { AnimatePresence, motion } from "motion/react";
import type { LocaleCode } from "@/src/lib/types";
import { siteText } from "@/src/lib/siteText";

interface ValueSlide {
  id: string;
  accent: string;
  eyebrow: string;
  title: ReactNode;
  desc: string;
  metric: string;
}

const VALUE_IDS = [
  { id: "speed", accent: "01" },
  { id: "coverage", accent: "02" },
  { id: "compliance", accent: "03" },
  { id: "trust", accent: "04" },
] as const;

const AUTO_MS = 5800;

export default function ServiceValues({ locale }: { locale: LocaleCode }) {
  const t = siteText(locale).values;
  const VALUES: ValueSlide[] = VALUE_IDS.map(({ id, accent }) => {
    const v = t.slides[id];
    return {
      id,
      accent,
      eyebrow: v.eyebrow,
      title: (
        <>
          {v.title.pre}
          <span className="text-(--brand)">{v.title.hi}</span>
          {v.title.post}
        </>
      ),
      desc: v.desc,
      metric: v.metric,
    };
  });
  const [active, setActive] = useState(0);
  const [progress, setProgress] = useState(0);
  const [paused, setPaused] = useState(false);
  const rafRef = useRef<number | null>(null);

  useEffect(() => {
    if (paused) return;
    setProgress(0);
    const startTs = performance.now();

    const tick = (now: number) => {
      const elapsed = now - startTs;
      const pct = Math.min(elapsed / AUTO_MS, 1);
      setProgress(pct);
      if (pct >= 1) {
        setActive((a) => (a + 1) % VALUE_IDS.length);
        return;
      }
      rafRef.current = requestAnimationFrame(tick);
    };

    rafRef.current = requestAnimationFrame(tick);
    return () => {
      if (rafRef.current) cancelAnimationFrame(rafRef.current);
    };
  }, [active, paused]);

  const current = VALUES[active];

  return (
    <section
      className="relative w-full h-full overflow-hidden"
      aria-label={t.eyebrow}
    >
      <video
        className="absolute inset-0 w-full h-full object-cover"
        src="/uploads/trade_bg_7s.mp4"
        autoPlay
        muted
        loop
        playsInline
        preload="auto"
        disableRemotePlayback
      />
      <div aria-hidden className="absolute inset-0 bg-black/55" />
      <div
        aria-hidden
        className="pointer-events-none absolute inset-x-0 top-0 h-px bg-gradient-to-r from-transparent via-(--gold)/40 to-transparent"
      />

      <div className="relative h-full max-w-7xl mx-auto px-4 sm:px-6 lg:px-10 py-10 lg:py-14 flex flex-col">
        <div className="flex items-center justify-between gap-4 mb-6 lg:mb-10">
          <div className="flex items-center gap-3">
            <div className="w-10 h-px bg-white/60" />
            <span className="text-[10px] font-bold tracking-[0.3em] text-white/70 uppercase">
              {t.eyebrow}
            </span>
          </div>
          <div className="font-mono text-[10px] tracking-[0.25em] text-white/60 uppercase">
            {current.accent} / {String(VALUES.length).padStart(2, "0")}
          </div>
        </div>

        <div className="relative flex-1 min-h-0 grid grid-cols-1 lg:grid-cols-12 gap-8 lg:gap-12 items-center">
          <AnimatePresence mode="wait">
            <motion.div
              key={current.id}
              initial={{ opacity: 0, y: 28 }}
              animate={{ opacity: 1, y: 0 }}
              exit={{ opacity: 0, y: -20 }}
              transition={{ duration: 0.65, ease: [0.2, 0.7, 0.2, 1] }}
              className="lg:col-span-8 relative"
            >
              <div className="text-[10px] font-bold tracking-[0.3em] text-white/60 uppercase mb-5">
                <span className="text-white">{current.eyebrow}</span>
                <span className="mx-2 text-white/30">/</span>
                {t.principles}
              </div>
              <h2 className="text-4xl sm:text-5xl lg:text-7xl font-bold tracking-tight leading-[1.04] text-white max-w-4xl">
                {current.title}
              </h2>
              <p className="mt-6 lg:mt-8 text-base lg:text-xl text-white/65 leading-relaxed max-w-2xl">
                {current.desc}
              </p>

              <div className="mt-8 inline-flex items-center gap-3 rounded-full border border-white/30 bg-white/15 backdrop-blur-sm px-4 py-2">
                <span className="w-1.5 h-1.5 rounded-full bg-(--gold)" />
                <span className="text-xs font-semibold text-white tracking-wide">
                  {current.metric}
                </span>
              </div>
            </motion.div>
          </AnimatePresence>

          <AnimatePresence mode="wait">
            <motion.div
              key={`watermark-${current.id}`}
              initial={{ opacity: 0, x: 40 }}
              animate={{ opacity: 1, x: 0 }}
              exit={{ opacity: 0, x: -20 }}
              transition={{ duration: 0.7, ease: [0.2, 0.7, 0.2, 1] }}
              className="hidden lg:flex lg:col-span-4 justify-end items-center pointer-events-none select-none"
              aria-hidden
            >
              <div className="relative">
                <div className="font-bold leading-[0.85] tracking-tight text-[16rem] xl:text-[20rem] text-white/[0.08]">
                  {current.accent}
                </div>
                <div className="absolute inset-0 flex items-center justify-center">
                  <div className="w-32 h-32 rounded-full border border-(--gold)/30" />
                </div>
              </div>
            </motion.div>
          </AnimatePresence>
        </div>

        {/* Pause only while the pointer is on the 4 tabs (the section fills the screen, so pausing on it never let the slides move). */}
        <div className="mt-6 lg:mt-10" onMouseEnter={() => setPaused(true)} onMouseLeave={() => setPaused(false)}>
          <div className="grid grid-cols-4 gap-2 sm:gap-3">
            {VALUES.map((v, i) => {
              const state =
                i === active ? "current" : i < active ? "past" : "future";
              const fill =
                state === "current"
                  ? `${progress * 100}%`
                  : state === "past"
                    ? "100%"
                    : "0%";
              return (
                <button
                  key={v.id}
                  type="button"
                  onClick={() => {
                    setActive(i);
                    setProgress(0);
                  }}
                  className="group text-left"
                  aria-label={`View ${v.eyebrow}`}
                >
                  <div className="relative h-[2px] w-full bg-white/20 overflow-hidden">
                    <span
                      className="absolute inset-y-0 left-0 bg-(--brand) transition-[width] duration-100 linear"
                      style={{ width: fill }}
                    />
                  </div>
                  <div className="mt-2 flex items-baseline justify-between gap-2">
                    <span
                      className={`font-mono text-[10px] tracking-[0.25em] uppercase transition-colors ${
                        i === active ? "text-white" : "text-white/50"
                      }`}
                    >
                      {v.accent}
                    </span>
                    <span
                      className={`text-xs font-semibold tracking-wide transition-colors ${
                        i === active
                          ? "text-white"
                          : "text-white/50 group-hover:text-white"
                      }`}
                    >
                      {v.eyebrow}
                    </span>
                  </div>
                </button>
              );
            })}
          </div>
        </div>
      </div>
    </section>
  );
}
