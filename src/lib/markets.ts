// 뉴스 시장(국가/지역) 태그 — Thị trường của bài tin. 글 단위(모든 언어판 동일).
import type { LocaleCode } from "@/src/lib/types";

export const NEWS_MARKETS = ["vn", "ru", "kz", "uz", "in", "cn", "kr", "jp", "us", "sa", "uk", "id", "th", "ch", "eu", "global"] as const;
export type NewsMarket = (typeof NEWS_MARKETS)[number];

const L: Record<NewsMarket, Record<string, string>> = {
  vn: { vi: "Việt Nam", en: "Vietnam", ko: "베트남", ru: "Вьетнам", kk: "Вьетнам", zh: "越南", ja: "ベトナム" },
  ru: { vi: "Nga / EAEU", en: "Russia / EAEU", ko: "러시아 / EAEU", ru: "Россия / ЕАЭС", kk: "Ресей / ЕАЭО", zh: "俄罗斯 / 欧亚经济联盟", ja: "ロシア / EAEU" },
  kz: { vi: "Kazakhstan", en: "Kazakhstan", ko: "카자흐스탄", ru: "Казахстан", kk: "Қазақстан", zh: "哈萨克斯坦", ja: "カザフスタン" },
  uz: { vi: "Uzbekistan", en: "Uzbekistan", ko: "우즈베키스탄", ru: "Узбекистан", kk: "Өзбекстан", zh: "乌兹别克斯坦", ja: "ウズベキスタン" },
  in: { vi: "Ấn Độ", en: "India", ko: "인도", ru: "Индия", kk: "Үндістан", zh: "印度", ja: "インド" },
  cn: { vi: "Trung Quốc", en: "China", ko: "중국", ru: "Китай", kk: "Қытай", zh: "中国", ja: "中国" },
  kr: { vi: "Hàn Quốc", en: "Korea", ko: "한국", ru: "Корея", kk: "Корея", zh: "韩国", ja: "韓国" },
  jp: { vi: "Nhật Bản", en: "Japan", ko: "일본", ru: "Япония", kk: "Жапония", zh: "日本", ja: "日本" },
  us: { vi: "Mỹ", en: "USA", ko: "미국", ru: "США", kk: "АҚШ", zh: "美国", ja: "米国" },
  sa: { vi: "Ả Rập Xê Út", en: "Saudi Arabia", ko: "사우디아라비아", ru: "Саудовская Аравия", kk: "Сауд Арабиясы", zh: "沙特阿拉伯", ja: "サウジアラビア" },
  uk: { vi: "Anh", en: "UK", ko: "영국", ru: "Великобритания", kk: "Ұлыбритания", zh: "英国", ja: "英国" },
  id: { vi: "Indonesia", en: "Indonesia", ko: "인도네시아", ru: "Индонезия", kk: "Индонезия", zh: "印度尼西亚", ja: "インドネシア" },
  th: { vi: "Thái Lan", en: "Thailand", ko: "태국", ru: "Таиланд", kk: "Тайланд", zh: "泰国", ja: "タイ" },
  ch: { vi: "Thụy Sĩ", en: "Switzerland", ko: "스위스", ru: "Швейцария", kk: "Швейцария", zh: "瑞士", ja: "スイス" },
  eu: { vi: "EU", en: "EU", ko: "EU", ru: "ЕС", kk: "ЕО", zh: "欧盟", ja: "EU" },
  global: { vi: "Quốc tế", en: "Global", ko: "국제", ru: "Международные", kk: "Халықаралық", zh: "国际", ja: "国際" },
};

export function isNewsMarket(v: unknown): v is NewsMarket {
  return typeof v === "string" && (NEWS_MARKETS as readonly string[]).includes(v);
}

export function marketLabel(m: string | null | undefined, locale: LocaleCode | string): string {
  if (!isNewsMarket(m)) return "";
  return L[m][locale] ?? L[m].en;
}

/** Danh sách tin: tiêu đề đã có nhãn nước → bỏ "Tên nước:" ở đầu khi hiển thị (không đổi CSDL). */
export function stripMarketPrefix(title: string, label: string): string {
  if (!label) return title;
  const t = title.trimStart();
  if (t.toLocaleLowerCase().startsWith(label.toLocaleLowerCase())) {
    const rest = t.slice(label.length);
    const m = rest.match(/^\s*[:：]\s*/);
    if (m) {
      // Viết hoa chữ đầu phần còn lại (vd RU "Вьетнам: товары…" → "Товары…")
      const r = rest.slice(m[0].length);
      return r.charAt(0).toLocaleUpperCase() + r.slice(1);
    }
  }
  return title;
}
