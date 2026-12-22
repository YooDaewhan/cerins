import type { Metadata } from "next";
import { notFound } from "next/navigation";
import { isLocale, buildLocalizedPath } from "@/src/lib/i18n";
import { getEnabledLocales } from "@/src/lib/mockRepository";
import type { LocaleCode } from "@/src/lib/types";
import SignupForm from "./SignupForm";



interface Props {
  params: Promise<{ locale: string }>;
}

// 0215 (Brian 22/12): tiêu đề trang theo ngôn ngữ (trước bản nào cũng tiếng Hàn)
const SIGNUP_TEXT: Record<LocaleCode, { h1: string; sub: string }> = {
  ko: { h1: "회원가입", sub: "CERINS 계정을 만드세요." },
  en: { h1: "Sign Up", sub: "Create your CERINS account." },
  vi: { h1: "Đăng Ký", sub: "Tạo tài khoản CERINS của bạn." },
  ru: { h1: "Регистрация", sub: "Создайте учётную запись CERINS." },
  kk: { h1: "Тіркелу", sub: "CERINS тіркелгісін жасаңыз." },
  zh: { h1: "注册", sub: "创建您的 CERINS 账户。" },
  ja: { h1: "会員登録", sub: "CERINS アカウントを作成してください。" },
};

export async function generateMetadata({ params }: Props): Promise<Metadata> {
  const { locale } = await params;
  const t = SIGNUP_TEXT[(isLocale(locale) ? locale : "ko") as LocaleCode] ?? SIGNUP_TEXT.ko;
  return {
    title: `${t.h1} | CERINS`,
    // 0207: trang đăng nhập/đăng ký không đưa vào kết quả tìm kiếm
    robots: { index: false, follow: true },
  };
}

export default async function SignupPage({ params }: Props) {
  const { locale } = await params;
  if (!isLocale(locale)) notFound();
  const code = locale as LocaleCode;
  const countries = await getEnabledLocales();

  return (
    <div className="min-h-[calc(100vh-8rem)] flex items-center justify-center px-4 py-16 bg-gray-50">
      <div className="w-full max-w-md bg-white border border-gray-200 shadow-md rounded-xl p-8">
        <div className="mb-8 text-center">
          <h1 className="text-2xl font-bold text-(--brand)">{SIGNUP_TEXT[code].h1}</h1>
          <p className="text-sm text-gray-500 mt-1">{SIGNUP_TEXT[code].sub}</p>
        </div>
        <SignupForm
          loginHref={buildLocalizedPath(code, "/login")}
          redirectTo={buildLocalizedPath(code, "/")}
          countries={countries}
        />
      </div>
    </div>
  );
}
