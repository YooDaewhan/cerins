"use client";

// Cookie notice. Google Ads tag (gtag) only loads after the visitor clicks "Accept".
// Choice is kept in localStorage ("cerins-cookie": "granted" | "denied").
// 0183: footer button "Cookie Settings" (CookieSettingsButton) reopens the bar; switching from Accept to Reject
// removes Google Ads cookies (_gcl_*) and reloads so gtag is no longer loaded.

import { useEffect, useState } from "react";
import type { LocaleCode } from "@/src/lib/types";

const GTAG_ID = "AW-16516837572";
const KEY = "cerins-cookie";
const EVENT = "cerins:cookie-settings";

const T: Record<LocaleCode, { text: string; accept: string; reject: string; settings: string }> = {
  vi: { text: "Website dùng cookie để đo lường và cải thiện trải nghiệm. Bạn có đồng ý không?", accept: "Đồng Ý", reject: "Từ Chối", settings: "Cài Đặt Cookie" },
  en: { text: "We use cookies to measure and improve your experience. Do you agree?", accept: "Accept", reject: "Reject", settings: "Cookie Settings" },
  ko: { text: "웹사이트 이용 측정과 개선을 위해 쿠키를 사용합니다. 동의하시겠습니까?", accept: "동의", reject: "거부", settings: "쿠키 설정" },
  ru: { text: "Мы используем файлы cookie для анализа и улучшения работы сайта. Вы согласны?", accept: "Принять", reject: "Отклонить", settings: "Настройки cookie" },
  kk: { text: "Сайт жұмысын талдау және жақсарту үшін cookie файлдарын қолданамыз. Келісесіз бе?", accept: "Келісемін", reject: "Бас тарту", settings: "Cookie баптаулары" },
  zh: { text: "我们使用 Cookie 来统计和改善您的浏览体验。您是否同意？", accept: "同意", reject: "拒绝", settings: "Cookie 设置" },
  ja: { text: "利用状況の測定と改善のためにCookieを使用します。同意しますか？", accept: "同意する", reject: "拒否する", settings: "Cookie設定" },
};

function loadGtag() {
  if (document.getElementById("gtag-js")) return;
  const s = document.createElement("script");
  s.id = "gtag-js";
  s.async = true;
  s.src = `https://www.googletagmanager.com/gtag/js?id=${GTAG_ID}`;
  document.head.appendChild(s);
  const w = window as unknown as { dataLayer: unknown[]; gtag: (...a: unknown[]) => void };
  w.dataLayer = w.dataLayer || [];
  w.gtag = function gtag() {
    // eslint-disable-next-line prefer-rest-params
    w.dataLayer.push(arguments);
  };
  w.gtag("js", new Date());
  w.gtag("config", GTAG_ID);
}

export default function CookieConsent({ locale }: { locale: LocaleCode }) {
  const [show, setShow] = useState(false);
  const t = T[locale] ?? T.en;

  useEffect(() => {
    if (/(^|\/)admin(\/|$)/.test(location.pathname)) return;
    let v: string | null = null;
    try {
      v = localStorage.getItem(KEY);
    } catch {}
    if (v === "granted") loadGtag();
    else if (v !== "denied") setShow(true);
    const reopen = () => setShow(true);
    window.addEventListener(EVENT, reopen);
    return () => window.removeEventListener(EVENT, reopen);
  }, []);

  const choose = (v: "granted" | "denied") => {
    let prev: string | null = null;
    try {
      prev = localStorage.getItem(KEY);
      localStorage.setItem(KEY, v);
    } catch {}
    if (v === "denied" && prev === "granted") {
      const host = location.hostname.replace(/^www\./, "");
      for (const c of document.cookie.split(";")) {
        const name = c.split("=")[0].trim();
        if (!/^_gcl|^_ga/.test(name)) continue;
        for (const d of ["", `; domain=${host}`, `; domain=.${host}`]) document.cookie = `${name}=; Max-Age=0; path=/${d}`;
      }
      location.reload();
      return;
    }
    if (v === "granted") loadGtag();
    setShow(false);
  };

  if (!show) return null;
  return (
    <div className="cookie-bar fixed inset-x-0 bottom-0 z-[250] border-t border-gray-200 bg-white/97 shadow-[0_-6px_24px_rgba(0,0,0,0.08)]">
      <div className="mx-auto flex max-w-5xl flex-col items-center gap-3 px-4 py-3 sm:flex-row sm:justify-between">
        <p className="text-sm text-gray-600">{t.text}</p>
        <div className="flex shrink-0 gap-2">
          <button type="button" onClick={() => choose("denied")} className="rounded-md border border-gray-300 px-4 py-1.5 text-sm font-semibold text-gray-600 hover:bg-gray-50">
            {t.reject}
          </button>
          <button type="button" onClick={() => choose("granted")} className="rounded-md bg-(--brand) px-4 py-1.5 text-sm font-semibold text-white hover:opacity-90">
            {t.accept}
          </button>
        </div>
      </div>
    </div>
  );
}

// Footer link that reopens the cookie bar (0183).
export function CookieSettingsButton({ locale, className }: { locale: LocaleCode; className?: string }) {
  const t = T[locale] ?? T.en;
  return (
    <button type="button" onClick={() => window.dispatchEvent(new CustomEvent(EVENT))} className={className}>
      {t.settings}
    </button>
  );
}
