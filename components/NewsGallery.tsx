"use client";

// Photos / videos of a news article, always shown at the top.
// 1 photo: centred (max 80%) · 2: two columns · 3: one large + two small · 4: 2×2 · 5+: one large + four small, last tile "+N".
// Videos take the full width above the photos. Clicking a photo opens a viewer with previous / next.

import { useCallback, useEffect, useState } from "react";
import type { NewsMedia } from "@/src/lib/newsContent";

export default function NewsGallery({ media, title, placeholder }: { media: NewsMedia[]; title: string; placeholder?: string }) {
  const videos = media.filter((m) => m.kind !== "img");
  const photos = media.filter((m) => m.kind === "img");
  const [open, setOpen] = useState<number | null>(null);

  const close = useCallback(() => setOpen(null), []);
  const step = useCallback(
    (d: number) => setOpen((i) => (i === null ? i : (i + d + photos.length) % photos.length)),
    [photos.length],
  );

  useEffect(() => {
    if (open === null) return;
    const onKey = (e: KeyboardEvent) => {
      if (e.key === "Escape") close();
      if (e.key === "ArrowRight") step(1);
      if (e.key === "ArrowLeft") step(-1);
    };
    window.addEventListener("keydown", onKey);
    document.body.style.overflow = "hidden";
    return () => {
      window.removeEventListener("keydown", onKey);
      document.body.style.overflow = "";
    };
  }, [open, close, step]);

  // no photo / video: same CERINS block as the news list card, so every article starts with a picture area
  if (media.length === 0)
    return (
      <div className="news-gallery mb-8 flex aspect-[16/6] w-full flex-col items-center justify-center gap-2 rounded-lg bg-[#4C4C3C]">
        {/* eslint-disable-next-line @next/next/no-img-element */}
        <img src="/cerins_logo.png" alt="CERINS" className="h-12 w-auto rounded-full bg-white px-2 py-1" />
        {placeholder && <span className="text-[13px] tracking-wide text-[#e4e4dc]">{placeholder}</span>}
      </div>
    );

  const n = photos.length;
  const shown = n >= 5 ? photos.slice(0, 5) : photos;
  const more = n - shown.length;

  const tile = (p: NewsMedia, i: number, extra = "") => (
    <button
      key={i}
      type="button"
      onClick={() => setOpen(i)}
      className={`ng-tile relative block overflow-hidden rounded-lg bg-[#f6f5f1] ${extra}`}
      aria-label={p.alt || title}
    >
      {/* eslint-disable-next-line @next/next/no-img-element */}
      <img src={p.src} alt={p.alt || title} loading={i === 0 ? "eager" : "lazy"} className="h-full w-full object-cover transition-transform duration-300 hover:scale-[1.03]" />
      {more > 0 && i === shown.length - 1 && (
        <span className="absolute inset-0 flex items-center justify-center bg-black/55 text-2xl font-bold text-white">+{more}</span>
      )}
    </button>
  );

  let grid: React.ReactNode = null;
  if (n === 1) {
    grid = (
      <div className="mx-auto w-full sm:w-4/5">
        <button type="button" onClick={() => setOpen(0)} className="ng-tile block w-full" aria-label={photos[0].alt || title}>
          {/* eslint-disable-next-line @next/next/no-img-element */}
          <img src={photos[0].src} alt={photos[0].alt || title} className="mx-auto h-auto max-h-[520px] w-auto max-w-full rounded-lg" />
        </button>
      </div>
    );
  } else if (n === 2) {
    grid = <div className="grid grid-cols-2 gap-2 sm:gap-3">{shown.map((p, i) => tile(p, i, "aspect-[4/3]"))}</div>;
  } else if (n === 3) {
    grid = (
      <div className="grid grid-cols-2 gap-2 sm:h-[420px] sm:grid-cols-[2fr_1fr] sm:grid-rows-2 sm:gap-3">
        {tile(shown[0], 0, "col-span-2 aspect-[4/3] sm:col-span-1 sm:aspect-auto sm:row-span-2")}
        {tile(shown[1], 1, "aspect-[4/3] sm:aspect-auto")}
        {tile(shown[2], 2, "aspect-[4/3] sm:aspect-auto")}
      </div>
    );
  } else if (n === 4) {
    grid = <div className="grid grid-cols-2 gap-2 sm:gap-3">{shown.map((p, i) => tile(p, i, "aspect-[4/3]"))}</div>;
  } else if (n >= 5) {
    grid = (
      <div className="grid grid-cols-2 gap-2 sm:h-[420px] sm:grid-cols-[2fr_1fr_1fr] sm:grid-rows-2 sm:gap-3">
        {shown.map((p, i) => tile(p, i, `aspect-[4/3] sm:aspect-auto ${i === 0 ? "col-span-2 sm:col-span-1 sm:row-span-2" : ""}`))}
      </div>
    );
  }

  return (
    <div className="news-gallery mb-8 space-y-3">
      {videos.map((v, i) => (
        <div
          key={`v${i}`}
          className="ng-video aspect-video w-full overflow-hidden rounded-lg bg-black [&>iframe]:h-full [&>iframe]:w-full [&>video]:h-full [&>video]:w-full"
          dangerouslySetInnerHTML={{ __html: v.html ?? "" }}
        />
      ))}
      {grid}

      {open !== null && (
        <div
          role="dialog"
          aria-modal="true"
          className="fixed inset-0 z-[200] flex items-center justify-center bg-black/90 p-4"
          onClick={close}
        >
          {/* eslint-disable-next-line @next/next/no-img-element */}
          <img
            src={photos[open].src}
            alt={photos[open].alt || title}
            className="max-h-[88vh] max-w-full rounded object-contain"
            onClick={(e) => e.stopPropagation()}
          />
          <button type="button" aria-label="Close" onClick={close} className="absolute right-4 top-4 h-10 w-10 rounded-full bg-white/15 text-2xl leading-none text-white hover:bg-white/30">×</button>
          {n > 1 && (
            <>
              <button type="button" aria-label="Previous" onClick={(e) => { e.stopPropagation(); step(-1); }} className="absolute left-3 top-1/2 h-12 w-12 -translate-y-1/2 rounded-full bg-white/15 text-3xl leading-none text-white hover:bg-white/30">‹</button>
              <button type="button" aria-label="Next" onClick={(e) => { e.stopPropagation(); step(1); }} className="absolute right-3 top-1/2 h-12 w-12 -translate-y-1/2 rounded-full bg-white/15 text-3xl leading-none text-white hover:bg-white/30">›</button>
              <span className="absolute bottom-4 left-1/2 -translate-x-1/2 text-sm text-white/80">{open + 1} / {n}</span>
            </>
          )}
        </div>
      )}
    </div>
  );
}
