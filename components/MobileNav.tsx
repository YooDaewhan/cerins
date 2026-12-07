"use client";

// Điện thoại + máy tính bảng (< 1024px): thanh menu cố định ở đáy màn hình (5 nút) và bảng menu trượt lên.
// Thanh trên chỉ còn logo, ô tìm kiếm và nút ngôn ngữ (do Header vẽ).
import Link from "next/link";
import { useEffect, useState } from "react";
import { usePathname } from "next/navigation";
import type { LocaleCode, MenuNode } from "@/src/lib/types";
import { mobileNavText, CERT_TYPE_HREF, COMING_SOON_HREF, comingSoonLabel } from "@/src/lib/siteText";
import { SOCIAL_CONNECT_LABEL } from "@/src/lib/social";
import { buildLocalizedPath } from "@/src/lib/i18n";
import { openContact } from "@/components/ContactModal";
import UserMenu, { type HeaderUser } from "@/components/UserMenu";
import { SocialIcons, certMenuParts } from "@/components/Header";

const Ico = ({ d }: { d: React.ReactNode }) => (
  <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth={1.9} strokeLinecap="round" strokeLinejoin="round" aria-hidden>
    {d}
  </svg>
);
const I_HOME = <Ico d={<><path d="M3 11l9-7 9 7" /><path d="M5 10v10h5v-6h4v6h5V10" /></>} />;
const I_CERT = <Ico d={<><circle cx="12" cy="9" r="5" /><path d="M9 13.5L7.5 21l4.5-2.5 4.5 2.5-1.5-7.5" /></>} />;
const I_INSP = <Ico d={<><circle cx="11" cy="11" r="6" /><path d="M20 20l-4.5-4.5" /><path d="M8.5 11l1.7 1.7 3.3-3.4" /></>} />;
const I_CALL = <Ico d={<path d="M21 12a8 8 0 0 1-11.6 7.1L4 20l1-4.6A8 8 0 1 1 21 12z" />} />;
const I_MENU = <Ico d={<path d="M4 7h16M4 12h16M4 17h16" />} />;
const I_CLOSE = <Ico d={<path d="M6 6l12 12M18 6L6 18" />} />;

const isContact = (m: MenuNode) => m.children.length === 0 && /\/contact\/?$/.test(m.href);
const dead = (href: string) => !href || href.startsWith("#");

function SheetLink({ href, className, children, onGo }: { href: string; className: string; children: React.ReactNode; onGo: () => void }) {
  if (dead(href)) return <span className={`${className} mn-dead`} aria-disabled="true">{children}</span>;
  return (
    <Link href={href} className={className} onClick={onGo}>
      {children}
    </Link>
  );
}

export default function MobileNav({
  menus,
  locale,
  homeHref,
  currentUser,
}: {
  menus: MenuNode[];
  locale: LocaleCode;
  homeHref: string;
  currentUser: HeaderUser | null;
}) {
  const t = mobileNavText(locale);
  const pathname = usePathname();
  const [open, setOpen] = useState(false);
  const [expanded, setExpanded] = useState<number | null>(null);

  useEffect(() => {
    setOpen(false);
  }, [pathname]);

  useEffect(() => {
    document.documentElement.classList.toggle("mn-lock", open);
    if (!open) return;
    const onKey = (e: KeyboardEvent) => e.key === "Escape" && setOpen(false);
    document.addEventListener("keydown", onKey);
    return () => document.removeEventListener("keydown", onKey);
  }, [open]);

  // Mục cấp 1 có thể chưa gắn link (href "#"): nhận ra qua link của mục con, link nút dưới tự dựng.
  const top = (seg: string) =>
    menus.find((m) => new RegExp(`/${seg}/?$`).test(m.href)) ??
    menus.find((m) => m.children.some((c) => new RegExp(`/${seg}(/|$)`).test(c.href)));
  const cert = top("certification");
  const insp = top("inspection");
  const certHref = buildLocalizedPath(locale, "/certification");
  const inspHref = buildLocalizedPath(locale, "/inspection");
  const contact = menus.find(isContact);
  const under = (href?: string) => !!href && (pathname === href || pathname.startsWith(href + "/"));
  const onHome = pathname === homeHref || pathname === homeHref + "/";
  const tab = open ? "menu" : onHome ? "home" : under(certHref) ? "cert" : under(inspHref) ? "insp" : "";
  const go = () => setOpen(false);

  // Mở sẵn mục của trang đang xem khi bật bảng menu.
  const openSheet = () => {
    const cur =
      under(certHref) ? cert : under(inspHref) ? insp : menus.find((m) => m.children.length > 0 && !dead(m.href) && under(m.href));
    setExpanded(cur ? cur.id : null);
    setOpen(true);
  };

  const groupBody = (item: MenuNode) => {
    const isCert = item === cert && item.children.some((c) => c.children.length > 0);
    if (isCert) {
      // Giống menu máy tính: Chứng Nhận Sản Phẩm (các nước, không chia khu vực) + khối Hệ Thống Quản Lý.
      const types = item.children.filter((c) => CERT_TYPE_HREF.test(c.href));
      const regions = item.children.filter((c) => !types.includes(c));
      const { product, systems, countries, isos } = certMenuParts(regions, types);
      return (
        <>
          {product && (
            <div className="mn-sub mn-sub-row">
              <span>{product.label}</span>
              <SheetLink href={product.href} className="mn-all" onGo={go}>
                {t.viewAll} ›
              </SheetLink>
            </div>
          )}
          <div className="mn-chips">
            {countries.map((c) => (
              <SheetLink key={c.id} href={c.href} className="mn-chip" onGo={go}>
                {c.label}
              </SheetLink>
            ))}
          </div>
          {systems && (
            <div className="mn-iso">
              <div className="mn-iso-h">{systems.label.split(" – ")[0]}</div>
              {isos.map((c) => (
                <SheetLink key={c.id} href={c.href} className="mn-iso-i" onGo={go}>
                  <b>{c.code}</b>
                  {c.name && <span>{c.name}</span>}
                </SheetLink>
              ))}
            </div>
          )}
        </>
      );
    }
    return (
      <div className="mn-chips">
        {item.children.map((c) => (
          <SheetLink key={c.id} href={c.href} className="mn-chip" onGo={go}>
            {c.label}
            {COMING_SOON_HREF.test(c.href) && <span className="soon-tag">{comingSoonLabel(locale)}</span>}
          </SheetLink>
        ))}
      </div>
    );
  };

  return (
    <>
      {open && <div className="mn-dim lg:hidden" onClick={go} aria-hidden />}
      <div className={`mn-sheet lg:hidden ${open ? "is-open" : ""}`} aria-hidden={!open}>
        <i className="mn-grip" onClick={go} />
        <div className="mn-scroll">
          {menus.map((item) => {
            if (isContact(item)) return null;
            if (item.children.length === 0)
              return (
                <div key={item.id} className="mn-g">
                  <SheetLink href={item.href} className="mn-t" onGo={go}>
                    {item.label}
                  </SheetLink>
                </div>
              );
            const o = expanded === item.id;
            return (
              <div key={item.id} className={`mn-g ${o ? "o" : ""}`}>
                <button type="button" className="mn-t" aria-expanded={o} onClick={() => setExpanded(o ? null : item.id)}>
                  {item.label}
                  <b aria-hidden>›</b>
                </button>
                {o && <div className="mn-body">{groupBody(item)}</div>}
              </div>
            );
          })}
          {SOCIAL_CONNECT_LABEL[locale] && (
            <div className="mn-ft">
              <span>{SOCIAL_CONNECT_LABEL[locale]}</span>
              <SocialIcons className="ft-soc !gap-2.5" />
            </div>
          )}
          {currentUser && (
            <div className="mn-user">
              <UserMenu user={currentUser} locale={locale} variant="mobile" />
            </div>
          )}
        </div>
      </div>

      <nav className="mn-bar lg:hidden" aria-label={t.menu}>
        <Link href={homeHref} className={tab === "home" ? "on" : ""}>
          {I_HOME}
          <span>{t.home}</span>
        </Link>
        {cert && (
          <Link href={certHref} className={tab === "cert" ? "on" : ""}>
            {I_CERT}
            <span>{cert.label}</span>
          </Link>
        )}
        {insp && (
          <Link href={inspHref} className={tab === "insp" ? "on" : ""}>
            {I_INSP}
            <span>{insp.label}</span>
          </Link>
        )}
        {contact && (
          <button type="button" onClick={() => { go(); openContact(); }}>
            {I_CALL}
            <span>{contact.label}</span>
          </button>
        )}
        <button type="button" className={tab === "menu" ? "on" : ""} aria-expanded={open} onClick={() => (open ? go() : openSheet())}>
          {open ? I_CLOSE : I_MENU}
          <span>{t.menu}</span>
        </button>
      </nav>
    </>
  );
}
