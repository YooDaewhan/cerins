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
    "CERINS provides professional certification, inspection, documentation, project management and customs brokerage services for companies entering global markets.",
};

export default async function RootLayout({ children }: { children: React.ReactNode }) {
  const lang = (await headers()).get("x-locale") || "ko";
  return (
    <html lang={lang} className={`${inter.variable} h-full`} suppressHydrationWarning>
      <head>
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
