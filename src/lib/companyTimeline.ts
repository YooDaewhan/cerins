// Mốc phát triển CERINS (trang Giới Thiệu CERINS, phía dưới đoạn giới thiệu). Năm do Brian cung cấp 06/12/2026;
// 0152b: thêm Kazakhstan 02/06/2015, Uzbekistan 27/06/2016 (Brian 15/12); chưa có mô tả chi tiết từng mốc – chỉ ghi tên đơn vị; trong vòng tròn là cờ nước (0094).
import type { LocaleCode } from "@/src/lib/types";

type Key = "ru" | "kr" | "kz" | "cn" | "uz" | "vn" | "in";
// flag = file cờ trong public/flags/ (SVG tự vẽ).
export const TIMELINE: { year: number; key: Key; flag: string }[] = [
  { year: 1994, key: "ru", flag: "ru" },
  { year: 2006, key: "kr", flag: "kr" },
  { year: 2015, key: "kz", flag: "kz" }, // 02/06/2015 (Brian 15/12)
  { year: 2016, key: "cn", flag: "cn" },
  { year: 2016, key: "uz", flag: "uz" }, // 27/06/2016 (Brian 15/12)
  { year: 2024, key: "vn", flag: "vn" },
  { year: 2025, key: "in", flag: "in" },
];

const T: Record<string, { title: string; names: Record<Key, string>; cities: Record<Key, string> }> = {
  vi: { title: "Lịch Sử Phát Triển", names: { kz: "CERINS Kazakhstan", uz: "CERINS Uzbekistan", ru: "CERINS Nga", kr: "CERINS Hàn Quốc", cn: "CERINS Thượng Hải", vn: "CERINS Việt Nam", in: "CERINS Ấn Độ" }, cities: { kz: "Almaty", uz: "Tashkent", ru: "Moscow", kr: "Seoul", cn: "Thượng Hải", vn: "TP. Hồ Chí Minh", in: "Gujarat" } },
  en: { title: "Company Timeline", names: { kz: "CERINS Kazakhstan", uz: "CERINS Uzbekistan", ru: "CERINS Russia", kr: "CERINS Korea", cn: "CERINS Shanghai", vn: "CERINS Vietnam", in: "CERINS India" }, cities: { kz: "Almaty", uz: "Tashkent", ru: "Moscow", kr: "Seoul", cn: "Shanghai", vn: "Ho Chi Minh City", in: "Gujarat" } },
  ko: { title: "회사 연혁", names: { kz: "CERINS 카자흐스탄", uz: "CERINS 우즈베키스탄", ru: "CERINS 러시아", kr: "CERINS 한국", cn: "CERINS 상하이", vn: "CERINS 베트남", in: "CERINS 인도" }, cities: { kz: "알마티", uz: "타슈켄트", ru: "모스크바", kr: "서울", cn: "상하이", vn: "호찌민", in: "구자라트" } },
  ru: { title: "История Компании", names: { kz: "CERINS Казахстан", uz: "CERINS Узбекистан", ru: "CERINS Россия", kr: "CERINS Корея", cn: "CERINS Шанхай", vn: "CERINS Вьетнам", in: "CERINS Индия" }, cities: { kz: "Алматы", uz: "Ташкент", ru: "Москва", kr: "Сеул", cn: "Шанхай", vn: "Хошимин", in: "Гуджарат" } },
  kk: { title: "Компания Тарихы", names: { kz: "CERINS Қазақстан", uz: "CERINS Өзбекстан", ru: "CERINS Ресей", kr: "CERINS Корея", cn: "CERINS Шанхай", vn: "CERINS Вьетнам", in: "CERINS Үндістан" }, cities: { kz: "Алматы", uz: "Ташкент", ru: "Мәскеу", kr: "Сеул", cn: "Шанхай", vn: "Хошимин", in: "Гуджарат" } },
  zh: { title: "发展历程", names: { kz: "CERINS 哈萨克斯坦", uz: "CERINS 乌兹别克斯坦", ru: "CERINS 俄罗斯", kr: "CERINS 韩国", cn: "CERINS 上海", vn: "CERINS 越南", in: "CERINS 印度" }, cities: { kz: "阿拉木图", uz: "塔什干", ru: "莫斯科", kr: "首尔", cn: "上海", vn: "胡志明市", in: "古吉拉特" } },
  ja: { title: "沿革", names: { kz: "CERINS カザフスタン", uz: "CERINS ウズベキスタン", ru: "CERINS ロシア", kr: "CERINS 韓国", cn: "CERINS 上海", vn: "CERINS ベトナム", in: "CERINS インド" }, cities: { kz: "アルマトイ", uz: "タシケント", ru: "モスクワ", kr: "ソウル", cn: "上海", vn: "ホーチミン", in: "グジャラート" } },
};

export function timelineText(locale: LocaleCode) {
  return T[locale] ?? T.en;
}
