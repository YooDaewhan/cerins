"use client";

import Link from "next/link";
import { siteText } from "@/src/lib/siteText";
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
  const [mobileOpen, setMobileOpen] = useState(false);
  const [mobileExpanded, setMobileExpanded] = useState<string | null>(null);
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
    setMobileOpen(false);
    setMobileExpanded(null);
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
        className={`fixed top-0 left-0 right-0 z-[100] bg-(--hdr-bg) text-(--hdr-fg) transition-shadow duration-300 ${
          scrolled || openMenu ? "shadow-[0_2px_20px_rgba(10,31,68,0.12)]" : ""
        } border-b border-(--hdr-border)`}
      >
        {/* ── 유틸 바 (데스크톱): 왼쪽 연락처 · 가운데 SNS · 오른쪽 (로그인 사용자) 계정 · 언어 ── */}
        <div className="relative hidden lg:flex items-center gap-4 h-10 px-4 sm:px-6 bg-(--ub-bg) text-(--ub-fg) text-xs">
          <div className="flex items-center gap-5 mr-auto">
            <a
              href={`tel:${siteText(locale).header.contactPhone.replace(/\s/g, "")}`}
              className="flex items-center gap-1.5 hover:text-(--ub-hover) transition-colors"
            >
              <svg className="w-3.5 h-3.5 text-(--ub-icon)" fill="currentColor" viewBox="0 0 24 24" aria-hidden>
                <path d="M6.6 10.8a15.1 15.1 0 006.6 6.6l2.2-2.2a1 1 0 011-.25 11.4 11.4 0 003.6.57 1 1 0 011 1V20a1 1 0 01-1 1A17 17 0 013 4a1 1 0 011-1h3.5a1 1 0 011 1c0 1.25.2 2.45.57 3.57a1 1 0 01-.25 1z" />
              </svg>
              {siteText(locale).header.contactPhone}
            </a>
            <a
              href={`mailto:${siteText(locale).header.contactEmail}`}
              className="flex items-center gap-1.5 hover:text-(--ub-hover) transition-colors"
            >
              <svg className="w-3.5 h-3.5 text-(--ub-icon)" fill="currentColor" viewBox="0 0 24 24" aria-hidden>
                <path d="M20 4H4a2 2 0 00-2 2v12a2 2 0 002 2h16a2 2 0 002-2V6a2 2 0 00-2-2zm0 4l-8 5-8-5V6l8 5 8-5z" />
              </svg>
              {siteText(locale).header.contactEmail}
            </a>
          </div>
          {/* 가운데: 공식 SNS (링크가 있는 것만) */}
          <SocialIcons className="absolute left-1/2 -translate-x-1/2" />
          {/* 로그인한 사용자만 계정 메뉴 표시 (로그인 링크는 푸터로 이동) */}
          {currentUser && (
            <>
              <UserMenu user={currentUser} locale={locale} />
              <span className="w-px h-3.5 bg-current opacity-25" aria-hidden />
            </>
          )}
          <div className="relative">
            <button
              type="button"
              onClick={(e) => {
                e.stopPropagation();
                setLangOpen((v) => !v);
              }}
              className="flex items-center gap-1.5 font-bold hover:text-(--ub-hover) transition-colors"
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
                className="absolute right-0 mt-2 w-40 bg-(--dd-bg) text-(--dd-fg) border border-(--hdr-border) rounded-lg shadow-xl py-1"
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

        {/* 헤더는 max-w 제한 없이 화면 폭을 그대로 쓴다 (메뉴가 긴 로케일의 여유 확보) */}
        <div ref={rowRef} className="relative flex items-center gap-x-6 px-4 sm:px-6 min-h-20">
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
              {menus.map((item, idx) => {
                const isOpen = openMenu === item.label;
                const active = isActive(item.href);
                // 채움 우선순위: 호버 > 열린 드롭다운 > 현재 페이지 → 배경은 항상 한 개.
                // 드롭다운이 열려 있으면 현재 페이지 채움을 잠시 감춘다 (배경 두 개로 보인다는 컴플레인).
                const filled = hovered ? hovered === item.label : openMenu ? isOpen : active;
                const divider = idx > 0 ? (
                  <span key={`divider-${item.id}`} className="w-px h-5 bg-current opacity-30" aria-hidden />
                ) : null;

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
                        className="whitespace-nowrap rounded-md bg-(--brand) px-4 py-2 text-[14px] font-bold uppercase tracking-wide text-white hover:opacity-90"
                      >
                        {item.label}
                      </button>
                    </div>
                  );
                }

                if (item.children.length === 0) {
                  return (
                    <div key={item.id} className="flex items-center">
                      {divider}
                      <Link
                        href={item.href}
                        onMouseEnter={() => setHovered(item.label)}
                        className={`group relative flex items-center overflow-hidden whitespace-nowrap px-3.5 py-4 text-[15px] font-bold tracking-wide uppercase transition-colors duration-300 ${
                          filled ? "text-white" : "text-(--hdr-fg)"
                        }`}
                        onClick={() => setOpenMenu(null)}
                      >
                        {/* 왼쪽에서 오른쪽으로 채워지는 배경 */}
                        <span
                          className={`pointer-events-none absolute inset-0 bg-(--menu-fill) origin-left transition-transform duration-300 ease-out ${
                            filled ? "scale-x-100" : "scale-x-0"
                          }`}
                        />
                        <span className="relative z-10">{item.label}</span>
                        {/* 활성 상태 흰색 밑줄 */}
                        <span
                          className={`pointer-events-none absolute left-3 right-3 bottom-3 z-10 h-0.5 bg-white origin-left transition-transform duration-300 ${
                            active ? "scale-x-100" : "scale-x-0"
                          }`}
                        />
                      </Link>
                    </div>
                  );
                }

                return (
                  <div key={item.id} className="relative flex items-center">
                    {divider}
                    <button
                      type="button"
                      aria-expanded={isOpen}
                      onClick={() => setOpenMenu(isOpen ? null : item.label)}
                      onMouseEnter={() => {
                        setHovered(item.label);
                        if (openMenu) setOpenMenu(item.label);
                      }}
                      className={`group relative flex items-center overflow-hidden whitespace-nowrap px-3.5 py-4 text-[15px] font-bold tracking-wide uppercase transition-colors duration-300 ${
                        filled ? "text-white" : "text-(--hdr-fg)"
                      }`}
                    >
                      {/* 왼쪽에서 오른쪽으로 채워지는 배경 */}
                      <span
                        className={`pointer-events-none absolute inset-0 bg-(--menu-fill) origin-left transition-transform duration-300 ease-out ${
                          filled ? "scale-x-100" : "scale-x-0"
                        }`}
                      />
                      <span className="relative z-10">{item.label}</span>
                      {/* 활성 상태 흰색 밑줄 */}
                      <span
                        className={`pointer-events-none absolute left-3 right-3 bottom-3 z-10 h-0.5 bg-white origin-left transition-transform duration-300 ${
                          isOpen || active ? "scale-x-100" : "scale-x-0"
                        }`}
                      />
                    </button>

                    {/* 드롭다운 — 세로 목록. 항목이 많으면 2열(인증은 지역별 그룹). */}
                    {isOpen && item.children.some((c) => c.children.length > 0) && (
                      <MegaPanel item={item} locale={locale} onNavigate={() => setOpenMenu(null)} />
                    )}
                    {isOpen && !item.children.some((c) => c.children.length > 0) && (
                      <div className="absolute top-full left-0 z-[110] mt-2 w-max min-w-[240px] overflow-hidden rounded-xl border border-(--hdr-border) bg-(--dd-bg) py-2 shadow-[0_16px_40px_rgba(10,31,68,0.14)] animate-[ddIn_.22s_cubic-bezier(.2,.7,.2,1)_both]">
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
                  className="flex items-center w-56 rounded-full border border-(--hdr-border) bg-(--ub-bg) focus-within:border-(--brand)"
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

            {/* 모바일 햄버거 */}
            <button
              type="button"
              className="lg:hidden ml-auto relative w-9 h-9 flex items-center justify-center hover:text-(--brand) transition-colors"
              aria-label={siteText(locale).header.toggleMenu}
              onClick={() => setMobileOpen((v) => !v)}
            >
              <span className={`absolute block h-0.5 w-5 bg-current transition-all duration-300 ${mobileOpen ? "rotate-45 translate-y-0" : "-translate-y-1.5"}`} />
              <span className={`absolute block h-0.5 w-5 bg-current transition-all duration-300 ${mobileOpen ? "opacity-0" : "opacity-100"}`} />
              <span className={`absolute block h-0.5 w-5 bg-current transition-all duration-300 ${mobileOpen ? "-rotate-45 translate-y-0" : "translate-y-1.5"}`} />
            </button>
          </div>

        {/* ── 모바일 메뉴 ── */}
        <div className={`lg:hidden overflow-hidden transition-all duration-300 ${mobileOpen ? "max-h-[80vh]" : "max-h-0"}`}>
          <div className="border-t border-(--hdr-border) bg-(--hdr-bg) shadow-xl overflow-y-auto max-h-[80vh]">
            {menus.map((item) => (
              <div key={item.id} className="border-b border-(--hdr-border)">
                <div className="flex items-center">
                  {item.children.length > 0 ? (
                    <button
                      type="button"
                      className={`flex-1 text-left px-5 py-4 text-sm font-bold uppercase tracking-wider transition-colors ${
                        mobileExpanded === item.label ? "text-(--brand)" : "text-(--brand)"
                      }`}
                      onClick={() => setMobileExpanded((v) => (v === item.label ? null : item.label))}
                    >
                      {item.label}
                    </button>
                  ) : /\/contact\/?$/.test(item.href) ? (
                    <button
                      type="button"
                      className="flex-1 text-left px-5 py-4 text-sm font-bold uppercase tracking-wider text-(--brand)"
                      onClick={() => {
                        setMobileOpen(false);
                        openContact();
                      }}
                    >
                      {item.label}
                    </button>
                  ) : (
                    <Link
                      href={item.href}
                      className={`flex-1 px-5 py-4 text-sm font-bold uppercase tracking-wider transition-colors ${
                        isActive(item.href) ? "text-(--brand)" : "text-(--brand)"
                      }`}
                      onClick={() => setMobileOpen(false)}
                    >
                      {item.label}
                    </Link>
                  )}
                  {item.children.length > 0 && (
                    <svg className={`w-4 h-4 mr-5 text-gray-400 transition-transform duration-300 ${mobileExpanded === item.label ? "rotate-180 text-(--brand)" : ""}`} fill="none" viewBox="0 0 24 24" stroke="currentColor">
                      <path strokeLinecap="round" strokeLinejoin="round" strokeWidth={2} d="M19 9l-7 7-7-7" />
                    </svg>
                  )}
                </div>
                {item.children.length > 0 && (
                  <div className={`bg-(--ub-bg) border-t border-(--hdr-border) overflow-hidden transition-all duration-300 ${mobileExpanded === item.label ? "max-h-[1200px]" : "max-h-0"}`}>
                    {item.children.map((child) =>
                      child.children.length > 0 ? (
                        <div key={child.id} className="border-b border-(--hdr-border) last:border-0">
                          <MenuLink
                            href={child.href}
                            className="block pl-8 pr-5 pt-3 pb-1 text-[13px] font-bold text-(--brand)"
                            onClick={() => setMobileOpen(false)}
                          >
                            {child.label}
                          </MenuLink>
                          {child.children.map((g) => (
                            <MenuLink
                              key={g.id}
                              href={g.href}
                              className="flex items-center gap-2.5 pl-10 pr-5 py-2 text-sm text-(--hdr-fg) hover:text-(--brand) transition-colors"
                              onClick={() => setMobileOpen(false)}
                            >
                              <span className="w-1 h-1 rounded-full bg-(--brand)" />
                              {g.label}
                            </MenuLink>
                          ))}
                          <div className="h-2" />
                        </div>
                      ) : (
                        <MenuLink
                          key={child.id}
                          href={child.href}
                          className="flex items-center gap-2.5 pl-8 pr-5 py-3 text-sm text-(--hdr-fg) hover:text-(--brand) border-b border-(--hdr-border) last:border-0 transition-colors"
                          onClick={() => setMobileOpen(false)}
                        >
                          <span className="w-1.5 h-1.5 rounded-full bg-(--brand)" />
                          {child.label}
                        </MenuLink>
                      ),
                    )}
                  </div>
                )}
              </div>
            ))}
            <div className="px-5 py-4 flex items-center justify-between gap-3 bg-(--ub-bg) border-t border-(--hdr-border)">
              <SocialIcons />
              {/* 언어: 드롭다운 (모든 코드를 나열하지 않음) */}
              <label className="flex items-center gap-1.5 text-sm">
                <svg className="w-4 h-4 opacity-70" fill="none" viewBox="0 0 24 24" stroke="currentColor" aria-hidden>
                  <path strokeLinecap="round" strokeLinejoin="round" strokeWidth={2} d="M21 12a9 9 0 11-18 0 9 9 0 0118 0zM3.6 9h16.8M3.6 15h16.8M12 3a15 15 0 010 18M12 3a15 15 0 000 18" />
                </svg>
                <select
                  aria-label="Language"
                  value={locale}
                  onChange={(e) => {
                    setMobileOpen(false);
                    router.push(buildLocalizedHref(e.target.value as LocaleCode, pathname, enabledCodes));
                  }}
                  className="rounded-md border border-(--hdr-border) bg-(--hdr-bg) px-2 py-1.5 text-sm font-semibold"
                >
                  {enabledLocales.map((l) => (
                    <option key={l.code} value={l.code}>
                      {l.native_name}
                    </option>
                  ))}
                </select>
              </label>
            </div>
            {currentUser && (
              <div className="px-5 py-4 bg-(--ub-bg) border-t border-(--hdr-border)">
                <UserMenu user={currentUser} locale={locale} variant="mobile" />
              </div>
            )}
          </div>
        </div>
      </header>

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
      `}</style>
    </>
  );
}

function SocialIcons({ className = "" }: { className?: string }) {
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
          <svg className="w-4 h-4" viewBox="0 0 24 24" fill="currentColor" aria-hidden>
            {l.key === "facebook" && <path d="M13.5 22v-8h2.7l.4-3.2h-3.1V8.8c0-.9.3-1.5 1.6-1.5h1.7V4.4c-.3 0-1.3-.1-2.5-.1-2.4 0-4.1 1.5-4.1 4.2v2.3H7.5V14h2.7v8h3.3z" />}
            {l.key === "linkedin" && <path d="M4.98 3.5a2.5 2.5 0 11-.02 5 2.5 2.5 0 01.02-5zM3 9h4v12H3zM9 9h3.8v1.7h.1c.5-1 1.8-2 3.8-2 4 0 4.8 2.6 4.8 6V21h-4v-5.6c0-1.3 0-3-1.9-3s-2.2 1.5-2.2 2.9V21H9z" />}
            {l.key === "youtube" && <path d="M23 7.2a3 3 0 00-2.1-2.1C19 4.6 12 4.6 12 4.6s-7 0-8.9.5A3 3 0 001 7.2 31 31 0 00.5 12a31 31 0 00.5 4.8 3 3 0 002.1 2.1c1.9.5 8.9.5 8.9.5s7 0 8.9-.5a3 3 0 002.1-2.1 31 31 0 00.5-4.8 31 31 0 00-.5-4.8zM9.8 15.1V8.9l5.4 3.1-5.4 3.1z" />}
          </svg>
        </a>
      ))}
    </div>
  );
}

// 메가 메뉴: 하위 메뉴가 그룹(손자 메뉴 보유)일 때 그룹마다 1열 — 빨간 제목 · 한 줄 설명 · 항목 · "모두 보기".
// 손자가 없는 하위 메뉴(예: NDT)는 제목 + 설명 + "자세히 보기" 만 있는 열이 된다.
function MegaPanel({ item, locale, onNavigate }: { item: MenuNode; locale: LocaleCode; onNavigate: () => void }) {
  const t = siteText(locale).header;
  const cols = item.children;
  return (
    <div
      className="absolute top-full left-1/2 -translate-x-1/2 z-[110] mt-2 overflow-hidden rounded-xl border border-(--hdr-border) bg-(--dd-bg) shadow-[0_16px_40px_rgba(10,31,68,0.14)] animate-[ddIn_.22s_cubic-bezier(.2,.7,.2,1)_both]"
      style={{ width: `min(${cols.length * 250 + 32}px, calc(100vw - 32px))` }}
    >
      <span className="pointer-events-none absolute inset-x-0 top-0 z-10 h-0.5 bg-gradient-to-r from-(--brand) via-[#d6325a] to-(--brand)" />
      <div className="grid gap-6 p-5" style={{ gridTemplateColumns: `repeat(${cols.length}, minmax(0, 1fr))` }}>
        {cols.map((g) => (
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
        ))}
      </div>
    </div>
  );
}

/** Mục menu chưa có trang (href "#") → hiện chữ mờ, không bấm được. */
function MenuLink({
  href,
  className,
  children,
  ...rest
}: React.ComponentProps<typeof Link> & { href: string }) {
  if (!href || href === "#") {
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
