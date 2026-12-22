"use client";

import Link from "next/link";
import { siteText, mobileNavText, CERT_TYPE_HREF, COMING_SOON_HREF, comingSoonLabel } from "@/src/lib/siteText";
import { megaText, groupImage, testingImage, FEATURE_IMAGES, COUNTRY_IMAGES, COUNTRY_TAG, ACCR_NUMBERS, PRODUCT_CHIPS } from "@/src/lib/megaMenu";
import MobileNav from "@/components/MobileNav";
import { useState, useRef, useEffect } from "react";
import { usePathname, useRouter } from "next/navigation";
import type { Locale, LocaleCode, MenuNode } from "@/src/lib/types";
import UserMenu, { type HeaderUser } from "@/components/UserMenu";
import { buildLocalizedPath } from "@/src/lib/i18n";
import { SOCIAL_LINKS } from "@/src/lib/social";
import { openContact } from "@/components/ContactModal";

interface HeaderProps {
  menus: MenuNode[];
  locale: LocaleCode;
  enabledLocales: Locale[];
  currentUser: HeaderUser | null;
}

const DEFAULT_LOCALE: LocaleCode = "ko";

const LOGOS = ["/cerins_red.png", "/cerins_white.png"] as const;
const LOGO_SWEEP_INTERVAL_MS = 10000;

function buildLocalizedHref(target: LocaleCode, currentPathname: string, enabled: LocaleCode[]): string {
  // Strip a leading locale segment if present.
  const segments = currentPathname.split("/").filter(Boolean);
  let rest = currentPathname;
  if (segments.length > 0 && (enabled as string[]).includes(segments[0])) {
    rest = "/" + segments.slice(1).join("/");
    if (rest === "/") rest = "/";
  }
  if (rest === "") rest = "/";
  if (target === DEFAULT_LOCALE) return rest;
  if (rest === "/") return "/" + target;
  return "/" + target + rest;
}

// 인증 드롭다운: 지역별 2열. 그 외 7개 이상이면 반으로 나눠 2열, 아니면 1열.
const CERT_GROUPS: { key: "groupEaeu" | "groupAsiaEurope"; slugs: string[] }[] = [
  { key: "groupEaeu", slugs: ["russia", "kazakhstan", "uzbekistan", "turkmenistan", "ukraine"] },
  { key: "groupAsiaEurope", slugs: ["vietnam", "china", "indiacerti", "europe"] },
];

function dropdownColumns(
  children: MenuNode[],
  locale: LocaleCode,
): { caption?: string; items: MenuNode[] }[] {
  const lastSeg = (href: string) => href.split("?")[0].replace(/\/+$/, "").split("/").pop() ?? "";
  const isCert = children.length > 0 && children.every((c) => /\/certification\/[^/]+\/?$/.test(c.href));
  if (isCert) {
    const t = siteText(locale).header;
    const cols = CERT_GROUPS.map((g) => ({
      caption: t[g.key],
      items: children.filter((c) => g.slugs.includes(lastSeg(c.href))),
    }));
    const rest = children.filter((c) => !CERT_GROUPS.some((g) => g.slugs.includes(lastSeg(c.href))));
    cols[1].items.push(...rest);
    return cols.filter((c) => c.items.length > 0);
  }
  if (children.length > 6) {
    const half = Math.ceil(children.length / 2);
    return [{ items: children.slice(0, half) }, { items: children.slice(half) }];
  }
  return [{ items: children }];
}

export default function Header({ menus, locale, enabledLocales, currentUser }: HeaderProps) {
  const [openMenu, setOpenMenu] = useState<string | null>(null);
  const [hovered, setHovered] = useState<string | null>(null);
  const [langOpen, setLangOpen] = useState(false);
  const [scrolled, setScrolled] = useState(false);
  const [query, setQuery] = useState("");
  const [searchOpen, setSearchOpen] = useState(false);
  const searchInputRef = useRef<HTMLInputElement>(null);
  const headerRef = useRef<HTMLDivElement>(null);
  const rowRef = useRef<HTMLDivElement>(null);
  const pathname = usePathname();
  const router = useRouter();
  const [logoTick, setLogoTick] = useState(0);

  const enabledCodes = enabledLocales.map((l) => l.code);

  const handleSearch = (e: React.FormEvent) => {
    e.preventDefault();
    const q = query.trim();
    if (!q) return;
    router.push(buildLocalizedPath(locale, `/search?q=${encodeURIComponent(q)}`));
    setSearchOpen(false);
  };

  useEffect(() => {
    if (searchOpen) searchInputRef.current?.focus();
  }, [searchOpen]);

  useEffect(() => {
    const id = setInterval(() => {
      setLogoTick((v) => v + 1);
    }, LOGO_SWEEP_INTERVAL_MS);
    return () => clearInterval(id);
  }, []);

  const logoOutIndex = logoTick === 0 ? 0 : (logoTick - 1) % LOGOS.length;
  const logoInIndex = logoTick % LOGOS.length;

  // 메뉴가 2줄로 감기면 헤더가 높아진다. 실제 높이를 본문 상단 여백(--header-h)에 반영.
  useEffect(() => {
    // 유틸 바 + 메인 줄 전체 높이 (모바일 메뉴 펼침은 제외)
    const row = rowRef.current;
    if (!row) return;
    const bar = row.previousElementSibling as HTMLElement | null;
    const apply = () =>
      document.documentElement.style.setProperty(
        "--header-h",
        `${row.offsetHeight + (bar && bar.offsetParent !== null ? bar.offsetHeight : 0)}px`
      );
    apply();
    document.fonts?.ready.then(apply); // 웹폰트 적용 후 라벨 폭이 바뀐다
    window.addEventListener("resize", apply);
    // 창 크기 외의 변화(스크롤바 등장 등)도 잡는다
    const ro = new ResizeObserver(apply);
    ro.observe(row);
    if (bar) ro.observe(bar);
    return () => {
      window.removeEventListener("resize", apply);
      ro.disconnect();
    };
  }, [menus]);

  useEffect(() => {
    function onScroll() {
      setScrolled(window.scrollY > 8);
    }
    onScroll();
    window.addEventListener("scroll", onScroll, { passive: true });
    return () => window.removeEventListener("scroll", onScroll);
  }, []);

  useEffect(() => {
    setOpenMenu(null);
  }, [pathname]);

  useEffect(() => {
    function onKey(e: KeyboardEvent) {
      if (e.key === "Escape") setOpenMenu(null);
    }
    if (openMenu) document.addEventListener("keydown", onKey);
    return () => document.removeEventListener("keydown", onKey);
  }, [openMenu]);

  // 언어 드롭다운: 바깥 클릭/ESC로 닫기 (버튼·메뉴는 stopPropagation 하므로 여기 오면 바깥).
  useEffect(() => {
    if (!langOpen) return;
    const close = () => setLangOpen(false);
    const onKey = (e: KeyboardEvent) => e.key === "Escape" && close();
    document.addEventListener("click", close);
    document.addEventListener("keydown", onKey);
    return () => {
      document.removeEventListener("click", close);
      document.removeEventListener("keydown", onKey);
    };
  }, [langOpen]);

  const isActive = (path: string) =>
    pathname === path || pathname.startsWith(path + "/");

  const currentLocale = enabledLocales.find((l) => l.code === locale);

  return (
    <>
      <header
        ref={headerRef}
        className={`fixed top-0 left-0 right-0 z-[100] text-(--hdr-fg) hdr-3d transition-shadow duration-300 ${
          scrolled || openMenu ? "hdr-3d-raised" : ""
        }`}
      >
        {/* 헤더는 max-w 제한 없이 화면 폭을 그대로 쓴다 (메뉴가 긴 로케일의 여유 확보) */}
        <div ref={rowRef} className="relative flex items-center gap-x-3 lg:gap-x-4 xl:gap-x-6 px-4 sm:px-6 min-h-20">
            {/* 로고 — 항상 맨 앞. 폭 경쟁에서 밀리지 않도록 shrink-0 */}
            <Link
              href={locale === DEFAULT_LOCALE ? "/" : `/${locale}`}
              className="flex items-center shrink-0"
              onClick={() => setOpenMenu(null)}
            >
              {/* 어두운 모드: 투명 배경 로고 */}
              {/* eslint-disable-next-line @next/next/no-img-element */}
              <img src="/cerins_logo.png" alt="CERINS" className="logo-dark h-14 w-[140px] object-contain object-left" />
              <div className="logo-light relative h-14 w-[140px] overflow-hidden">
                {/* eslint-disable-next-line @next/next/no-img-element */}
                <img
                  src={LOGOS[logoInIndex]}
                  alt="CERINS"
                  className="absolute inset-0 h-14 w-auto object-contain object-left"
                />
                {/* eslint-disable-next-line @next/next/no-img-element */}
                <img
                  key={logoTick}
                  src={LOGOS[logoOutIndex]}
                  alt="CERINS"
                  className={`absolute inset-0 h-14 w-auto object-contain object-left ${
                    logoTick > 0 ? "animate-logo-veil" : ""
                  }`}
                  style={{
                    WebkitMaskImage:
                      "linear-gradient(115deg, #000 0%, #000 42%, transparent 56%, transparent 100%)",
                    maskImage:
                      "linear-gradient(115deg, #000 0%, #000 42%, transparent 56%, transparent 100%)",
                    WebkitMaskSize: "300% 100%",
                    maskSize: "300% 100%",
                    WebkitMaskRepeat: "no-repeat",
                    maskRepeat: "no-repeat",
                    WebkitMaskPosition: "0% 0%",
                    maskPosition: "0% 0%",
                  }}
                />
              </div>
            </Link>

            {/* 데스크톱 네비 — 로고/유틸이 자리를 먼저 차지하고, 남은 폭에서 메뉴가 스스로 감긴다 */}
            {/* 0210: 1024–1279px chữ 15px, khoảng đệm hẹp hơn → menu VI một hàng từ ~1080px (trước rớt "Liên Hệ" xuống hàng 2 dưới ~1150px); từ 1280px giữ như cũ */}
            <nav
              className="hidden lg:flex flex-1 min-w-0 justify-center py-2"
              onMouseLeave={() => setHovered(null)}
            >
              {/* 최대 2줄(아이템 56px × 2)까지만 노출하고 넘치는 줄은 잘라낸다.
                  드롭다운이 열렸을 때는 패널이 같이 잘리므로 클리핑을 잠시 푼다. */}
              <div
                className={`flex flex-wrap items-center justify-center gap-x-1 max-h-28 ${
                  openMenu ? "" : "overflow-hidden"
                }`}
              >
              {menus.map((item) => {
                const isOpen = openMenu === item.label;
                const active = isActive(item.href);
                // Màu đỏ: rê chuột > menu đang mở > trang hiện tại → chỉ một mục đỏ.
                // Khi menu con đang mở, mục của trang hiện tại tạm về màu thường.
                const filled = hovered ? hovered === item.label : openMenu ? isOpen : active;

                if (item.children.length === 0 && /\/contact\/?$/.test(item.href)) {
                  // "Liên Hệ": nút đỏ mở popup liên hệ
                  return (
                    <div key={item.id} className="flex items-center pl-2">
                      <button
                        type="button"
                        onClick={() => {
                          setOpenMenu(null);
                          openContact();
                        }}
                        className="whitespace-nowrap rounded-md bg-(--brand) px-3.5 xl:px-[18px] py-2 text-[15px] font-semibold text-white transition-opacity hover:opacity-90"
                      >
                        {item.label}
                      </button>
                    </div>
                  );
                }

                if (item.children.length === 0) {
                  return (
                    <div key={item.id} className="flex items-center">
                      <Link
                        href={item.href}
                        onMouseEnter={() => setHovered(item.label)}
                        className={`flex items-center whitespace-nowrap px-1 xl:px-2.5 2xl:px-3.5 py-4 text-[15px] xl:text-[16px] font-medium transition-colors duration-200 ${
                          filled ? "text-(--brand)" : "text-(--hdr-fg)"
                        }`}
                        onClick={() => setOpenMenu(null)}
                      >
                        {item.label}
                      </Link>
                    </div>
                  );
                }

                return (
                  <div key={item.id} className="relative flex items-center">
                    <button
                      type="button"
                      aria-expanded={isOpen}
                      onClick={() => setOpenMenu(isOpen ? null : item.label)}
                      onMouseEnter={() => {
                        setHovered(item.label);
                        if (openMenu) setOpenMenu(item.label);
                      }}
                      className={`flex items-center gap-1.5 whitespace-nowrap px-1 xl:px-2.5 2xl:px-3.5 py-4 text-[15px] xl:text-[16px] font-medium transition-colors duration-200 ${
                        filled ? "text-(--brand)" : "text-(--hdr-fg)"
                      }`}
                    >
                      {item.label}
                      <svg
                        className={`h-3.5 w-3.5 opacity-70 transition-transform duration-200 ${isOpen ? "rotate-180" : ""}`}
                        fill="none"
                        viewBox="0 0 24 24"
                        stroke="currentColor"
                        aria-hidden
                      >
                        <path strokeLinecap="round" strokeLinejoin="round" strokeWidth={2.4} d="M6 9l6 6 6-6" />
                      </svg>
                    </button>

                    {/* 드롭다운 — 세로 목록. 항목이 많으면 2열(인증은 지역별 그룹). */}
                    {isOpen && item.children.some((c) => c.children.length > 0) && (
                      <MegaPanel item={item} locale={locale} onNavigate={() => setOpenMenu(null)} />
                    )}
                    {isOpen && isTilePanel(item) && (
                      <TestingPanel item={item} locale={locale} onNavigate={() => setOpenMenu(null)} />
                    )}
                    {isOpen && !isTilePanel(item) && !item.children.some((c) => c.children.length > 0) && (
                      <div className="absolute top-full left-0 z-[110] mt-2 w-max min-w-[240px] overflow-hidden rounded-xl border border-[rgba(10,31,68,0.10)] bg-(--dd-bg) text-(--dd-fg) py-2 shadow-[0_16px_40px_rgba(10,31,68,0.14)] animate-[ddIn_.22s_cubic-bezier(.2,.7,.2,1)_both]">
                        {/* 상단 브랜드 액센트 */}
                        <span className="pointer-events-none absolute inset-x-0 top-0 z-10 h-0.5 bg-gradient-to-r from-(--brand) via-[#d6325a] to-(--brand)" />
                        {(() => {
                          const cols = dropdownColumns(item.children, locale);
                          let n = 0;
                          return (
                            <div className={cols.length > 1 ? "grid grid-cols-[repeat(2,max-content)] gap-x-2" : ""}>
                              {cols.map((col, coli) => (
                                <div key={coli} className="flex min-w-[200px] flex-col">
                                  {col.caption && (
                                    <span className="px-5 pt-2 pb-1 text-[11px] font-semibold opacity-50">
                                      {col.caption}
                                    </span>
                                  )}
                                  {col.items.map((child) => (
                                    <MenuLink
                                      key={child.id}
                                      href={child.href}
                                      onClick={() => setOpenMenu(null)}
                                      style={{ animation: `ddItemIn .3s cubic-bezier(.2,.7,.2,1) ${0.04 + n++ * 0.03}s both` }}
                                      className="whitespace-nowrap border-l-2 border-transparent px-5 py-2.5 text-sm font-medium text-(--dd-fg) transition-colors duration-200 hover:border-(--brand) hover:bg-(--dd-hover) hover:text-(--brand)"
                                    >
                                      {child.label}
                                      {COMING_SOON_HREF.test(child.href) && <span className="soon-tag">{comingSoonLabel(locale)}</span>}
                                    </MenuLink>
                                  ))}
                                </div>
                              ))}
                            </div>
                          );
                        })()}
                      </div>
                    )}
                  </div>
                );
              })}
              </div>
            </nav>

            {/* 검색 — 아이콘을 누르면 입력창이 펼쳐진다 */}
            <div className="hidden lg:flex items-center shrink-0">
              {searchOpen ? (
                <form
                  onSubmit={handleSearch}
                  className="flex items-center w-56 rounded-full border border-(--hdr-border) bg-[rgba(10,31,68,.05)] focus-within:border-(--brand)"
                >
                  <input
                    ref={searchInputRef}
                    type="search"
                    value={query}
                    onChange={(e) => setQuery(e.target.value)}
                    onBlur={() => !query.trim() && setSearchOpen(false)}
                    onKeyDown={(e) => e.key === "Escape" && setSearchOpen(false)}
                    placeholder={siteText(locale).header.searchPlaceholder}
                    aria-label={siteText(locale).header.searchLabel}
                    className="flex-1 min-w-0 bg-transparent pl-4 pr-1 py-1.5 text-sm text-(--hdr-fg) placeholder:opacity-60 focus:outline-none"
                  />
                  <button
                    type="submit"
                    aria-label={siteText(locale).header.searchLabel}
                    className="w-8 h-8 flex items-center justify-center rounded-full hover:text-(--brand)"
                  >
                    <svg className="w-4 h-4" fill="none" viewBox="0 0 24 24" stroke="currentColor">
                      <path strokeLinecap="round" strokeLinejoin="round" strokeWidth={2.2} d="M21 21l-4.35-4.35M17 11a6 6 0 11-12 0 6 6 0 0112 0z" />
                    </svg>
                  </button>
                </form>
              ) : (
                <button
                  type="button"
                  onClick={() => setSearchOpen(true)}
                  aria-label={siteText(locale).header.searchLabel}
                  title={siteText(locale).header.searchLabel}
                  className="w-10 h-10 flex items-center justify-center rounded-full border border-(--hdr-border) hover:text-(--brand) hover:border-(--brand) transition-colors"
                >
                  <svg className="w-[18px] h-[18px]" fill="none" viewBox="0 0 24 24" stroke="currentColor">
                    <path strokeLinecap="round" strokeLinejoin="round" strokeWidth={2.2} d="M21 21l-4.35-4.35M17 11a6 6 0 11-12 0 6 6 0 0112 0z" />
                  </svg>
                </button>
              )}
            </div>

            {/* Điện thoại, máy tính bảng: ô tìm kiếm lớn giữa logo và nút ngôn ngữ */}
            <form onSubmit={handleSearch} className="mn-search lg:hidden" role="search">
              <svg className="w-[18px] h-[18px] shrink-0 opacity-60" fill="none" viewBox="0 0 24 24" stroke="currentColor" aria-hidden>
                <path strokeLinecap="round" strokeLinejoin="round" strokeWidth={2.2} d="M21 21l-4.35-4.35M17 11a6 6 0 11-12 0 6 6 0 0112 0z" />
              </svg>
              <input
                type="search"
                value={query}
                onChange={(e) => setQuery(e.target.value)}
                placeholder={mobileNavText(locale).search}
                aria-label={siteText(locale).header.searchLabel}
              />
            </form>

            {/* Tài khoản + ngôn ngữ. Điện thoại, máy tính bảng: chỉ nút ngôn ngữ ở góc phải (tài khoản nằm trong bảng menu dưới). */}
            <div className="flex items-center gap-3 shrink-0 text-sm">
              {currentUser && <span className="hidden lg:contents"><UserMenu user={currentUser} locale={locale} /></span>}
            <div className="relative">
              <button
                type="button"
                onClick={(e) => {
                  e.stopPropagation();
                  setLangOpen((v) => !v);
                }}
                className="mn-lang flex items-center gap-1.5 font-bold hover:text-(--ub-hover) transition-colors"
              >
                <svg className="w-3.5 h-3.5" fill="none" viewBox="0 0 24 24" stroke="currentColor" aria-hidden>
                  <path strokeLinecap="round" strokeLinejoin="round" strokeWidth={2} d="M21 12a9 9 0 11-18 0 9 9 0 0118 0zM3.6 9h16.8M3.6 15h16.8M12 3a15 15 0 010 18M12 3a15 15 0 000 18" />
                </svg>
                {currentLocale?.code.toUpperCase() ?? locale.toUpperCase()}
                <svg className="w-3 h-3 opacity-60" fill="none" viewBox="0 0 24 24" stroke="currentColor" aria-hidden>
                  <path strokeLinecap="round" strokeLinejoin="round" strokeWidth={2} d="M19 9l-7 7-7-7" />
                </svg>
              </button>
              {langOpen && (
                <div
                  className="absolute right-0 mt-2 w-40 bg-(--dd-bg) text-(--dd-fg) border border-[rgba(10,31,68,0.10)] rounded-lg shadow-xl py-1"
                  style={{ zIndex: 200 }}
                  onClick={(e) => e.stopPropagation()}
                >
                  {enabledLocales.map((l) => {
                    const href = buildLocalizedHref(l.code, pathname, enabledCodes);
                    const isCurrent = l.code === locale;
                    return (
                      <Link
                        key={l.code}
                        href={href}
                        onClick={() => setLangOpen(false)}
                        className={`block w-full text-left px-4 py-2 text-sm ${
                          isCurrent ? "font-semibold text-(--brand)" : "hover:bg-(--dd-hover)"
                        }`}
                      >
                        {l.native_name}
                      </Link>
                    );
                  })}
                </div>
              )}
            </div>
            </div>

          </div>

      </header>

      <MobileNav menus={menus} locale={locale} homeHref={locale === DEFAULT_LOCALE ? "/" : `/${locale}`} currentUser={currentUser} />

      {/* 드롭다운 바깥 클릭 시 닫기 (투명) */}
      {openMenu && (
        <div
          onClick={() => setOpenMenu(null)}
          aria-hidden
          className="fixed inset-0 z-[90]"
        />
      )}

      <style>{`
        @keyframes ddIn {
          from { opacity: 0; transform: translateY(-8px) scale(0.985); }
          to   { opacity: 1; transform: translateY(0) scale(1); }
        }
        @keyframes ddItemIn {
          from { opacity: 0; transform: translateY(-6px); }
          to   { opacity: 1; transform: translateY(0); }
        }
        @keyframes logoVeil {
          from {
            -webkit-mask-position: 0% 0%;
            mask-position: 0% 0%;
          }
          to {
            -webkit-mask-position: 100% 0%;
            mask-position: 100% 0%;
          }
        }
        .animate-logo-veil {
          animation: logoVeil 2600ms ease-in-out forwards;
        }
        /* Thanh menu phẳng: nền trắng 100% (khớp nền logo), viền mảnh phía dưới */
        .hdr-3d {
          background: var(--hdr-bg);
          border-bottom: 1px solid var(--hdr-border);
        }
      `}</style>
    </>
  );
}

// 0197: real = logo màu thật (public/social/*.png) thay biểu tượng nét – dùng ở chân trang.
export function SocialIcons({ className = "", real = false }: { className?: string; real?: boolean }) {
  const links = SOCIAL_LINKS.filter((l) => l.href);
  if (links.length === 0) return null;
  return (
    <div className={`flex items-center gap-4 ${className}`}>
      {links.map((l) => (
        <a
          key={l.key}
          href={l.href}
          target="_blank"
          rel="noopener noreferrer"
          aria-label={l.label}
          title={l.label}
          className="opacity-80 hover:opacity-100 hover:text-(--brand) transition-colors"
        >
          {real && (l.key === "facebook" || l.key === "linkedin") ? (
            // eslint-disable-next-line @next/next/no-img-element
            <img src={`/social/${l.key}.png`} alt="" width={36} height={36} />
          ) : (
          <svg className="w-4 h-4" viewBox="0 0 24 24" fill="currentColor" aria-hidden>
            {l.key === "facebook" && <path d="M13.5 22v-8h2.7l.4-3.2h-3.1V8.8c0-.9.3-1.5 1.6-1.5h1.7V4.4c-.3 0-1.3-.1-2.5-.1-2.4 0-4.1 1.5-4.1 4.2v2.3H7.5V14h2.7v8h3.3z" />}
            {l.key === "linkedin" && <path d="M4.98 3.5a2.5 2.5 0 11-.02 5 2.5 2.5 0 01.02-5zM3 9h4v12H3zM9 9h3.8v1.7h.1c.5-1 1.8-2 3.8-2 4 0 4.8 2.6 4.8 6V21h-4v-5.6c0-1.3 0-3-1.9-3s-2.2 1.5-2.2 2.9V21H9z" />}
            {l.key === "youtube" && <path d="M23 7.2a3 3 0 00-2.1-2.1C19 4.6 12 4.6 12 4.6s-7 0-8.9.5A3 3 0 001 7.2 31 31 0 00.5 12a31 31 0 00.5 4.8 3 3 0 002.1 2.1c1.9.5 8.9.5 8.9.5s7 0 8.9-.5a3 3 0 002.1-2.1 31 31 0 00.5-4.8 31 31 0 00-.5-4.8zM9.8 15.1V8.9l5.4 3.1-5.4 3.1z" />}
          </svg>
          )}
        </a>
      ))}
    </div>
  );
}

// 메가 메뉴: 하위 메뉴가 그룹(손자 메뉴 보유)일 때 그룹마다 1열 — 빨간 제목 · 한 줄 설명 · 항목 · "모두 보기".
// 손자가 없는 하위 메뉴(예: NDT)는 제목 + 설명 + "자세히 보기" 만 있는 열이 된다.
function MegaPanel({ item, locale, onNavigate }: { item: MenuNode; locale: LocaleCode; onNavigate: () => void }) {
  const cols = item.children;
  // Menu Chứng Nhận: tách nhóm "Theo Khu Vực" (CIS, Châu Âu, Châu Á) và "Theo Loại Dịch Vụ" (Chứng Nhận Sản Phẩm, Hệ Thống Quản Lý).
  const types = cols.filter((g) => CERT_TYPE_HREF.test(g.href));
  const regions = cols.filter((g) => !types.includes(g));
  const nt = mobileNavText(locale);
  const column = (g: MenuNode) => (
    <div key={g.id} className="flex min-w-0 flex-col">
      <MenuLink href={g.href} onClick={onNavigate} className="text-[14px] font-bold text-(--brand) hover:underline">
        {g.label}
      </MenuLink>
      {g.description && <p className="mt-1 mb-2 text-[12px] leading-snug opacity-60">{g.description}</p>}
      <div className="mt-1 flex flex-col">
        {g.children.map((c) => (
          <MenuLink
            key={c.id}
            href={c.href}
            onClick={onNavigate}
            className="border-l-2 border-transparent py-1.5 pl-2 text-sm font-medium text-(--dd-fg) transition-colors hover:border-(--brand) hover:text-(--brand)"
          >
            {c.label}
          </MenuLink>
        ))}
      </div>
    </div>
  );
  const grid = (gs: MenuNode[]) => (
    <div className="grid gap-6" style={{ gridTemplateColumns: `repeat(${gs.length}, minmax(0, 1fr))` }}>
      {gs.map(column)}
    </div>
  );
  const split = types.length > 0 && regions.length > 0;
  if (split) return <CertPanel regions={regions} types={types} item={item} locale={locale} nt={nt} onNavigate={onNavigate} />;
  if (/\/inspection\/?$/.test(item.href)) return <InspectionPanel item={item} locale={locale} onNavigate={onNavigate} />;
  return (
    <div
      className="absolute top-full left-1/2 -translate-x-1/2 z-[110] mt-2 overflow-hidden rounded-xl border border-[rgba(10,31,68,0.10)] bg-(--dd-bg) text-(--dd-fg) shadow-[0_16px_40px_rgba(10,31,68,0.14)] animate-[ddIn_.22s_cubic-bezier(.2,.7,.2,1)_both]"
      style={{ width: `min(${cols.length * 250 + 32}px, calc(100vw - 32px))` }}
    >
      <span className="pointer-events-none absolute inset-x-0 top-0 z-10 h-0.5 bg-gradient-to-r from-(--brand) via-[#d6325a] to-(--brand)" />
      <div className="p-5">{grid(cols)}</div>
    </div>
  );
}

// 0168: menu Thử Nghiệm – ô nổi bật (ISO/IEC 17025) + mỗi mục một ô ảnh lớn.
// 0168/0169: menu có ô ảnh – Thử Nghiệm (ô nổi bật = trang /testing) và Đào Tạo Và Dịch Vụ (ô nổi bật = trang /training).
function isTilePanel(item: MenuNode): boolean {
  return /\/testing\/?$/.test(item.href) || item.children.some((c) => /\/training\/?$/.test(c.href));
}

function TestingPanel({ item, locale, onNavigate }: { item: MenuNode; locale: LocaleCode; onNavigate: () => void }) {
  const t = megaText(locale);
  const training = item.children.find((c) => /\/training\/?$/.test(c.href));
  const feat = training
    ? { href: training.href, img: FEATURE_IMAGES.training, title: t.trainTitle, desc: t.trainDesc, btn: t.trainBtn }
    : { href: item.href, img: FEATURE_IMAGES.testing, title: t.testTitle, desc: t.testDesc, btn: t.testBtn };
  return (
    <div className="mx">
      <div className="mx-in">
        <MenuLink href={feat.href} onClick={onNavigate} className="mx-feat" style={{ backgroundImage: `url('${feat.img}')` }}>
          <span className="mx-k">{item.label}</span>
          <span className="mx-t">{feat.title}</span>
          <span className="mx-d">{feat.desc}</span>
          <span className="mx-b">{feat.btn} →</span>
        </MenuLink>
        <div className="mx-tiles" style={{ gridTemplateColumns: `repeat(${item.children.length}, minmax(0, 1fr))` }}>
          {item.children.map((c) => {
            const img = testingImage(c.href);
            return (
              <MenuLink key={c.id} href={c.href} onClick={onNavigate} className="mx-tile" style={img ? { backgroundImage: `url('${img}')` } : undefined}>
                <b>{c.label}</b>
                {c.description && <span>{c.description}</span>}
              </MenuLink>
            );
          })}
        </div>
      </div>
    </div>
  );
}

// 0166 (kiểu A): menu Giám Định – ô ảnh nổi bật bên trái + mỗi nhóm một cột có ảnh đầu cột.
function InspectionPanel({ item, locale, onNavigate }: { item: MenuNode; locale: LocaleCode; onNavigate: () => void }) {
  const t = megaText(locale);
  return (
    <div className="mx">
      <div className="mx-in">
        <MenuLink href={item.href} onClick={onNavigate} className="mx-feat" style={{ backgroundImage: `url('${FEATURE_IMAGES.inspection}')` }}>
          <span className="mx-k">{item.label}</span>
          <span className="mx-t">{t.inspTitle}</span>
          <span className="mx-d">{t.inspDesc}</span>
          <span className="mx-b">{t.inspBtn} →</span>
        </MenuLink>
        <div className="mx-cols" style={{ gridTemplateColumns: `repeat(${item.children.length}, minmax(0, 1fr))` }}>
          {item.children.map((g) => {
            const img = groupImage(g.href);
            const groupPath = g.href.split("#")[0].replace(/\/+$/, "");
            return (
              <div key={g.id} className="mx-g">
                <MenuLink href={g.href} onClick={onNavigate} className="mx-ph" style={img ? { backgroundImage: `url('${img}')` } : undefined}>
                  <b>{g.label}</b>
                </MenuLink>
                <div className="mx-list">
                  {g.children.map((c) => {
                    const more = c.href.replace(/\/+$/, "") === groupPath && !c.href.includes("#");
                    return (
                      <MenuLink key={c.id} href={c.href} onClick={onNavigate} className={more ? "mx-i mx-more" : "mx-i"}>
                        {more ? c.label.replace(/\s*→\s*$/, "") : c.label}
                      </MenuLink>
                    );
                  })}
                </div>
              </div>
            );
          })}
        </div>
      </div>
    </div>
  );
}

// Menu Chứng Nhận: 2 khối. Trái (nền trắng) = Chứng Nhận Sản Phẩm, liệt kê thẳng các nước (bỏ nhóm khu vực);
// phải (nền xanh đậm) = Hệ Thống Quản Lý (ISO). Không có đường kẻ đỏ ở đầu khung.
export function certMenuParts(regions: MenuNode[], types: MenuNode[]) {
  const product = types.find((g) => /product-certification/.test(g.href)) ?? null;
  const systems = types.find((g) => g !== product) ?? null;
  const countries = regions.flatMap((g) => (g.children.length ? g.children : [g]));
  const isos = (systems?.children ?? []).map((c) => {
    const [code, ...rest] = c.label.split(" – ");
    return { id: c.id, href: c.href, code, name: rest.join(" – ") };
  });
  return { product, systems, countries, isos };
}

// 0166 (kiểu C): menu Chứng Nhận – ô nổi bật (số công nhận) + ô ảnh từng nước có nhãn + hàng Chứng Nhận Sản Phẩm.
function CertPanel({
  regions,
  types,
  item,
  locale,
  nt,
  onNavigate,
}: {
  regions: MenuNode[];
  types: MenuNode[];
  item: MenuNode;
  locale: LocaleCode;
  nt: ReturnType<typeof mobileNavText>;
  onNavigate: () => void;
}) {
  const { product, countries } = certMenuParts(regions, types);
  const t = megaText(locale);
  const slugOf = (href: string) => href.split(/[?#]/)[0].replace(/\/+$/, "").split("/").pop() ?? "";
  return (
    <div className="mx">
      <div className="mx-in">
        <MenuLink href={item.href} onClick={onNavigate} className="mx-feat mx-feat-c" style={{ backgroundImage: `url('${FEATURE_IMAGES.certification}')` }}>
          <span className="mx-k">{item.label}</span>
          <span className="mx-t">{t.certTitle}</span>
          <span className="mx-acc">
            {ACCR_NUMBERS.map((n) => (
              <span key={n}>{n}</span>
            ))}
          </span>
          <span className="mx-b">{t.certBtn} →</span>
        </MenuLink>
        <div>
          <div className="mx-cty">
            {countries.map((c) => {
              const slug = slugOf(c.href);
              const img = COUNTRY_IMAGES[slug];
              const tag = COUNTRY_TAG[slug];
              return (
                <MenuLink key={c.id} href={c.href} onClick={onNavigate} className="mx-c" style={img ? { backgroundImage: `url('${img}')` } : undefined}>
                  <b>{c.label}</b>
                  {tag && <em className={`mx-tag mx-tag-${tag.kind}`}>{t.tags[tag.key]}</em>}
                </MenuLink>
              );
            })}
          </div>
          {product && (
            <div className="mx-chips">
              <MenuLink href={product.href} onClick={onNavigate} className="mx-chips-l">
                {product.label}
              </MenuLink>
              {PRODUCT_CHIPS.map((p) => (
                <MenuLink key={p.id} href={`${product.href.split("#")[0]}#${p.id}`} onClick={onNavigate} className="mx-chip">
                  {p.code}
                </MenuLink>
              ))}
              <MenuLink href={product.href} onClick={onNavigate} className="mx-chip-all">
                {nt.viewAll} ›
              </MenuLink>
            </div>
          )}
        </div>
      </div>
    </div>
  );
}

/** Mục menu chưa có trang (href "#…") → hiện chữ mờ, không bấm được. */
function MenuLink({
  href,
  className,
  children,
  ...rest
}: React.ComponentProps<typeof Link> & { href: string }) {
  if (!href || href.startsWith("#")) {
    return (
      <span aria-disabled="true" className={`${className ?? ""} cursor-default opacity-45 pointer-events-none`}>
        {children}
      </span>
    );
  }
  return (
    <Link href={href} className={className} {...rest}>
      {children}
    </Link>
  );
}
