"use client";

import { usePathname } from "next/navigation";

/** Câu lớn ở dải "Sẵn sàng bắt đầu?" cuối trang.
 *  Trang Giám Định dùng câu riêng; 2 trang máy móc / dây chuyền cũ nhập khẩu Việt Nam (tiếng Việt) có câu riêng nữa.
 *  Các trang khác giữ câu chung + chữ CERINS. */
const INSPECTION_TAGLINE: Record<string, string> = {
  vi: "Cần Giám Định Cho Lô Hàng Của Bạn?",
  en: "Need An Inspection For Your Shipment?",
  ko: "화물 검사가 필요하신가요?",
  zh: "您的货物需要检验吗？",
  ru: "Нужна инспекция вашей партии?",
  kk: "Жүкке инспекция қажет пе?",
  ja: "貨物の検査が必要ですか？",
};
const USED_MACHINERY_TAGLINE_VI = "Cần Tư Vấn Nhập Khẩu Và Giám Định Máy Móc Cũ Vào Việt Nam?";

export default function FooterTagline({ locale, tagline }: { locale: string; tagline: string }) {
  const path = usePathname() || "";
  if (/\/inspection(\/|$)/.test(path)) {
    const used = /\/inspection\/mandatory-inspection\/vietnam-used-(machinery|production-line)(\/|$)/.test(path);
    const text = used && locale === "vi" ? USED_MACHINERY_TAGLINE_VI : INSPECTION_TAGLINE[locale] ?? INSPECTION_TAGLINE.en;
    return <h3 className="text-xl sm:text-2xl font-bold">{text}</h3>;
  }
  return (
    <h3 className="text-xl sm:text-2xl font-bold">
      {tagline} <span className="text-[#ff5a7a]">CERINS</span>
    </h3>
  );
}
