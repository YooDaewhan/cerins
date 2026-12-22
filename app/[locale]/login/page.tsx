import type { Metadata } from "next";
import { notFound } from "next/navigation";
import { isLocale, buildLocalizedPath } from "@/src/lib/i18n";
import type { LocaleCode } from "@/src/lib/types";
import LoginForm from "./LoginForm";



interface Props {
  params: Promise<{ locale: string }>;
}

// 0215 (Brian 22/12): tiêu đề trang theo ngôn ngữ (trước bản nào cũng tiếng Hàn)
const LOGIN_TEXT: Record<LocaleCode, { h1: string; sub: string }> = {
  ko: { h1: "로그인", sub: "CERINS 계정으로 로그인하세요." },
  en: { h1: "Log In", sub: "Log in with your CERINS account." },
  vi: { h1: "Đăng Nhập", sub: "Đăng nhập bằng tài khoản CERINS của bạn." },
  ru: { h1: "Вход", sub: "Войдите с учётной записью CERINS." },
  kk: { h1: "Кіру", sub: "CERINS тіркелгісімен кіріңіз." },
  zh: { h1: "登录", sub: "使用您的 CERINS 账户登录。" },
  ja: { h1: "ログイン", sub: "CERINS アカウントでログインしてください。" },
};

export async function generateMetadata({ params }: Props): Promise<Metadata> {
  const { locale } = await params;
  const t = LOGIN_TEXT[(isLocale(locale) ? locale : "ko") as LocaleCode] ?? LOGIN_TEXT.ko;
  return {
    title: `${t.h1} | CERINS`,
    // 0207: trang đăng nhập/đăng ký không đưa vào kết quả tìm kiếm
    robots: { index: false, follow: true },
  };
}

export default async function LoginPage({ params }: Props) {
  const { locale } = await params;
  if (!isLocale(locale)) notFound();
  const code = locale as LocaleCode;

  return (
    <div className="min-h-[calc(100vh-8rem)] flex items-center justify-center px-4 py-16 bg-gray-50">
      <div className="w-full max-w-md bg-white border border-gray-200 shadow-md rounded-xl p-8">
        <div className="mb-8 text-center">
          <h1 className="text-2xl font-bold text-(--brand)">{LOGIN_TEXT[code].h1}</h1>
          <p className="text-sm text-gray-500 mt-1">{LOGIN_TEXT[code].sub}</p>
        </div>
        <LoginForm
          signupHref={buildLocalizedPath(code, "/signup")}
          redirectTo={buildLocalizedPath(code, "/")}
        />
      </div>
    </div>
  );
}
