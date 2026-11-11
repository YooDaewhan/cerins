import Link from "next/link";
import FeedbackButton, { type FeedbackUser } from "./FeedbackButton";
import type { LocaleCode, MenuNode } from "@/src/lib/types";
import { siteText } from "@/src/lib/siteText";

interface FooterProps {
  menus: MenuNode[];
  locale: LocaleCode;
  currentUser: FeedbackUser | null;
}

const DEFAULT_LOCALE: LocaleCode = "ko";

function localized(path: string, locale: LocaleCode): string {
  if (locale === DEFAULT_LOCALE) return path;
  if (path === "/") return "/" + locale;
  return "/" + locale + path;
}

type LinkItem = { id: number | string; label: string; href: string };

/** Find a top-level menu by its link or by one of its children's links. */
function findMenu(menus: MenuNode[], test: (href: string) => boolean): MenuNode | undefined {
  return menus.find((m) => test(m.href) || m.children.some((c) => test(c.href)));
}

function Column({ title, items }: { title: string; items: LinkItem[] }) {
  return (
    <div>
      <h4 className="mb-4 text-sm font-bold text-(--ft-head)">{title}</h4>
      <ul className="space-y-2.5">
        {items.map((it) => (
          <li key={it.id}>
            <Link href={it.href} className="text-sm text-(--ft-fg) hover:text-(--brand) transition-colors">
              {it.label}
            </Link>
          </li>
        ))}
      </ul>
    </div>
  );
}

export default function Footer({ menus, locale, currentUser }: FooterProps) {
  const contactHref = localized("/contact", locale);
  const requestsHref = localized("/requests", locale);
  const newsHref = localized("/news", locale);
  const officesHref = localized("/about/location", locale);
  const all = siteText(locale);
  const t = all.footer;

  // 서비스 / 고객지원 열은 관리자 메뉴에서 그대로 가져온다 (메뉴를 고치면 푸터도 바뀜).
  const services = menus[3];
  const support = findMenu(menus, (h) => h.includes("certificate-verification") || h.includes("/faq"));
  const news = findMenu(menus, (h) => /\/news(\/|$)/.test(h));
  const supportItems: LinkItem[] = [
    ...(support?.children ?? []),
    { id: "news", label: news?.label ?? t.news, href: news?.href ?? newsHref },
  ];

  return (
    <footer className="snap-start snap-always relative bg-(--ft-bg) text-(--ft-fg)">
      {/* 1단: 견적 / 문의 */}
      <div className="bg-(--cta-bg) text-white">
        <div className="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-8 flex flex-col md:flex-row items-center justify-between gap-5">
          <div className="text-center md:text-left">
            <div className="text-xs font-semibold text-white/60 mb-1">{t.readyToStart}</div>
            <h3 className="text-xl sm:text-2xl font-bold">
              {t.tagline} <span className="text-[#ff5a7a]">CERINS</span>
            </h3>
          </div>
          <div className="flex items-center gap-3 shrink-0">
            <Link
              href={requestsHref}
              className="whitespace-nowrap px-6 py-3 rounded-full bg-(--brand) text-white text-sm font-bold hover:opacity-90 transition-opacity"
            >
              {all.common.getQuote}
            </Link>
            <FeedbackButton currentUser={currentUser} contactHref={contactHref} label={all.common.contactUs} />
          </div>
        </div>
      </div>

      {/* 2단: 회사 · 서비스 · 고객지원 · 사무소 */}
      <div className="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-12">
        <div className="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-[1.4fr_1fr_1fr_1fr] gap-10">
          <div>
            <div className="text-2xl font-bold tracking-widest mb-3">
              <span className="text-(--ft-head)">CER</span>
              <span className="text-(--brand)">INS</span>
            </div>
            <p className="text-sm leading-relaxed text-(--ft-muted) mb-4">{t.about}</p>
            <div className="space-y-1.5 text-sm">
              <p>
                <span className="font-semibold text-(--ft-head)">{t.headquarters}:</span> {t.hqAddress}
              </p>
              <p>
                <span className="font-semibold text-(--ft-head)">{t.phone}:</span>{" "}
                <a href="tel:+8223374611" className="hover:text-(--brand)">+82-2-337-4611</a>
              </p>
              <p>
                <span className="font-semibold text-(--ft-head)">{t.email}:</span>{" "}
                <a href="mailto:info@cerins.com" className="hover:text-(--brand)">info@cerins.com</a>
              </p>
            </div>
          </div>

          {services && <Column title={services.label} items={services.children.length ? services.children : [services]} />}
          {support && <Column title={support.label} items={supportItems} />}

          <div>
            <h4 className="mb-4 text-sm font-bold text-(--ft-head)">{t.offices}</h4>
            <ul className="grid grid-cols-2 lg:grid-cols-1 gap-y-2.5 gap-x-4 text-sm">
              {t.cities.map((c) => (
                <li key={c}>{c}</li>
              ))}
            </ul>
            <Link href={officesHref} className="mt-4 inline-block text-sm font-semibold text-(--brand) hover:underline">
              {t.allOffices}
            </Link>
          </div>
        </div>
      </div>

      {/* 3단: 저작권 · 약관 */}
      <div className="bg-(--ft-bot) border-t border-(--ft-border)">
        <div className="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-4 flex flex-col sm:flex-row items-center justify-between gap-3 text-xs text-(--ft-muted)">
          <p>
            © {new Date().getFullYear()} <span className="font-semibold text-(--brand)">CERINS</span>. {t.rights}
          </p>
          <div className="flex gap-5">
            <span>{t.privacy}</span>
            <span>{t.terms}</span>
          </div>
        </div>
      </div>
    </footer>
  );
}
