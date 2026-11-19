"use client";

import Link from "next/link";
import { useEffect, useRef, useState, type ReactNode } from "react";
import type { LocaleCode } from "@/src/lib/types";
import { buildLocalizedPath } from "@/src/lib/i18n";
import { siteText } from "@/src/lib/siteText";

// Swap any of these for your own photo URLs.
// Unsplash format: https://images.unsplash.com/{id}?auto=format&fit=crop&w={width}&q=80
const IMAGES = {
  certification:
    "https://images.unsplash.com/photo-1494412651409-8963ce7935a7?auto=format&fit=crop&w=1600&q=80",
  inspection:
    "https://images.unsplash.com/photo-1581094794329-c8112a89af12?auto=format&fit=crop&w=1200&q=80",
  ndt:
    "https://images.unsplash.com/photo-1581093458791-9d2b11a0c7e0?auto=format&fit=crop&w=1200&q=80",
  documentation:
    "https://images.unsplash.com/photo-1450101499163-c8848c66ca85?auto=format&fit=crop&w=1200&q=80",
  pm:
    "https://images.unsplash.com/photo-1552664730-d307ca884978?auto=format&fit=crop&w=1200&q=80",
  customs:
    "https://images.unsplash.com/photo-1605745341112-85968b19335b?auto=format&fit=crop&w=1200&q=80",
};

// Optional mp4 URLs per card. If set, the card autoplays the video (muted, looped)
// with the matching IMAGES entry used as a poster + fallback.
// Replace with your own /public/videos/*.mp4 paths once uploaded.
const VIDEOS: Partial<Record<keyof typeof IMAGES, string>> = {
  certification:
    "https://videos.pexels.com/video-files/4488879/4488879-uhd_2560_1440_25fps.mp4",
};

type BentoId = "certification" | "inspection" | "ndt" | "documentation" | "pm" | "customs";

interface BentoItem {
  id: BentoId;
  title: string;
  eyebrow: string;
  description: string;
  href: string;
  className: string;
  icon: ReactNode;
  image: string;
  video?: string;
  big?: boolean;
}

const cert = (
  <svg className="w-6 h-6" fill="none" viewBox="0 0 24 24" stroke="currentColor">
    <path strokeLinecap="round" strokeLinejoin="round" strokeWidth={1.5} d="M9 12l2 2 4-4M7.835 4.697a3.42 3.42 0 001.946-.806 3.42 3.42 0 014.438 0 3.42 3.42 0 001.946.806 3.42 3.42 0 013.138 3.138 3.42 3.42 0 00.806 1.946 3.42 3.42 0 010 4.438 3.42 3.42 0 00-.806 1.946 3.42 3.42 0 01-3.138 3.138 3.42 3.42 0 00-1.946.806 3.42 3.42 0 01-4.438 0 3.42 3.42 0 00-1.946-.806 3.42 3.42 0 01-3.138-3.138 3.42 3.42 0 00-.806-1.946 3.42 3.42 0 010-4.438 3.42 3.42 0 00.806-1.946 3.42 3.42 0 013.138-3.138z" />
  </svg>
);
const search = (
  <svg className="w-6 h-6" fill="none" viewBox="0 0 24 24" stroke="currentColor">
    <path strokeLinecap="round" strokeLinejoin="round" strokeWidth={1.5} d="M21 21l-6-6m2-5a7 7 0 11-14 0 7 7 0 0114 0z" />
  </svg>
);
const flask = (
  <svg className="w-6 h-6" fill="none" viewBox="0 0 24 24" stroke="currentColor">
    <path strokeLinecap="round" strokeLinejoin="round" strokeWidth={1.5} d="M9 3h6M10 3v6.5L4.5 18a2 2 0 001.7 3h11.6a2 2 0 001.7-3L14 9.5V3" />
  </svg>
);
const doc = (
  <svg className="w-6 h-6" fill="none" viewBox="0 0 24 24" stroke="currentColor">
    <path strokeLinecap="round" strokeLinejoin="round" strokeWidth={1.5} d="M9 12h6m-6 4h6m2 5H7a2 2 0 01-2-2V5a2 2 0 012-2h5.586a1 1 0 01.707.293l5.414 5.414a1 1 0 01.293.707V19a2 2 0 01-2 2z" />
  </svg>
);
const brief = (
  <svg className="w-6 h-6" fill="none" viewBox="0 0 24 24" stroke="currentColor">
    <path strokeLinecap="round" strokeLinejoin="round" strokeWidth={1.5} d="M16 6V4a2 2 0 00-2-2h-4a2 2 0 00-2 2v2M5 20h14a2 2 0 002-2V8a2 2 0 00-2-2H5a2 2 0 00-2 2v10a2 2 0 002 2z" />
  </svg>
);
const ship = (
  <svg className="w-6 h-6" fill="none" viewBox="0 0 24 24" stroke="currentColor">
    <path strokeLinecap="round" strokeLinejoin="round" strokeWidth={1.5} d="M3 17l3 3 3-3M9 14V7a2 2 0 012-2h6l4 4v5M21 17h-9M5 9V5a2 2 0 012-2h2" />
  </svg>
);

const ITEMS: Omit<BentoItem, "title" | "eyebrow" | "description">[] = [
  {
    id: "inspection",
    href: "/inspection/general-inspection/pre-shipment-inspection",
    className: "lg:col-span-1 lg:row-span-1",
    icon: search,
    image: IMAGES.inspection,
  },
  {
    id: "ndt",
    href: "/inspection/other-inspection/ndt",
    className: "lg:col-span-1 lg:row-span-1",
    icon: flask,
    image: IMAGES.ndt,
  },
  {
    id: "certification",
    href: "/certification/russia",
    className: "lg:col-span-2 lg:row-span-2",
    icon: cert,
    image: IMAGES.certification,
    video: VIDEOS.certification,
    big: true,
  },
  {
    id: "pm",
    href: "/services/project-management-custom-brokerage",
    className: "lg:col-span-1 lg:row-span-1",
    icon: brief,
    image: IMAGES.pm,
  },
  {
    id: "documentation",
    href: "/services/documentation",
    className: "lg:col-span-1 lg:row-span-1",
    icon: doc,
    image: IMAGES.documentation,
  },
  {
    id: "customs",
    href: "/services/logistics-customs-brokerage",
    className: "lg:col-span-1 lg:row-span-1",
    icon: ship,
    image: IMAGES.customs,
  },
];

// Ảnh chạy theo hình chữ L: hàng dưới từ trái sang phải, tới góc thì đi lên theo cột phải.
// Rê chuột vào khối thì dừng. Màn hình nhỏ / "giảm chuyển động": lưới tĩnh.
function Tile({ item }: { item: BentoItem }) {
  const [broken, setBroken] = useState(false);
  const img = useRef<HTMLImageElement | null>(null);
  useEffect(() => {
    const i = img.current;
    if (i && i.complete && i.naturalWidth === 0) setBroken(true);
  }, []);
  return (
    <Link href={item.href} className="group block text-center">
      <div className="relative overflow-hidden rounded-xl bg-[#1d3557] ring-1 ring-white/15 aspect-[16/10] transition-transform duration-300 group-hover:scale-[1.04]">
        {!broken && (
          // eslint-disable-next-line @next/next/no-img-element
          <img ref={img} src={item.image} alt="" loading="lazy" onError={() => setBroken(true)} className="absolute inset-0 w-full h-full object-cover" />
        )}
        {broken && <div className="absolute inset-0 flex items-center justify-center text-white/70">{item.icon}</div>}
        <span
          className="absolute left-3.5 right-3.5 bottom-3 text-left text-white text-sm lg:text-[17px] font-bold leading-snug lg:whitespace-nowrap lg:overflow-hidden lg:text-ellipsis"
          style={{ textShadow: "0 1px 3px rgba(0,0,0,.85), 0 0 12px rgba(0,0,0,.6)" }}
        >
          {item.title}
        </span>
      </div>
    </Link>
  );
}

function Conveyor({ items }: { items: BentoItem[] }) {
  const box = useRef<HTMLDivElement | null>(null);
  const refs = useRef<(HTMLDivElement | null)[]>([]);
  const [size, setSize] = useState({ w: 0, h: 0 });
  useEffect(() => {
    const el = box.current;
    if (!el) return;
    const ro = new ResizeObserver(() => setSize({ w: el.clientWidth, h: el.clientHeight }));
    ro.observe(el);
    return () => ro.disconnect();
  }, []);
  const G = 24;
  // K chọn sao cho ảnh rẽ lên ở góc không đè ảnh phía sau; khoảng cách ngang = dọc.
  // Nếu 6 ảnh không đủ phủ hết đường chạy thì một phần vòng chạy nằm ngoài khung (ẩn).
  const tw = Math.round(Math.min(300, Math.max(220, size.w / 4.2)));
  const th = Math.round(tw / 1.6);
  const K = (-G + Math.sqrt(G * G + 4 * th * (tw + G))) / (2 * th);
  const yb = size.h - th;
  const L1 = size.w;
  const VIS = L1 + Math.max(0, yb + th) * K;
  const LEN = Math.max(VIS, items.length * (tw + K * th + G));
  const n = size.w ? items.length : 0;
  const list = Array.from({ length: n }, (_, i) => items[i % items.length]);
  useEffect(() => {
    const el = box.current;
    if (!el || !n) return;
    const reduce = window.matchMedia("(prefers-reduced-motion: reduce)").matches;
    const GAP = LEN / n;
    let off = 0, last = performance.now(), raf = 0, hover = false;
    const enter = () => (hover = true), leave = () => (hover = false);
    el.addEventListener("mouseenter", enter);
    el.addEventListener("mouseleave", leave);
    const tick = (t: number) => {
      const dt = Math.min(64, t - last);
      last = t;
      if (!hover && !reduce && !document.hidden) off += dt * 0.04;
      refs.current.forEach((node, i) => {
        if (!node || i >= n) return;
        const p = (((off + i * GAP) % LEN) + LEN) % LEN;
        const up = p >= L1;
        const x = p >= VIS ? -tw : up ? size.w - tw : -tw + p;
        const y = p >= VIS ? yb : up ? yb - (p - L1) / K : yb;
        const o = p >= VIS ? 0 : Math.min(1, p / 90, (VIS - p) / 90);
        node.style.zIndex = up ? "2" : "1";
        node.style.transform = `translate(${x}px, ${y}px)`;
        node.style.opacity = String(o);
      });
      raf = requestAnimationFrame(tick);
    };
    raf = requestAnimationFrame(tick);
    return () => {
      cancelAnimationFrame(raf);
      el.removeEventListener("mouseenter", enter);
      el.removeEventListener("mouseleave", leave);
    };
  }, [n, LEN, VIS, L1, tw, yb, K, size.w]);
  return (
    <div ref={box} className="absolute inset-x-0 top-0 bottom-6">
      {list.map((it, i) => (
        <div key={i} ref={(node) => { refs.current[i] = node; }} className="absolute left-0 top-0 will-change-transform" style={{ opacity: 0, width: tw }}>
          <Tile item={it} />
        </div>
      ))}
    </div>
  );
}

export default function ServiceBento({ locale }: { locale: LocaleCode }) {
  const t = siteText(locale).bento;
  const items: BentoItem[] = ITEMS.map((it) => ({
    ...it,
    ...t.items[it.id],
    href: buildLocalizedPath(locale, it.href),
  }));
  return (
    <section className="relative w-full h-full overflow-hidden text-(--on-brand)">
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
      <div className="relative h-full max-w-7xl mx-auto px-4 sm:px-6 lg:px-10 py-10 lg:py-14 flex flex-col">
        <div className="lg:absolute lg:left-10 lg:top-14 lg:z-10 lg:max-w-[52%] mb-6 lg:mb-0">
          <div className="flex items-center gap-3 mb-3">
            <div className="w-10 h-px bg-(--gold)" />
            <span className="text-[11px] font-bold tracking-[0.15em] text-(--gold) uppercase">{t.eyebrow}</span>
          </div>
          <h2 className="text-3xl lg:text-5xl font-bold tracking-tight text-white leading-tight">
            {t.title.pre}<span className="text-(--gold)">{t.title.hi}</span>{t.title.post}
          </h2>
          <p className="mt-4 text-sm lg:text-base text-white/70 max-w-lg">{t.intro}</p>
        </div>
        <div className="hidden lg:block relative flex-1 min-h-0">
          <Conveyor items={items} />
        </div>
        <div className="lg:hidden grid grid-cols-2 sm:grid-cols-3 gap-4">
          {items.map((it) => (
            <Tile key={it.id} item={it} />
          ))}
        </div>
      </div>
    </section>
  );
}
