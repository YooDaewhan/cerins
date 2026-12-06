"use client";

import { useEffect, useId, useMemo, useRef, useState } from "react";
import { AnimatePresence, motion } from "motion/react";
import type { LocaleCode } from "@/src/lib/types";
import { siteText } from "@/src/lib/siteText";
import Link from "next/link";
import { geoCentroid, geoGraticule, geoNaturalEarth1, geoPath } from "d3-geo";
import { type Step } from "./ServiceProcess";
import { COUNTRY_TO_STEP, HOME, WEST_BOUND, loadWorldCountries } from "./worldGeo";

const WIDTH = 820;
const HEIGHT = 430;
/** Order of the automatic tour, by certification page slug (grouped by region) */
const TOUR_ORDER = ["europe", "russia", "belarus", "kazakhstan", "uzbekistan", "turkmenistan", "indiacerti", "india", "china", "vietnam"];
/** Time each country stays before the map moves to the next one */
const AUTOPLAY_MS = 5800;
/** Tên ngắn trên nút chọn khu vực: tên nước theo ngôn ngữ (Intl), Châu Âu dùng tiêu đề trang. */
const SLUG_REGION: Record<string, string> = {
  russia: "RU", belarus: "BY", kazakhstan: "KZ", uzbekistan: "UZ", turkmenistan: "TM",
  indiacerti: "IN", india: "IN", china: "CN", vietnam: "VN",
};
function shortName(locale: string, slug: string | undefined, title: string): string {
  const code = slug ? SLUG_REGION[slug] : undefined;
  if (!code) return title;
  try {
    return new Intl.DisplayNames([locale], { type: "region" }).of(code) ?? title;
  } catch {
    return title;
  }
} // same pace as the "Why CERINS" slides (ServiceValues AUTO_MS)

// ponytail: EAFR/EU/AS/OC only — Americas + poles excluded per design.
const REGION = {
  type: "Polygon" as const,
  coordinates: [[
    [WEST_BOUND, -55],
    [180, -55],
    [180, 72],
    [WEST_BOUND, 72],
    [WEST_BOUND, -55],
  ]],
};

export default function ServiceFlatMap({ steps, locale }: { steps?: Step[]; locale: LocaleCode }) {
  const t = siteText(locale).map;
  const nav = siteText(locale).hero;
  const chipsRef = useRef<HTMLDivElement>(null);
  const allCountries = useMemo(() => loadWorldCountries(), []);

  const countryToStep = useMemo(() => {
    if (!steps || steps.length === 0) return COUNTRY_TO_STEP;
    const map: Record<string, Step> = {};
    for (const step of steps) {
      for (const name of step.mapCountries ?? []) map[name] = step;
    }
    map["South Korea"] = HOME;
    return map;
  }, [steps]);

  const countries = useMemo(
    () =>
      allCountries.filter((c) => {
        const [lon, lat] = geoCentroid(c);
        return lon >= WEST_BOUND && lon <= 180 && lat >= -55 && lat <= 72;
      }),
    [allCountries],
  );

  const nameToFeature = useMemo(() => {
    const map: Record<string, (typeof countries)[number]> = {};
    countries.forEach((c) => {
      map[c.properties.name] = c;
    });
    return map;
  }, [countries]);

  const koreaCentroid = useMemo(() => {
    const korea = nameToFeature["South Korea"];
    return korea ? geoCentroid(korea) : null;
  }, [nameToFeature]);

  const projection = useMemo(
    () => geoNaturalEarth1().fitExtent([[0, 0], [WIDTH, HEIGHT]], REGION),
    [],
  );
  const pathGen = useMemo(() => geoPath(projection), [projection]);

  // 경위도 격자 (15도 간격) — 배경에 흐리게 깔아 첨단 느낌 보강.
  const graticuleD = useMemo(
    () => pathGen(geoGraticule().step([15, 15])()) ?? "",
    [pathGen],
  );

  // Auto tour: the map highlights one country after another (no clicking), the panel follows.
  const [active, setActive] = useState(0);
  const [paused, setPaused] = useState(false);
  // 0088: người xem bấm ‹ › hoặc tên khu vực → dừng tự chạy.
  const [manual, setManual] = useState(false);
  const [inView, setInView] = useState(false);
  const sectionRef = useRef<HTMLElement>(null);
  // SVG 는 마운트 후에만 렌더 — geoCentroid 부동소수점 차이로 인한 하이드레이션 불일치 방지.
  const [mounted, setMounted] = useState(false);
  useEffect(() => setMounted(true), []);
  const rawId = useId().replace(/:/g, "");
  const arrowId = `flatmap-arrow-${rawId}`;
  const glowId = `flatmap-glow-${rawId}`;
  const bgGlowId = `flatmap-bgglow-${rawId}`;
  const landGradId = `flatmap-land-${rawId}`;
  const softGlowId = `flatmap-soft-${rawId}`;
  const markerGlowId = `flatmap-mglow-${rawId}`;
  const cardShadowId = `flatmap-cardshadow-${rawId}`;


  // 거래국 중앙에 찍을 고리 마커 — 국경/채색 대신 이것만 표시. 스텝(거래국)당 하나만.
  const markers = useMemo(() => {
    const out: { name: string; step: Step; x: number; y: number; isHome: boolean }[] = [];
    const seen = new Set<Step>();
    for (const name of Object.keys(countryToStep)) {
      const step = countryToStep[name];
      if (seen.has(step)) continue;
      const f = nameToFeature[name];
      if (!f) continue;
      const p = projection(geoCentroid(f));
      if (!p) continue;
      seen.add(step);
      out.push({ name, step, x: p[0], y: p[1], isHome: name === "South Korea" });
    }
    return out;
  }, [countryToStep, nameToFeature, projection]);

  // 서울에서 모든 거래국으로 상시 연결되는 아크 경로.
  const routes = useMemo(() => {
    if (!koreaCentroid) return [];
    return markers
      .filter((m) => !m.isHome)
      .map((m, i) => {
        const f = nameToFeature[m.name];
        const d = f
          ? pathGen({ type: "LineString", coordinates: [koreaCentroid, geoCentroid(f)] }) ?? ""
          : "";
        return { name: m.name, d, i };
      })
      .filter((r) => r.d);
  }, [markers, koreaCentroid, nameToFeature, pathGen]);

  // Countries in the tour = markers except Korea, in the order of the steps.
  // Tour goes region by region (west → east): Europe → Russia → Central Asia → South Asia → East / South-East Asia.
  // Countries not in TOUR_ORDER follow, ordered by their position on the map (west → east).
  const tour = useMemo(() => {
    const rank = (m: (typeof markers)[number]) => {
      const i = TOUR_ORDER.indexOf(m.step.slug ?? "");
      return i >= 0 ? i : TOUR_ORDER.length + m.x / 1000;
    };
    return markers.filter((m) => !m.isHome).sort((a, b) => rank(a) - rank(b));
  }, [markers]);
  const cur = tour.length ? tour[active % tour.length] : null;
  const selected = cur?.step ?? null;
  const activeName = cur?.name ?? null;
  const arcD = useMemo(() => {
    const target = activeName ? nameToFeature[activeName] : null;
    if (!target || !koreaCentroid) return "";
    return (
      pathGen({ type: "LineString", coordinates: [koreaCentroid, geoCentroid(target)] }) ?? ""
    );
  }, [activeName, koreaCentroid, nameToFeature, pathGen]);

  useEffect(() => {
    const el = sectionRef.current;
    if (!el) return;
    const io = new IntersectionObserver(([e]) => setInView(e.isIntersecting && e.intersectionRatio > 0.4), {
      threshold: [0, 0.4, 1],
    });
    io.observe(el);
    return () => io.disconnect();
  }, []);

  useEffect(() => {
    if (!inView || paused || manual || tour.length < 2) return;
    const id = setInterval(() => setActive((a) => (a + 1) % tour.length), AUTOPLAY_MS);
    return () => clearInterval(id);
  }, [inView, paused, manual, tour.length, active]);
  // Điện thoại: hàng tên khu vực cuộn ngang, giữ ô đang chọn trong khung (chỉ cuộn ngang, không kéo trang).
  useEffect(() => {
    const box = chipsRef.current;
    const on = box?.querySelector<HTMLElement>(".on");
    if (!box || !on || box.scrollWidth <= box.clientWidth) return;
    box.scrollTo({ left: on.offsetLeft - box.clientWidth / 2 + on.offsetWidth / 2, behavior: "smooth" });
  }, [active]);
  const pick = (i: number) => {
    setManual(true);
    setActive(((i % tour.length) + tour.length) % tour.length);
  };

  // Photos of the countries (site_assets country_bg:<slug>); first one of each country.
  const photos = useMemo(
    () => tour.map((m) => ({ key: m.name, src: m.step.images?.[0] ?? null })),
    [tour],
  );

  return (
    <section
      ref={sectionRef}
      className="relative h-full w-full overflow-hidden bg-(--on-brand)"
      aria-label={t.ariaLabel}
    >
      {/* Photo of the country being shown, darkened so the map stays readable */}
      {photos.map((ph, i) =>
        ph.src ? (
          <div
            key={ph.key}
            aria-hidden
            className="absolute inset-0 bg-cover bg-center transition-opacity duration-[1200ms] ease-in-out"
            style={{ backgroundImage: `url('${ph.src}')`, opacity: tour.length && i === active % tour.length ? 1 : 0 }}
          />
        ) : null,
      )}
      <div aria-hidden className="absolute inset-0 bg-(--on-brand)/70" />
      {mounted && (
      <svg
        viewBox={`${WIDTH * 0.05} ${-HEIGHT * 0.1} ${WIDTH} ${HEIGHT}`}
        preserveAspectRatio="xMidYMid slice"
        className="absolute inset-0 h-full w-full select-none"
      >
        <defs>
          <marker
            id={arrowId}
            viewBox="0 0 10 10"
            refX="5"
            refY="5"
            markerWidth="4"
            markerHeight="4"
          >
            <circle cx="5" cy="5" r="4" fill="#ff5a6e" />
          </marker>
          <filter id={glowId} x="-40%" y="-40%" width="180%" height="180%">
            <feGaussianBlur stdDeviation="3" result="blur" />
            <feMerge>
              <feMergeNode in="blur" />
              <feMergeNode in="SourceGraphic" />
            </feMerge>
          </filter>
          {/* 배경 광원 — 지도 중앙에서 은은하게 새어나오는 빛 */}
          <radialGradient id={bgGlowId} cx="42%" cy="38%" r="68%">
            <stop offset="0%" stopColor="rgba(150,190,255,0.18)" />
            <stop offset="48%" stopColor="rgba(110,150,225,0.06)" />
            <stop offset="100%" stopColor="rgba(10,31,68,0)" />
          </radialGradient>
          {/* 육지 그라데이션 — 지도 전체 좌표 기준(연속)이라 국가 경계 이음새가 안 생김 */}
          <linearGradient
            id={landGradId}
            gradientUnits="userSpaceOnUse"
            x1="0"
            y1={-HEIGHT * 0.1}
            x2="0"
            y2={HEIGHT * 0.9}
          >
            <stop offset="0%" stopColor="rgba(205,225,255,0.15)" />
            <stop offset="100%" stopColor="rgba(130,160,215,0.04)" />
          </linearGradient>
          {/* 육지 발광 언더레이용 부드러운 블러 */}
          <filter id={softGlowId} x="-20%" y="-20%" width="140%" height="140%">
            <feGaussianBlur stdDeviation="4" />
          </filter>
          {/* 마커 발광 */}
          <filter id={markerGlowId} x="-120%" y="-120%" width="340%" height="340%">
            <feGaussianBlur stdDeviation="2.5" result="blur" />
            <feMerge>
              <feMergeNode in="blur" />
              <feMergeNode in="SourceGraphic" />
            </feMerge>
          </filter>
          {/* 카드 부드러운 그림자 — 고급감 */}
          <filter id={cardShadowId} x="-40%" y="-40%" width="180%" height="200%">
            <feDropShadow dx="0" dy="1.5" stdDeviation="2.5" floodColor="rgba(0,0,0,0.45)" />
          </filter>
        </defs>
        <style>{`
          @keyframes flatmapDash { to { stroke-dashoffset: -8; } }
          @keyframes flatmapFlow { to { stroke-dashoffset: -19; } }
          @keyframes flatmapGlow { 0%,100% { opacity: .35; } 50% { opacity: .85; } }
          @keyframes flatmapCard { from { opacity: 0; transform: translateY(5px); } to { opacity: 1; transform: translateY(0); } }
          @keyframes flatmapPulse { 0% { r: 6; opacity: .55; } 100% { r: 16; opacity: 0; } }
        `}</style>
        {/* 배경 광원 레이어 */}
        <rect
          x={WIDTH * 0.05}
          y={-HEIGHT * 0.1}
          width={WIDTH}
          height={HEIGHT}
          fill={`url(#${bgGlowId})`}
        />
        {/* 경위도 격자 — 배경 */}
        {graticuleD && (
          <path
            d={graticuleD}
            fill="none"
            stroke="rgba(150,190,255,0.12)"
            strokeWidth={0.4}
          />
        )}
        {/* 국경·채색 없음 — 육지를 그라데이션 + 은은한 발광으로. (러·우 국경 이슈 회피) */}
        <g filter={`url(#${softGlowId})`} opacity={0.55}>
          {countries.map((c) => (
            <path key={`glow-${c.properties.name}`} d={pathGen(c) ?? ""} fill={`url(#${landGradId})`} />
          ))}
        </g>
        {countries.map((c) => (
          <path key={c.properties.name} d={pathGen(c) ?? ""} fill={`url(#${landGradId})`} />
        ))}
        {/* 상시 연결 아크 — 서울→거래국. 은은한 라인 + 흐르는 빛 점선. */}
        <g className="pointer-events-none" filter={`url(#${glowId})`}>
          {routes.map((r) => (
            <g key={`route-${r.name}`}>
              <path d={r.d} fill="none" stroke="rgba(170,200,255,0.14)" strokeWidth={0.7} strokeLinecap="round" />
              <path
                d={r.d}
                fill="none"
                stroke="rgba(205,225,255,0.7)"
                strokeWidth={1}
                strokeLinecap="round"
                strokeDasharray="1 18"
                style={{ animation: `flatmapFlow 3.4s linear infinite`, animationDelay: `${r.i * 0.3}s` }}
              />
            </g>
          ))}
        </g>
        {arcD && (
          <g className="pointer-events-none" filter={`url(#${glowId})`}>
            {/* 은은하게 맥동하는 발광 언더레이 */}
            <path
              d={arcD}
              fill="none"
              stroke="#ff5a6e"
              strokeWidth={5}
              strokeLinecap="round"
              style={{ animation: "flatmapGlow 2.6s ease-in-out infinite" }}
            />
            {/* 흐르는 점선 */}
            <path
              d={arcD}
              fill="none"
              stroke="#ff5a6e"
              strokeWidth={1.6}
              strokeLinecap="round"
              strokeDasharray="0.5 7.5"
              markerEnd={`url(#${arrowId})`}
              style={{ animation: "flatmapDash 1s linear infinite" }}
            />
          </g>
        )}
        {/* 거래국 중앙 고리 마커 — 호버/클릭 상호작용은 여기에. */}
        {markers.map((m) => {
          const isSelected = m.name === activeName;
          const color = m.isHome ? "rgba(228,140,155,0.8)" : isSelected ? "#f3c969" : "rgba(255,255,255,0.62)";
          return (
            <g
              key={m.name}
              transform={`translate(${m.x} ${m.y})`}
              className="pointer-events-none"
              filter={`url(#${markerGlowId})`}
            >
              {/* 넓은 투명 히트박스 */}
              <circle r={11} fill="transparent" />
              {/* 밖으로 퍼지는 맥동 링 */}
              <circle
                r={6}
                fill="none"
                stroke={color}
                strokeWidth={1}
                style={{ animation: "flatmapPulse 3.2s ease-out infinite" }}
              />
              <circle
                r={isSelected ? 8 : 6}
                fill="none"
                stroke={color}
                strokeWidth={1.4}
                className="transition-all"
              />
              <circle r={2} fill={color} />
            </g>
          );
        })}
      </svg>
      )}

      <div className="pointer-events-none relative h-full max-w-7xl mx-auto px-4 sm:px-6 lg:px-10 flex items-center">
        <div
          className="pointer-events-auto w-full max-w-xl"
          onPointerEnter={() => setPaused(true)}
          onPointerLeave={() => setPaused(false)}
        >
          <div className="flex items-center gap-3 mb-4">
            <div className="w-10 h-px bg-white/60" />
            <span className="text-[10px] font-bold tracking-[0.3em] text-white/70 uppercase">{t.eyebrow}</span>
          </div>

          {selected && (
            <div className="mt-6 rounded-2xl bg-black/35 backdrop-blur-[3px] border border-white/10 p-6 sm:p-7 text-white [text-shadow:0_2px_10px_rgba(0,0,0,0.5)]">
              <AnimatePresence mode="wait">
                <motion.div
                  key={activeName}
                  initial={{ opacity: 0, y: 18 }}
                  animate={{ opacity: 1, y: 0 }}
                  exit={{ opacity: 0, y: -12 }}
                  transition={{ duration: 0.55, ease: [0.2, 0.7, 0.2, 1] }}
                >
                  <div className="flex items-center gap-4">
                    <div className="w-10 h-px bg-white/80" />
                    <h4 className="text-2xl sm:text-3xl font-bold tracking-wide uppercase text-[#f3c969]">{selected.title}</h4>
                  </div>
                  {selected.desc && (
                    <p className="mt-4 text-base leading-relaxed text-white/95 text-justify line-clamp-4">{selected.desc}</p>
                  )}
                  {selected.certifications.length > 0 && (
                    <div className="mt-5 flex flex-wrap gap-2 [text-shadow:none]">
                      {selected.certifications.map((c) =>
                        c.href && c.href !== "#" ? (
                          <Link
                            key={c.title}
                            href={c.href}
                            className="inline-flex items-center rounded-md bg-(--brand) px-3 py-1.5 text-sm font-semibold text-white shadow-md transition-colors hover:bg-white hover:text-(--brand)"
                          >
                            {c.title}
                          </Link>
                        ) : (
                          <span
                            key={c.title}
                            className="inline-flex items-center rounded-md bg-(--brand) px-3 py-1.5 text-sm font-semibold text-white shadow-md"
                          >
                            {c.title}
                          </span>
                        ),
                      )}
                    </div>
                  )}
                </motion.div>
              </AnimatePresence>
            </div>
          )}
        </div>
      </div>
      {tour.length > 1 && (
        <div className="fm-nav">
            <button type="button" onClick={() => pick(active - 1)} aria-label={nav.prevSlide} className="fm-arr">
              <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth={2} strokeLinecap="round" strokeLinejoin="round" aria-hidden>
                <path d="M15 19l-7-7 7-7" />
              </svg>
            </button>
            <div className="fm-chips" role="tablist" ref={chipsRef}>
            {tour.map((m, i) => {
              const on = i === active % tour.length;
              return (
                <button
                  key={m.name}
                  type="button"
                  role="tab"
                  aria-selected={on}
                  className={on ? "on" : ""}
                  onClick={() => pick(i)}
                >
                  {shortName(locale, m.step.slug, m.step.title)}
                </button>
              );
            })}
          </div>
            <button type="button" onClick={() => pick(active + 1)} aria-label={nav.nextSlide} className="fm-arr">
              <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth={2} strokeLinecap="round" strokeLinejoin="round" aria-hidden>
                <path d="M9 5l7 7-7 7" />
              </svg>
            </button>
        </div>
      )}
    </section>
  );
}
