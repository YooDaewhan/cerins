import type { Metadata } from "next";
import { Inter } from "next/font/google";
import "./globals.css";
import { headers } from "next/headers";
import { SITE_URL } from "@/src/lib/site";

const inter = Inter({ subsets: ["latin"], variable: "--font-inter" });

export const metadata: Metadata = {
  // Makes hreflang/og URLs absolute; Google ignores relative hreflang.
  metadataBase: new URL(SITE_URL),
  // ponytail: no og:title — scrapers fall back to each page's <title>.
  openGraph: { siteName: "CERINS", type: "website", images: "/cerins_logo.png" },
  title: "CERINS — Global Certification & Inspection Partner",
  description:
    // 0221 (Brian duyệt 22/12): bỏ "customs brokerage" (dịch vụ thông quan đã bỏ từ 0162)
    "CERINS provides certification, inspection, testing and training services for companies exporting to the Eurasian Economic Union, Central Asia and other markets, with 7 offices in 7 countries.",
};

export default async function RootLayout({ children }: { children: React.ReactNode }) {
  const h = await headers();
  const lang = h.get("x-locale") || "ko";
  const canonical = canonicalUrl(h.get("x-pathname"));
  return (
    <html lang={lang} className={`${inter.variable} h-full`} suppressHydrationWarning>
      <head>
        {canonical && <link rel="canonical" href={canonical} />}
        {/* Light mode only (dark mode retired 18/11/2026). */}
        <script
          dangerouslySetInnerHTML={{
            __html: `try{document.documentElement.setAttribute('data-mode','light');localStorage.removeItem('cerins-mode')}catch(e){}`,
          }}
        />
      </head>
      <body className="min-h-full flex flex-col">
        {children}
        {/* Google Ads tag: loaded by components/CookieConsent after the visitor accepts cookies */}
      </body>
    </html>
  );
}

// 0205: canonical cho mọi trang công khai = SITE_URL + đường dẫn đang xem (đúng ngôn ngữ, bỏ query và dấu / cuối).
// Không ghi cho admin, công cụ nội bộ, trang đăng nhập/đăng ký.
const NO_CANONICAL = new Set(["admin", "login", "signup", "process", "photo-report", "manual", "search", "mypage", "requests", "staff"]);
function canonicalUrl(path: string | null): string | null {
  if (!path) return null;
  const segs = path.split("/").filter(Boolean);
  const first = segs[0] && /^(en|vi|ru|kk|zh|ja|ko)$/.test(segs[0]) ? segs[1] : segs[0];
  if (first && NO_CANONICAL.has(first)) return null;
  const clean = path.length > 1 ? path.replace(/\/+$/, "") : path;
  return SITE_URL + clean;
}
