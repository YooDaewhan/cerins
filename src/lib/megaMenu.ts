// 0166: menu xổ xuống có hình (kiểu A = Giám Định, kiểu C = Chứng Nhận) – Brian duyệt 18/12/2026.
// Ảnh lấy từ ảnh có sẵn trên web; chữ ô nổi bật 7 ngôn ngữ.
import type { LocaleCode } from "@/src/lib/types";

const H = "/images/hero/";

/** Ảnh đầu cột nhóm Giám Định (khớp theo đường dẫn nhóm). */
export const GROUP_IMAGES: [RegExp, string][] = [
  [/\/inspection\/general-inspection\/supplier-audit-fat/, H + "inspection-factory-audit-2.jpg"],
  [/\/inspection\/general-inspection\/?$/, H + "inspection-pre-shipment-2.jpg"],
  [/\/inspection\/mandatory-inspection\/?$/, H + "inspection-scrap-mo2.jpg"],
  [/\/inspection\/other-inspection\/?$/, H + "inspection-ndt-2.jpg"],
];

/** Ảnh ô từng nước (menu Chứng Nhận), theo slug trang nước. */
export const COUNTRY_IMAGES: Record<string, string> = {
  russia: H + "russia-kremlin.jpg",
  kazakhstan: H + "kazakhstan-astana.jpg",
  uzbekistan: H + "uzbekistan-registan.jpg",
  turkmenistan: H + "turkmenistan-ashgabat.jpg",
  europe: H + "europe-eu.jpg",
  vietnam: H + "vietnam-halong.jpg",
};

/** Ảnh ô nổi bật bên trái. */
export const FEATURE_IMAGES = {
  inspection: H + "inspection-container-1.jpg",
  certification: "/images/services/certification.jpg",
};

/** Số công nhận hiện trên ô nổi bật Chứng Nhận. */
export const ACCR_NUMBERS = ["RA.RU.11НК31", "KZ.O.02.E1097", "KZ.T.04.E1118"];

/** Nhãn trên ô nước: cert = CERINS cấp, plain = tên chứng nhận, support = hỗ trợ (VN). */
export const COUNTRY_TAG: Record<string, { kind: "cert" | "plain" | "support"; key: "cert" | "gostUz" | "tds" | "ce" | "vn" }> = {
  russia: { kind: "cert", key: "cert" },
  kazakhstan: { kind: "cert", key: "cert" },
  uzbekistan: { kind: "plain", key: "gostUz" },
  turkmenistan: { kind: "plain", key: "tds" },
  europe: { kind: "plain", key: "ce" },
  vietnam: { kind: "support", key: "vn" },
};

/** Mã thẻ ở hàng Chứng Nhận Sản Phẩm (neo #id trên trang Chứng Nhận Sản Phẩm). */
export const PRODUCT_CHIPS: { id: string; code: string }[] = [
  { id: "eac", code: "TR CU / EAC" },
  { id: "ex", code: "TR CU Ex" },
  { id: "gost", code: "GOST R · GOST K" },
  { id: "uz", code: "O’zstandart" },
  { id: "ce", code: "CE" },
  { id: "vn", code: "CR" },
];

export interface MegaText {
  inspTitle: string;
  inspDesc: string;
  inspBtn: string;
  certTitle: string;
  certBtn: string;
  tags: Record<"cert" | "gostUz" | "tds" | "ce" | "vn", string>;
}

const VI: MegaText = {
  inspTitle: "Giám định độc lập tại hiện trường",
  inspDesc: "Tổ chức giám định loại A theo ISO/IEC 17020, được ANAB công nhận.",
  inspBtn: "Xem Tất Cả Dịch Vụ Giám Định",
  certTitle: "Tổ chức chứng nhận được công nhận tại Nga và Kazakhstan",
  certBtn: "Xem Tất Cả Thị Trường",
  tags: { cert: "CERINS Cấp Chứng Nhận", gostUz: "Chứng Nhận GOST UZ", tds: "Chứng Nhận TDS", ce: "Dấu CE", vn: "Hỗ Trợ Chứng Nhận Hợp Quy" },
};

const TEXT: Record<LocaleCode, MegaText> = {
  vi: VI,
  en: {
    inspTitle: "Independent on-site inspection",
    inspDesc: "Type A inspection body under ISO/IEC 17020, accredited by ANAB.",
    inspBtn: "View All Inspection Services",
    certTitle: "Accredited certification bodies in Russia and Kazakhstan",
    certBtn: "View All Markets",
    tags: { cert: "Certified By CERINS", gostUz: "GOST UZ Certification", tds: "TDS Certification", ce: "CE Marking", vn: "Conformity Certification Support" },
  },
  ko: {
    inspTitle: "현장 독립 검사",
    inspDesc: "ISO/IEC 17020 A형 검사기관, ANAB 인정.",
    inspBtn: "전체 검사 서비스 보기",
    certTitle: "러시아·카자흐스탄 인정 인증기관",
    certBtn: "전체 시장 보기",
    tags: { cert: "CERINS 직접 인증", gostUz: "GOST UZ 인증", tds: "TDS 인증", ce: "CE 마킹", vn: "적합성 인증 지원" },
  },
  ru: {
    inspTitle: "Независимая инспекция на месте",
    inspDesc: "Инспекционный орган типа A по ISO/IEC 17020, аккредитован ANAB.",
    inspBtn: "Все услуги инспекции",
    certTitle: "Аккредитованные органы по сертификации в России и Казахстане",
    certBtn: "Все рынки",
    tags: { cert: "Сертифицирует CERINS", gostUz: "Сертификация GOST UZ", tds: "Сертификация TDS", ce: "Маркировка CE", vn: "Поддержка сертификации" },
  },
  kk: {
    inspTitle: "Орнында тәуелсіз инспекция",
    inspDesc: "ISO/IEC 17020 бойынша A типті инспекция органы, ANAB аккредиттеген.",
    inspBtn: "Барлық инспекция қызметтері",
    certTitle: "Ресей мен Қазақстандағы аккредиттелген сертификаттау органдары",
    certBtn: "Барлық нарықтар",
    tags: { cert: "CERINS сертификаттайды", gostUz: "GOST UZ сертификаттау", tds: "TDS сертификаттау", ce: "CE таңбалау", vn: "Сертификаттауға қолдау" },
  },
  zh: {
    inspTitle: "独立现场检验",
    inspDesc: "依据 ISO/IEC 17020 的 A 类检验机构，获 ANAB 认可。",
    inspBtn: "查看全部检验服务",
    certTitle: "在俄罗斯和哈萨克斯坦获认可的认证机构",
    certBtn: "查看全部市场",
    tags: { cert: "CERINS发证", gostUz: "GOST UZ 认证", tds: "TDS 认证", ce: "CE 标志", vn: "合规认证支持" },
  },
  ja: {
    inspTitle: "独立した現地検査",
    inspDesc: "ISO/IEC 17020 に基づくタイプA検査機関、ANAB認定。",
    inspBtn: "検査サービス一覧",
    certTitle: "ロシア・カザフスタンで認定を受けた認証機関",
    certBtn: "全市場を見る",
    tags: { cert: "CERINSが認証", gostUz: "GOST UZ 認証", tds: "TDS 認証", ce: "CEマーク", vn: "適合性認証の支援" },
  },
} as Record<LocaleCode, MegaText>;

export function megaText(locale: LocaleCode): MegaText {
  return TEXT[locale] ?? TEXT.en;
}

export function groupImage(href: string): string | null {
  const path = href.split("#")[0];
  for (const [re, img] of GROUP_IMAGES) if (re.test(path)) return img;
  return null;
}

// 0167: trang Chứng Nhận – khung nước có ảnh + nhãn (dùng chung ảnh/nhãn với menu), đoạn mở đầu + nút dịch đủ 7 ngôn ngữ.
const CERT_PAGE: Record<LocaleCode, { intro: string; view: string }> = {
  vi: { intro: "CERINS đồng hành cùng doanh nghiệp xuất khẩu trong chứng nhận sản phẩm bắt buộc tại các thị trường có quản lý. Chọn quốc gia hoặc khu vực bên dưới để xem yêu cầu cụ thể và phạm vi dịch vụ của chúng tôi.", view: "Xem Chi Tiết" },
  en: { intro: "CERINS facilitates mandatory product certification for exporters entering regulated markets worldwide. Select a country or region below to learn about specific requirements and our service scope.", view: "View Details" },
  ko: { intro: "CERINS는 규제 시장에 진출하는 수출 기업의 의무 제품 인증을 지원합니다. 아래에서 국가 또는 지역을 선택하여 구체적인 요구사항과 서비스 범위를 확인하십시오.", view: "자세히 보기" },
  ru: { intro: "CERINS помогает экспортёрам пройти обязательную сертификацию продукции для выхода на регулируемые рынки. Выберите страну или регион ниже, чтобы узнать требования и объём наших услуг.", view: "Подробнее" },
  kk: { intro: "CERINS экспорттаушыларға реттелетін нарықтарға шығу үшін өнімді міндетті сертификаттаудан өтуге көмектеседі. Талаптар мен қызметтеріміздің ауқымын білу үшін төменнен елді немесе өңірді таңдаңыз.", view: "Толығырақ" },
  zh: { intro: "CERINS协助出口企业完成进入受监管市场所需的强制性产品认证。请在下方选择国家或地区，了解具体要求和我们的服务范围。", view: "查看详情" },
  ja: { intro: "CERINSは、規制市場へ輸出する企業の強制製品認証を支援しています。下記から国・地域を選択し、具体的な要件と当社のサービス範囲をご確認ください。", view: "詳細を見る" },
} as Record<LocaleCode, { intro: string; view: string }>;

export function certPageText(locale: LocaleCode) {
  return CERT_PAGE[locale] ?? CERT_PAGE.en;
}
