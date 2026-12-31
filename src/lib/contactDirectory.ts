// 0271: danh bạ văn phòng dùng chung cho trang Liên Hệ và popup Liên Hệ (ContactModal).
// 0213 (Brian 22/12): email mọi văn phòng = inquiry@cerins.net; Ấn Độ không ghi dòng email (bỏ "(sắp có)").
// Email/điện thoại chung mọi ngôn ngữ, tên văn phòng theo ngôn ngữ; thứ tự OFFICE_NAMES khớp CONTACT_DIRECTORY.
import type { LocaleCode } from "@/src/lib/types";

export const CONTACT_DIRECTORY = [
  { email: "inquiry@cerins.net", tel: "+82 2 337 4611" },
  { email: "inquiry@cerins.net", tel: "+7 499 957 84 05" },
  { email: "inquiry@cerins.net", tel: "+7 727 220 68 25" },
  { email: null, tel: "+91 9033 790 007" },
  { email: "inquiry@cerins.net", tel: "+84 28 3620 2526" },
  { email: "inquiry@cerins.net", tel: "+86 21 5039 0399" },
  { email: "inquiry@cerins.net", tel: "+998 95 194 3747" },
];

export const OFFICE_NAMES: Record<LocaleCode, string[]> = {
  ko: ["본사", "러시아", "카자흐스탄", "인도", "베트남", "중국", "우즈베키스탄"],
  en: ["Head Office", "CERINS Russia", "CERINS Kazakhstan", "CERINS India", "CERINS Vietnam", "CERINS China", "CERINS Uzbekistan"],
  ja: ["本社", "セリンス ロシア", "セリンス カザフスタン", "セリンス インド", "セリンス ベトナム", "セリンス 中国", "セリンス ウズベキスタン"],
  zh: ["总部", "俄罗斯 CERINS", "哈萨克斯坦 CERINS", "印度 CERINS", "越南 CERINS", "中国 CERINS", "乌兹别克斯坦 CERINS"],
  ru: ["Головной офис", "СЕРИНС Россия", "СЕРИНС Казахстан", "СЕРИНС Индия", "СЕРИНС Вьетнам", "СЕРИНС Китай", "СЕРИНС Узбекистан"],
  kk: ["Бас кеңсе", "CERINS Ресей", "CERINS Қазақстан", "CERINS Үндістан", "CERINS Вьетнам", "CERINS Қытай", "CERINS Өзбекстан"],
  vi: ["Trụ sở chính", "CERINS Nga", "CERINS Kazakhstan", "CERINS Ấn Độ", "CERINS Việt Nam", "CERINS Trung Quốc", "CERINS Uzbekistan"],
};

export const REGIONAL_OFFICES: Record<LocaleCode, string> = {
  ko: "지역 사무소",
  en: "Regional Offices",
  ja: "地域事務所",
  zh: "地区办事处",
  ru: "Региональные офисы",
  kk: "Аймақтық кеңселер",
  vi: "Văn phòng khu vực",
};
