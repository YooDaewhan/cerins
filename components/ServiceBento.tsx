"use client";

import Link from "next/link";
import { motion } from "motion/react";
import type { ReactNode } from "react";
import type { LocaleCode } from "@/src/lib/types";
import { buildLocalizedPath } from "@/src/lib/i18n";
import { siteText, COMING_SOON_HREF, comingSoonLabel } from "@/src/lib/siteText";

// Ảnh từng thẻ dịch vụ (public/images/services, Brian chọn 03/12/2026).
// 0165 (Brian 18/12): bỏ Lập Hồ Sơ + Quản Lý Dự Án; thêm Đánh Giá Nhà Cung Cấp Và FAT (ảnh trang FAT) và Chứng Kiến Thử Nghiệm (chưa có trang).
const IMAGES = {
  certification: "/images/services/certification.jpg",
  inspection: "/images/services/inspection.jpg",
  ndt: "/images/services/ndt.jpg",
  fat: "/images/hero/inspection-supplier-audit.jpg",
  witness: "/images/services/doc-test.jpg",
};

// Optional mp4 URLs per card (muted loop, IMAGES entry as poster). None for now: every card shows its photo.
const VIDEOS: Partial<Record<keyof typeof IMAGES, string>> = {};

type BentoId = "certification" | "inspection" | "ndt" | "fat" | "witness";

interface BentoItem {
  id: BentoId;
  title: string;
  eyebrow: string;
  description: string;
  href?: string; // không có = chưa có trang riêng (không bấm được). 0165a: không hiện Sắp Ra Mắt – dịch vụ đã có (Brian 18/12)
  className: string;
  icon: ReactNode;
  image: string;
  video?: string;
  big?: boolean;
  soon?: string;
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

const eye = (
  <svg className="w-6 h-6" fill="none" viewBox="0 0 24 24" stroke="currentColor">
    <path strokeLinecap="round" strokeLinejoin="round" strokeWidth={1.5} d="M2.5 12S6 5 12 5s9.5 7 9.5 7-3.5 7-9.5 7-9.5-7-9.5-7z" />
    <circle cx="12" cy="12" r="3" strokeWidth={1.5} />
  </svg>
);

const ITEMS: Omit<BentoItem, "title" | "eyebrow" | "description">[] = [
  // 0165: Chứng Nhận rộng hết hàng trên, 4 thẻ nhỏ hàng dưới
  {
    id: "certification",
    href: "/certification/russia",
    className: "sm:col-span-2 lg:col-span-4 lg:row-span-1",
    icon: cert,
    image: IMAGES.certification,
    video: VIDEOS.certification,
    big: true,
  },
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
    id: "fat",
    href: "/inspection/general-inspection/supplier-audit-fat",
    className: "lg:col-span-1 lg:row-span-1",
    icon: doc,
    image: IMAGES.fat,
  },
  {
    id: "witness",
    className: "lg:col-span-1 lg:row-span-1",
    icon: eye,
    image: IMAGES.witness,
  },
];

function BigCard({ item, index }: { item: BentoItem; index: number }) {
  return (
    <motion.div
      initial={{ opacity: 0, y: 24 }}
      whileInView={{ opacity: 1, y: 0 }}
      viewport={{ once: true, margin: "-80px" }}
      transition={{ duration: 0.5, delay: index * 0.06, ease: [0.2, 0.7, 0.2, 1] }}
      className={item.className}
    >
      <Link
        href={item.href ?? "#"}
        className="group relative h-full block overflow-hidden rounded-2xl border border-(--hairline) bg-[#0a1f44] transition-all duration-300 hover:-translate-y-1 hover:shadow-[0_30px_70px_-25px_rgba(10,31,68,0.5)]"
      >
        <div className="absolute inset-0 overflow-hidden transition-transform duration-[1.4s] ease-out group-hover:scale-[1.06]">
          {item.video ? (
            <video
              className="absolute inset-0 w-full h-full object-cover"
              src={item.video}
              poster={item.image}
              autoPlay
              muted
              loop
              playsInline
              preload="metadata"
              disableRemotePlayback
            />
          ) : (
            <div
              className="absolute inset-0 bg-cover bg-center"
              style={{ backgroundImage: `url('${item.image}')` }}
            />
          )}
        </div>
        <div className="absolute inset-0 bg-gradient-to-t from-[#0a1f44]/95 via-[#0a1f44]/55 to-[#0a1f44]/10" />
        <div
          aria-hidden
          className="pointer-events-none absolute inset-x-0 top-0 h-px bg-gradient-to-r from-transparent via-(--gold)/50 to-transparent"
        />

        {/* Thẻ lớn: chỉ hiện tên dịch vụ (Brian 03/12/2026). */}
        <div className="relative h-full flex flex-col justify-end p-7 lg:p-8">
          <h3 className="text-3xl lg:text-4xl xl:text-5xl font-bold text-white tracking-tight leading-[1.1]">
            {item.title}
          </h3>
        </div>
      </Link>
    </motion.div>
  );
}

/** Thẻ có trang → Link; chưa có trang → khung tĩnh (0165). */
function CardShell({ href, className, children }: { href?: string; className: string; children: ReactNode }) {
  if (href) return <Link href={href} className={className}>{children}</Link>;
  return <div className={className.replace(/hover:\S+/g, "")}>{children}</div>;
}

function SmallCard({ item, index }: { item: BentoItem; index: number }) {
  return (
    <motion.div
      initial={{ opacity: 0, y: 24 }}
      whileInView={{ opacity: 1, y: 0 }}
      viewport={{ once: true, margin: "-80px" }}
      transition={{ duration: 0.5, delay: index * 0.06, ease: [0.2, 0.7, 0.2, 1] }}
      className={item.className}
    >
      <CardShell
        href={item.href}
        className="group relative h-full flex flex-col overflow-hidden rounded-2xl border border-(--hairline) bg-white transition-all duration-300 hover:-translate-y-1 hover:border-(--on-brand)/20 hover:shadow-[0_24px_60px_-24px_rgba(10,31,68,0.18)]"
      >
        <div className="relative overflow-hidden basis-[48%] flex-shrink-0 bg-(--surface-2)">
          <div className="absolute inset-0 overflow-hidden transition-transform duration-[1.4s] ease-out group-hover:scale-[1.08]">
            {item.video ? (
              <video
                className="absolute inset-0 w-full h-full object-cover"
                src={item.video}
                poster={item.image}
                autoPlay
                muted
                loop
                playsInline
                preload="metadata"
                disableRemotePlayback
              />
            ) : (
              <div
                className="absolute inset-0 bg-cover bg-center"
                style={{ backgroundImage: `url('${item.image}')` }}
              />
            )}
          </div>
          <div className="absolute inset-0 bg-gradient-to-t from-(--on-brand)/35 via-transparent to-transparent" />
          <div className="absolute top-3 left-3 inline-flex w-9 h-9 items-center justify-center rounded-lg bg-white/85 backdrop-blur-sm text-(--brand) ring-1 ring-white/60">
            {item.icon}
          </div>
        </div>

        <div className="relative flex flex-col flex-1 p-5">
          <span className="text-[10px] font-semibold tracking-[0.12em] text-(--brand) uppercase mb-2">
            {item.eyebrow}
            {item.soon && <span className="soon-tag">{item.soon}</span>}
          </span>
          <h3 className="text-base lg:text-lg font-semibold text-(--on-brand) mb-1.5 tracking-tight leading-snug">
            {item.title}
          </h3>
          <p className="text-xs text-(--ink-muted) leading-snug line-clamp-2">
            {item.description}
          </p>
          {item.href && <div className="mt-auto pt-3 inline-flex items-center text-(--brand) transition-transform group-hover:translate-x-1">
            <svg className="w-3 h-3" fill="none" viewBox="0 0 24 24" stroke="currentColor">
              <path strokeLinecap="round" strokeLinejoin="round" strokeWidth={2} d="M9 5l7 7-7 7" />
            </svg>
          </div>}
        </div>
      </CardShell>
    </motion.div>
  );
}

export default function ServiceBento({ locale }: { locale: LocaleCode }) {
  const t = siteText(locale).bento;
  const items: BentoItem[] = ITEMS.map((it) => ({
    ...it,
    ...t.items[it.id],
    href: it.href ? buildLocalizedPath(locale, it.href) : undefined,
    soon: it.href && COMING_SOON_HREF.test(it.href) ? comingSoonLabel(locale) : undefined,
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
      <div
        aria-hidden
        className="pointer-events-none absolute inset-x-0 top-0 h-px bg-gradient-to-r from-transparent via-(--gold)/40 to-transparent"
      />

      <div className="relative h-full max-w-7xl mx-auto px-4 sm:px-6 lg:px-10 py-10 lg:py-14 flex flex-col">
        <div className="pt-7 mb-6 lg:mb-8">
          <div className="flex flex-col items-start gap-3">
            <h2 className="text-3xl lg:text-5xl font-bold tracking-tight text-white">
              {t.title.pre}<span className="text-(--gold)">{t.title.hi}</span>{t.title.post}
            </h2>
            <p className="text-sm lg:text-base text-white/65">
              {t.intro}
            </p>
          </div>
        </div>

        <div className="grid flex-1 min-h-0 grid-cols-1 sm:grid-cols-2 lg:grid-cols-4 lg:grid-rows-2 gap-3 lg:gap-4">
          {items.map((item, i) =>
            item.big ? (
              <BigCard key={item.id} item={item} index={i} />
            ) : (
              <SmallCard key={item.id} item={item} index={i} />
            ),
          )}
        </div>
      </div>
    </section>
  );
}
