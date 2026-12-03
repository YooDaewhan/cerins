"use client";

import { useEffect, useState } from "react";
import type { Partner } from "@/src/lib/types";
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

export default function ServiceValues({
  locale,
  partners = [],
}: {
  locale: LocaleCode;
  /** Clients and projects (admin > Partners), shown as a logo strip at the bottom of this screen */
  partners?: Partner[];
}) {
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
  // Slides change on their own (the 1–4 tabs were removed, 03/12).
  useEffect(() => {
    const id = setTimeout(() => setActive((a) => (a + 1) % VALUE_IDS.length), AUTO_MS);
    return () => clearTimeout(id);
  }, [active]);

  const current = VALUES[active];

  return (
    <section
      className="relative w-full h-full overflow-hidden flex flex-col"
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

      <div className="relative flex-1 min-h-0 w-full max-w-7xl mx-auto px-4 sm:px-6 lg:px-10 pt-8 lg:pt-10 pb-6 flex flex-col">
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
                {t.eyebrow}
                <span className="mx-2 text-white/30">/</span>
                <span className="text-white">{current.eyebrow}</span>
              </div>
              <h2 className="text-4xl sm:text-5xl lg:text-6xl font-bold tracking-tight leading-[1.04] text-white max-w-4xl">
                {current.title}
              </h2>
              <p className="mt-6 lg:mt-8 text-base lg:text-xl text-white/65 leading-relaxed max-w-2xl">
                {current.desc}
              </p>

              {current.metric && (
                <div className="mt-8 inline-flex items-center gap-3 rounded-full border border-white/30 bg-white/15 backdrop-blur-sm px-4 py-2">
                  <span className="w-1.5 h-1.5 rounded-full bg-(--gold)" />
                  <span className="text-xs font-semibold text-white tracking-wide">{current.metric}</span>
                </div>
              )}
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

      </div>
      {partners.length > 0 && <ClientStrip partners={partners} label={t.clients} />}
    </section>
  );
}

/** "Clients and projects": two rows of names running in opposite directions (first half / second half of
 *  admin > Partners), moved here from the old black strip under this screen. */
function ClientStrip({ partners, label }: { partners: Partner[]; label: string }) {
  const mid = Math.ceil(partners.length / 2);
  const rowA = partners.slice(0, mid);
  const rowB = partners.slice(mid).length ? partners.slice(mid) : partners;
  const loop = (row: Partner[]) => Array.from({ length: 6 }, () => row).flat();
  const Row = ({ row, reverse }: { row: Partner[]; reverse?: boolean }) => (
    <div className={`client-marquee ${reverse ? "client-marquee-rev" : ""} flex w-max items-center gap-10`}>
      {loop(row).map((p, i) => (
        <span key={`${p.id}-${i}`} className="flex flex-shrink-0 items-center gap-10 whitespace-nowrap" aria-hidden={i >= row.length}>
          <span className="text-base lg:text-lg font-semibold tracking-wide text-white">{p.name}</span>
          <span className="h-1 w-1 rounded-full bg-(--gold)/70" />
        </span>
      ))}
    </div>
  );
  return (
    // Solid dark-blue band across the whole width so the client names stand out from the photo above.
    <div className="relative z-10 w-full bg-[#0b2457] border-t-2 border-(--gold)/60 py-3 lg:py-4">
      <div className="max-w-7xl mx-auto px-4 sm:px-6 lg:px-10 mb-2 flex items-center gap-3">
        <div className="w-10 h-px bg-(--gold)" />
        <span className="text-[10px] font-bold tracking-[0.3em] text-(--gold) uppercase">{label}</span>
      </div>
      <div className="relative space-y-2 overflow-hidden [mask-image:linear-gradient(to_right,transparent,black_4%,black_96%,transparent)]">
        <Row row={rowA} />
        <Row row={rowB} reverse />
      </div>
    </div>
  );
}
