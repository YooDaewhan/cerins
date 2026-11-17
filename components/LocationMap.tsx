import locationsData from "@/data/locations.json";
import LocationGallery from "@/components/LocationGallery";
import DeferredMapFrame from "@/components/DeferredMapFrame";
import type { LocaleCode } from "@/src/lib/types";

type OfficeKey = "kr" | "ru" | "kz" | "uz" | "cn" | "vn" | "in";

interface MapLocation {
  /** Office id — used for labels and display order. */
  key: OfficeKey;
  label: string;
  address: string;
  /** Romanized address shown on non-Korean pages (falls back to `address`). */
  addressIntl?: string;
  tel?: string;
  email?: string;
  /** Optional search query for the map embed; falls back to `address`. */
  query?: string;
  /** Chinese-language query for Baidu Maps — its geocoder doesn't resolve romanized/English addresses. */
  baiduQuery?: string;
  /**
   * Exact iframe URL captured from a live map.baidu.com search (address bar after searching
   * `baiduQuery`). Baidu's `/search/<query>` path alone doesn't reliably trigger the search —
   * it needs `querytype=s`, `wd=`, city code, and viewport params that only a real search run produces.
   */
  baiduEmbedUrl?: string;
  /** Which map service to embed. Defaults to Google Maps. */
  mapProvider?: "google" | "baidu";
  /** Headquarters photos shown next to the map. */
  images?: string[];
  /** Chat apps for this office, e.g. [{ "app": "zalo", "number": "+84 ..." }] */
  messengers?: { app: "whatsapp" | "zalo" | "wechat"; number: string }[];
}

// Display order (matches the footer): Seoul → Moscow → Almaty → Tashkent → Shanghai → Ho Chi Minh City → Gujarat
const ORDER: OfficeKey[] = ["kr", "ru", "kz", "uz", "cn", "vn", "in"];
const locations = ((locationsData.locations ?? []) as MapLocation[])
  .slice()
  .sort((a, b) => ORDER.indexOf(a.key) - ORDER.indexOf(b.key));

// City, country per language; HQ gets a small "(headquarters)" suffix.
const CITY: Record<LocaleCode, Record<OfficeKey, string>> = {
  ko: { kr: "서울, 대한민국", ru: "모스크바, 러시아", kz: "알마티, 카자흐스탄", uz: "타슈켄트, 우즈베키스탄", cn: "상하이, 중국", vn: "호치민, 베트남", in: "구자라트, 인도" },
  en: { kr: "Seoul, Korea", ru: "Moscow, Russia", kz: "Almaty, Kazakhstan", uz: "Tashkent, Uzbekistan", cn: "Shanghai, China", vn: "Ho Chi Minh City, Vietnam", in: "Gujarat, India" },
  ja: { kr: "ソウル, 韓国", ru: "モスクワ, ロシア", kz: "アルマトイ, カザフスタン", uz: "タシケント, ウズベキスタン", cn: "上海, 中国", vn: "ホーチミン, ベトナム", in: "グジャラート, インド" },
  zh: { kr: "首尔, 韩国", ru: "莫斯科, 俄罗斯", kz: "阿拉木图, 哈萨克斯坦", uz: "塔什干, 乌兹别克斯坦", cn: "上海, 中国", vn: "胡志明市, 越南", in: "古吉拉特, 印度" },
  ru: { kr: "Сеул, Корея", ru: "Москва, Россия", kz: "Алматы, Казахстан", uz: "Ташкент, Узбекистан", cn: "Шанхай, Китай", vn: "Хошимин, Вьетнам", in: "Гуджарат, Индия" },
  kk: { kr: "Сеул, Корея", ru: "Мәскеу, Ресей", kz: "Алматы, Қазақстан", uz: "Ташкент, Өзбекстан", cn: "Шанхай, Қытай", vn: "Хошимин, Вьетнам", in: "Гуджарат, Үндістан" },
  vi: { kr: "Seoul, Hàn Quốc", ru: "Moscow, Nga", kz: "Almaty, Kazakhstan", uz: "Tashkent, Uzbekistan", cn: "Thượng Hải, Trung Quốc", vn: "TP. Hồ Chí Minh, Việt Nam", in: "Gujarat, Ấn Độ" },
};
const HQ: Record<LocaleCode, string> = {
  ko: "본사", en: "Headquarters", ja: "本社", zh: "总部", ru: "головной офис", kk: "бас кеңсе", vi: "Trụ sở chính",
};

const MESSENGER: Record<"whatsapp" | "zalo" | "wechat", { label: string; color: string; href: (n: string) => string | null }> = {
  whatsapp: { label: "WhatsApp", color: "#25D366", href: (n) => `https://wa.me/${n.replace(/\D/g, "")}` },
  zalo: { label: "Zalo", color: "#0068FF", href: (n) => `https://zalo.me/${n.replace(/\D/g, "").replace(/^84/, "0")}` },
  wechat: { label: "WeChat", color: "#07C160", href: () => null },
};

const CAPTIONS: Record<
  LocaleCode,
  { tel: string; email: string; photo: string; showMap: string }
> = {
  ko: { tel: "전화", email: "이메일", photo: "사진", showMap: "지도 보기" },
  en: { tel: "Tel.", email: "Email", photo: "Photo", showMap: "Show map" },
  ja: { tel: "電話", email: "メール", photo: "写真", showMap: "地図を表示" },
  zh: { tel: "电话", email: "邮箱", photo: "照片", showMap: "显示地图" },
  ru: { tel: "Тел.", email: "Эл. почта", photo: "Фото", showMap: "Показать карту" },
  kk: { tel: "Тел.", email: "Email", photo: "Сурет", showMap: "Картаны көрсету" },
  vi: { tel: "ĐT.", email: "Email", photo: "Ảnh", showMap: "Xem bản đồ" },
};

function embedUrl(loc: MapLocation) {
  if (loc.mapProvider === "baidu") {
    if (loc.baiduEmbedUrl) return loc.baiduEmbedUrl;
    const q = loc.baiduQuery ?? loc.query ?? loc.address;
    return `https://map.baidu.com/search/${encodeURIComponent(q)}`;
  }
  const q = loc.query ?? loc.address;
  return `https://maps.google.com/maps?q=${encodeURIComponent(q)}&z=16&output=embed`;
}

export default function LocationMap({ locale }: { locale: LocaleCode }) {
  if (locations.length === 0) return null;
  const city = CITY[locale] ?? CITY.en;
  const cap = CAPTIONS[locale];

  return (
    <div className="space-y-12">
      {locations.map((loc, i) => (
        <div key={i}>
          <div className="flex items-center gap-3 mb-4">
            <div className="w-1 h-6 bg-[#c9a84c] rounded" />
            <h2 className="text-xl font-bold text-(--brand)">
              {city[loc.key] ?? loc.label}
              {loc.key === "kr" && (
                <span className="ml-2 text-sm font-semibold text-gray-500">({HQ[locale] ?? HQ.en})</span>
              )}
            </h2>
          </div>

          <div className="pl-4 space-y-1 mb-5 text-gray-600 leading-relaxed">
            <p>{locale === "ko" ? loc.address : (loc.addressIntl ?? loc.address)}</p>
            {(loc.tel || loc.email) && (
              <p className="flex flex-wrap gap-x-6 gap-y-1">
                {loc.tel && (
                  <span>
                    <span className="font-semibold text-(--brand)">{cap.tel}</span>{" "}
                    <a href={`tel:${loc.tel.replace(/\s/g, "")}`} className="hover:text-(--brand)">{loc.tel}</a>
                  </span>
                )}
                {loc.email && (
                  <span>
                    <span className="font-semibold text-(--brand)">{cap.email}</span>{" "}
                    <a href={`mailto:${loc.email}`} className="hover:text-(--brand)">{loc.email}</a>
                  </span>
                )}
              </p>
            )}
            {loc.messengers && loc.messengers.length > 0 && (
              <p className="flex flex-wrap items-center gap-2 pt-1">
                {loc.messengers.map((m, k, all) => {
                  const sameNumber = all.every((x) => x.number === all[0].number);
                  const cfg = MESSENGER[m.app];
                  const href = cfg.href(m.number);
                  const chip = (
                    <span className="inline-block rounded-full px-2.5 py-0.5 text-xs font-semibold text-white" style={{ background: cfg.color }}>
                      {cfg.label}
                    </span>
                  );
                  return (
                    <span key={k} className={`inline-flex items-center gap-1.5 ${sameNumber ? "" : "mr-3"}`}>
                      {href ? <a href={href} target="_blank" rel="noopener">{chip}</a> : chip}
                      {(!sameNumber || k === all.length - 1) && <span className="text-sm ml-1">{m.number}</span>}
                    </span>
                  );
                })}
              </p>
            )}
          </div>

          <div className="pl-4 grid grid-cols-1 md:grid-cols-2 gap-4">
            <div className="rounded-xl overflow-hidden border border-gray-300 shadow-md">
              {loc.mapProvider === "baidu" ? (
                <DeferredMapFrame
                  src={embedUrl(loc)}
                  title={`Map — ${loc.label}`}
                  label={cap.showMap}
                />
              ) : (
                <iframe
                  src={embedUrl(loc)}
                  title={`Map — ${loc.label}`}
                  className="w-full h-80 border-0"
                  loading="lazy"
                  referrerPolicy="no-referrer-when-downgrade"
                  allowFullScreen
                />
              )}
            </div>
            {loc.images && loc.images.length > 0 ? (
              <LocationGallery images={loc.images} alt={loc.label} />
            ) : (
              // ponytail: 사진 넣는 칸 — data/locations.json의 해당 지점에 "images" 배열 추가하면 갤러리로 표시됨
              <div className="rounded-xl overflow-hidden border border-gray-300 shadow-md bg-gray-100 h-80 flex items-center justify-center text-gray-400">
                {cap.photo}
              </div>
            )}
          </div>
        </div>
      ))}
    </div>
  );
}
