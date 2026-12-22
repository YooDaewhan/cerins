// 0216 (Brian 22/12): tiêu đề trình duyệt thống nhất đuôi " | CERINS" (trước lẫn "—", "-", "— CERINS News", có trang không có).
// Không đổi CSDL: bỏ đuôi cũ trong meta_title rồi gắn đuôi mới khi hiển thị.
import type { LocaleCode } from "@/src/lib/types";

const OLD_SUFFIX = /\s*[-—–|]\s*CERINS(?:\s+(?:News|FAQ))?\s*$/i;

/** meta_title (hoặc tiêu đề trang nếu trống) + " | CERINS". `extra` (vd. tên nước) chèn trước đuôi nếu chưa có. */
export function brandTitle(raw?: string | null, fallback?: string | null, extra?: string): string | undefined {
  const src = (raw ?? "").trim() || (fallback ?? "").trim();
  if (!src) return undefined;
  if (/^CERINS\b/i.test(src)) return src; // trang chủ: "CERINS — …" giữ nguyên
  let base = src.replace(OLD_SUFFIX, "").trim() || src;
  if (extra && !base.toLowerCase().includes(extra.toLowerCase())) base = `${base} – ${extra}`;
  return `${base} | CERINS`;
}

// Trang con Nga / Kazakhstan trùng tên (TR CU, TR CU Ex, An Toàn Phòng Cháy, Đo Lường…) → thêm tên nước vào tiêu đề
const COUNTRY: Record<string, Record<LocaleCode, string>> = {
  russia: { vi: "Nga", en: "Russia", ko: "러시아", ru: "Россия", kk: "Ресей", zh: "俄罗斯", ja: "ロシア" },
  kazakhstan: { vi: "Kazakhstan", en: "Kazakhstan", ko: "카자흐스탄", ru: "Казахстан", kk: "Қазақстан", zh: "哈萨克斯坦", ja: "カザフスタン" },
};
export function titleCountry(country: string, locale: LocaleCode): string | undefined {
  return COUNTRY[country]?.[locale];
}
