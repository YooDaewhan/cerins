import Link from "next/link";
import ContactButton from "@/components/ContactButton";
import FooterTagline from "@/components/FooterTagline";
import { USER_LEVELS } from "@/src/lib/userTypes";
import FeedbackButton, { type FeedbackUser } from "./FeedbackButton";
import type { LocaleCode, MenuNode } from "@/src/lib/types";
import { siteText } from "@/src/lib/siteText";
import { SocialIcons } from "@/components/Header";
import { CookieSettingsButton } from "@/components/CookieConsent";
import { SOCIAL_CONNECT_LABEL } from "@/src/lib/social";
import { libraryText } from "@/src/lib/libraryText";

interface FooterProps {
  menus: MenuNode[];
  locale: LocaleCode;
  currentUser: FeedbackUser | null;
}

const DEFAULT_LOCALE: LocaleCode = "ko";

// 0183: tên 2 trang pháp lý ở chân trang (vi/ko lấy từ siteText; các ngôn ngữ khác trước đây hiện "Privacy"/"Terms" tiếng Anh).
const LEGAL: Partial<Record<LocaleCode, { privacy: string; terms: string }>> = {
  en: { privacy: "Privacy Policy", terms: "Terms of Use" },
  ru: { privacy: "Политика конфиденциальности", terms: "Условия использования" },
  kk: { privacy: "Құпиялылық саясаты", terms: "Пайдалану шарттары" },
  zh: { privacy: "隐私政策", terms: "使用条款" },
  ja: { privacy: "プライバシーポリシー", terms: "利用規約" },
};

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

/** 0165: find any menu node (any depth) by its link. */
function findNode(nodes: MenuNode[], test: (href: string) => boolean): MenuNode | undefined {
  for (const n of nodes) {
    if (test(n.href)) return n;
    const c = findNode(n.children, test);
    if (c) return c;
  }
  return undefined;
}

const SUPPORT_LABEL: Partial<Record<LocaleCode, string>> & { en: string } = {
  vi: "Hỗ Trợ", en: "Support", ko: "고객지원", ru: "Поддержка", kk: "Қолдау", zh: "客户支持", ja: "サポート",
};

function Column({ title, items }: { title: string; items: LinkItem[] }) {
  return (
    <div>
      <h4 className="mb-3 text-[13.5px] font-bold text-(--ft-head)">{title}</h4>
      <ul className="space-y-1.5">
        {items.map((it) => (
          <li key={it.id}>
            <Link href={it.href} className="text-[13px] text-(--ft-fg) hover:text-(--brand) transition-colors">
              {it.label}
            </Link>
          </li>
        ))}
      </ul>
    </div>
  );
}

// 0235 (Brian 24/12): cột dịch vụ ở chân trang đổi tên, menu trên vẫn giữ "Đào Tạo Và Dịch Vụ".
const FOOTER_SERVICES_TITLE: Record<string, string> = {
  vi: "Dịch Vụ Của Chúng Tôi",
  en: "Our Services",
  ko: "당사 서비스",
  ru: "Наши услуги",
  kk: "Біздің қызметтер",
  zh: "我们的服务",
  ja: "当社のサービス",
};

export default function Footer({ menus, locale, currentUser }: FooterProps) {
  const contactHref = localized("/contact", locale);
  const newsHref = localized("/news", locale);
  const officesHref = localized("/about/location", locale);
  const all = siteText(locale);
  const t = all.footer;
  const connect = SOCIAL_CONNECT_LABEL[locale];

  // 서비스 / 고객지원 열은 관리자 메뉴에서 그대로 가져온다 (메뉴를 고치면 푸터도 바뀜).
  // 0168: tìm menu Dịch Vụ theo link con (trước lấy menus[3] – lệch khi thêm menu Thử Nghiệm)
  const services = findMenu(menus, (h) => /\/services\//.test(h));
  // 서비스 열: 인증 · 검사 · NDT · FAT + 서비스 하위 메뉴 (프로젝트 관리 제외)
  const serviceItems: LinkItem[] = [
    ...[
      findMenu(menus, (h) => /^(\/[a-z]{2})?\/certification(\/|$)/.test(h)),
      findMenu(menus, (h) => /^(\/[a-z]{2})?\/inspection(\/|$)/.test(h)),
      // 0168: Thử Nghiệm
      findMenu(menus, (h) => /^(\/[a-z]{2})?\/testing(\/|#|$)/.test(h)),
      // 0165 (Brian 18/12): thêm Kiểm Tra Không Phá Hủy + Đánh Giá Nhà Cung Cấp Và FAT, bỏ Quản Lý Dự Án (menu trên vẫn giữ)
      findNode(menus, (h) => /\/inspection\/other-inspection\/ndt$/.test(h)),
      findNode(menus, (h) => /\/supplier-audit-fat$/.test(h)),
    ]
      .filter((m): m is MenuNode => !!m && m !== services)
      .map((m) => ({ id: m.id, label: m.label, href: m.href })),
    ...(services ? (services.children.length ? services.children : [services]) : []).filter(
      (m) => !/\/project-management/.test(m.href),
    ),
  ];
  // 0168: menu Hỗ Trợ đã bỏ (3 trang chuyển sang Giới Thiệu / Tin Tức) → cột chân trang tự gom lại 3 trang.
  const supportLinks = [/certificate-verification$/, /complaints-appeals$/, /\/faq$/]
    .map((re) => findNode(menus, (h) => re.test(h)))
    .filter((m): m is MenuNode => !!m);
  const support = supportLinks.length ? { label: SUPPORT_LABEL[locale] ?? SUPPORT_LABEL.en, children: supportLinks } : null;
  const news = findMenu(menus, (h) => /\/news(\/|$)/.test(h));
  const supportItems: LinkItem[] = [
    ...(support?.children ?? []),
    { id: "news", label: news?.label ?? t.news, href: news?.href ?? newsHref },
    { id: "careers", label: libraryText(locale).careers, href: localized("/careers", locale) },
  ];

  return (
    <footer className="snap-start snap-always relative bg-(--ft-bg) text-(--ft-fg) border-t border-(--ft-border)">
      {/* 1단: 견적 / 문의 */}
      <div className="footer-cta bg-(--cta-bg) text-white">
        <div className="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-8 flex flex-col md:flex-row items-center justify-between gap-5">
          <div className="text-center md:text-left">
            <div className="text-xs font-semibold text-white/60 mb-1">{t.readyToStart}</div>
            <FooterTagline locale={locale} tagline={t.tagline} />
          </div>
          <div className="flex items-center gap-3 shrink-0">
            {/* 견적·문의: 모두 문의 팝업 (직원은 기존 평가 팝업 유지) */}
            <ContactButton
              label={all.common.getQuote}
              className="whitespace-nowrap px-6 py-3 rounded-full bg-(--brand) text-white text-sm font-bold hover:opacity-90 transition-opacity"
            />
            {currentUser?.user_level === USER_LEVELS.staff && (
              <FeedbackButton currentUser={currentUser} contactHref={contactHref} label={all.common.contactUs} />
            )}
          </div>
        </div>
      </div>

      {/* Vạch đỏ mảnh phía trên phần thông tin */}
      <div className="ft-redline" />

      {/* 2단: 회사 · 서비스 · 고객지원 · 사무소 */}
      <div className="max-w-[960px] mx-auto px-4 sm:px-6 py-9">
        <div className="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-[1.35fr_1fr_1fr_1fr] gap-x-7 gap-y-9">
          <div>
            {/* 투명 배경 로고: 밝은/어두운 모드 모두 사용 */}
            {/* eslint-disable-next-line @next/next/no-img-element */}
            <img src="/cerins_logo.png" alt="CERINS" className="h-9 w-auto mb-3" />
            <p className="text-[13px] leading-relaxed text-(--ft-muted) mb-3">{t.about}</p>
            <div className="space-y-1 text-[13px]">
              <p>
                <span className="font-semibold text-(--ft-head)">{t.headquarters}:</span> {t.hqAddress}
              </p>
              <p>
                <span className="font-semibold text-(--ft-head)">{t.phone}:</span>{" "}
                <a href="tel:+8223374611" className="hover:text-(--brand)">+82 2 337 4611</a>
              </p>
              <p>
                <span className="font-semibold text-(--ft-head)">{t.email}:</span>{" "}
                <a href="mailto:inquiry@cerins.net" className="hover:text-(--brand)">inquiry@cerins.net</a>
              </p>
            </div>
            {/* Kết Nối Cùng CERINS: Facebook / LinkedIn (ẩn ở zh, ru) */}
            {connect && (
              <>
                <h4 className="mt-5 mb-2.5 text-[13.5px] font-bold text-(--ft-head)">{connect}</h4>
                <SocialIcons real className="ft-soc ft-soc-real !gap-2.5 text-(--ft-head) [&_svg]:w-[18px] [&_svg]:h-[18px]" />
              </>
            )}
          </div>

          {services && <Column title={FOOTER_SERVICES_TITLE[locale] ?? services.label} items={serviceItems} />}
          {support && <Column title={support.label} items={supportItems} />}

          <div>
            <h4 className="mb-3 text-[13.5px] font-bold text-(--ft-head)">{t.offices}</h4>
            <ul className="grid grid-cols-1 min-[420px]:grid-cols-2 lg:grid-cols-1 gap-y-1.5 gap-x-6 text-[13px]">
              {t.cities.map((c) => (
                <li key={c}>{c}</li>
              ))}
            </ul>
            <Link href={officesHref} className="mt-2.5 inline-block text-[13px] font-semibold text-(--brand) hover:underline">
              {t.allOffices}
            </Link>
          </div>
        </div>
      </div>

      {/* 3단: 저작권 · 약관 */}
      <div className="bg-(--ft-bot) border-t border-(--ft-border)">
        <div className="max-w-[960px] mx-auto px-4 sm:px-6 py-3 flex flex-col sm:flex-row items-center justify-between gap-3 text-xs text-(--ft-muted)">
          <p>
            © {new Date().getFullYear()} <span className="font-semibold text-(--brand)">CERINS</span>. {t.rights}
          </p>
          <div className="flex flex-wrap justify-center gap-x-5 gap-y-1.5 whitespace-nowrap">
            {/* 0183: link sang 2 trang (trước chỉ là chữ) */}
            <Link href={localized("/privacy-policy", locale)} className="hover:text-(--brand) transition-colors">
              {LEGAL[locale]?.privacy ?? t.privacy}
            </Link>
            <Link href={localized("/terms-of-use", locale)} className="hover:text-(--brand) transition-colors">
              {LEGAL[locale]?.terms ?? t.terms}
            </Link>
            <CookieSettingsButton locale={locale} className="hover:text-(--brand) transition-colors" />
            {/* 로그인: 상단 바에서 푸터로 이동 (고객·직원용 작은 링크) */}
            {!currentUser && (
              <Link href={localized("/login", locale)} className="hover:text-(--brand) transition-colors">
                {all.user.login}
              </Link>
            )}
          </div>
        </div>
      </div>
    </footer>
  );
}
