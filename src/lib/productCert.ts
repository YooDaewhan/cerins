// Trang tổng hợp Chứng Nhận › Theo Loại Dịch Vụ › Chứng Nhận Sản Phẩm (/certification/product-certification).
// Mô tả thẻ lấy nguyên văn từ thẻ dịch vụ trên trang các nước (productCertCards.ts); tên nước lấy từ tiêu đề trang nước.
import type { LocaleCode } from "@/src/lib/types";

export type PcRegion = "cis" | "eu" | "asia";
export type PcRole = "cert" | "consult" | null;

export interface PcCard {
  id: string; // neo #id – menu trỏ tới
  code: string; // chữ lớn trên thẻ
  region: PcRegion;
  role: PcRole;
  /** Tên thẻ: lấy từ thẻ dịch vụ (svc) hoặc chữ riêng (key trong PcText.names) */
  name: { svc: string } | { text: keyof PcText["names"] };
  /** Mô tả: thẻ dịch vụ, hoặc mô tả trang nước (meta_description) */
  desc: { svc: string } | { country: string };
  /** Thị trường: slug trang nước; eaeu = thêm "các nước EAEU" */
  markets: string[];
  eaeu?: boolean;
  /** Link: tới trang dịch vụ (nhãn = tên thẻ dịch vụ, hoặc tên nước khi byCountry) hoặc trang nước */
  links: ({ svc: string; path: string; byCountry?: string } | { country: string })[];
}

export const PC_CARDS: PcCard[] = [
  {
    id: "eac", code: "EAC", region: "cis", role: "cert",
    name: { svc: "russia-trcu" }, desc: { svc: "russia-trcu" }, markets: ["russia", "kazakhstan"], eaeu: true,
    links: [
      { svc: "russia-trcu", path: "russia/russia-trcu", byCountry: "russia" },
      { svc: "russia-trcu", path: "kazakhstan/kazakhstan-trcu", byCountry: "kazakhstan" },
    ],
  },
  {
    id: "ex", code: "Ex", region: "cis", role: "cert",
    name: { svc: "russia-trcu-ex" }, desc: { svc: "russia-trcu-ex" }, markets: ["russia", "kazakhstan"], eaeu: true,
    links: [
      { svc: "russia-trcu-ex", path: "russia/russia-trcu-ex", byCountry: "russia" },
      { svc: "russia-trcu-ex", path: "kazakhstan/kazakhstan-trcu-ex", byCountry: "kazakhstan" },
    ],
  },
  {
    id: "gost", code: "GOST", region: "cis", role: "cert",
    name: { text: "gost" }, desc: { svc: "russia-gost-r" }, markets: ["russia", "kazakhstan"],
    links: [
      { svc: "russia-gost-r", path: "russia/russia-gost-r" },
      { svc: "kazakhstan-gost-k", path: "kazakhstan/kazakhstan-gost-k" },
    ],
  },
  {
    id: "uz", code: "UZ", region: "cis", role: null,
    name: { text: "uz" }, desc: { country: "uzbekistan" }, markets: ["uzbekistan"],
    links: [{ country: "uzbekistan" }],
  },
  {
    id: "ce", code: "CE", region: "eu", role: "consult",
    name: { text: "ce" }, desc: { svc: "cemark" }, markets: ["europe"],
    links: [
      { svc: "cemark", path: "europe/cemark" },
      { svc: "eu-technical-file", path: "europe/eu-technical-file" },
    ],
  },
  {
    id: "ccc", code: "CCC", region: "asia", role: "consult",
    name: { text: "ccc" }, desc: { svc: "ccc" }, markets: ["china"],
    links: [{ svc: "ccc", path: "china/ccc" }],
  },
  {
    id: "bis", code: "BIS", region: "asia", role: "consult",
    name: { text: "bis" }, desc: { svc: "india-bis-isi" }, markets: ["indiacerti"],
    links: [
      { svc: "india-bis-isi", path: "indiacerti/india-bis-isi" },
      { svc: "india-bis-crs", path: "indiacerti/india-bis-crs" },
    ],
  },
  {
    id: "vn", code: "CR", region: "asia", role: "consult",
    name: { text: "vn" }, desc: { svc: "vietnam-lotrinh" }, markets: ["vietnam"],
    links: [
      { svc: "vietnam-lotrinh", path: "vietnam/vietnam-lotrinh" },
      { svc: "vietnam-lotrinh-hopchuan", path: "vietnam/vietnam-lotrinh-hopchuan" },
      { svc: "vietnam-cr", path: "vietnam/vietnam-cr" },
    ],
  },
];

/** Bảng chuyên ngành: tên = thẻ dịch vụ trang Nga; nút = tên nước. */
export const PC_SPECIAL: { svc: string; links: { country: string; path: string }[] }[] = [
  { svc: "russia-ise", links: [{ country: "russia", path: "russia/russia-ise" }, { country: "kazakhstan", path: "kazakhstan/kazakhstan-ise-k" }] },
  { svc: "russia-fire-safety", links: [{ country: "russia", path: "russia/russia-fire-safety" }, { country: "kazakhstan", path: "kazakhstan/kazakhstan-fire-safety-k" }] },
  { svc: "russia-metrology", links: [{ country: "russia", path: "russia/russia-metrology" }, { country: "kazakhstan", path: "kazakhstan/kazakhstan-metrology-k" }] },
  { svc: "russia-hygiene", links: [{ country: "russia", path: "russia/russia-hygiene" }] },
  { svc: "russia-medical", links: [{ country: "russia", path: "russia/russia-medical" }] },
];

export const PC_COUNTRIES = ["russia", "kazakhstan", "uzbekistan", "europe", "china", "indiacerti", "vietnam"];

export interface PcText {
  title: string;
  intro: string;
  all: string;
  regions: Record<PcRegion, string>;
  roleCert: string;
  roleConsult: string;
  eaeu: string;
  specEyebrow: string;
  specTitle: string;
  colProc: string;
  colMarket: string;
  names: { gost: string; uz: string; ce: string; ccc: string; bis: string; vn: string };
}

const PC_TEXT: Record<string, PcText> = {
  vi: {
    title: "Chứng Nhận Sản Phẩm",
    intro: "Các loại chứng nhận sản phẩm bắt buộc theo từng thị trường mà CERINS cấp chứng nhận hoặc tư vấn.",
    all: "Tất Cả",
    regions: { cis: "CIS", eu: "Châu Âu", asia: "Châu Á" },
    roleCert: "CERINS Cấp Chứng Nhận",
    roleConsult: "Tư Vấn",
    eaeu: "các nước EAEU",
    specEyebrow: "Chuyên Ngành",
    specTitle: "Chứng Nhận Và Đăng Ký Chuyên Ngành",
    colProc: "Thủ Tục",
    colMarket: "Thị Trường",
    names: { gost: "GOST R · GOST K", uz: "O’zstandart", ce: "Dấu CE", ccc: "CCC", bis: "BIS – Dấu ISI · CRS", vn: "Hợp Quy · Hợp Chuẩn" },
  },
  en: {
    title: "Product Certification",
    intro: "Mandatory product certification by market, issued or consulted on by CERINS.",
    all: "All",
    regions: { cis: "CIS", eu: "Europe", asia: "Asia" },
    roleCert: "Certified By CERINS",
    roleConsult: "Consulting",
    eaeu: "EAEU member states",
    specEyebrow: "Sector-Specific",
    specTitle: "Sector-Specific Certification And Registration",
    colProc: "Procedure",
    colMarket: "Market",
    names: { gost: "GOST R · GOST K", uz: "O’zstandart", ce: "CE Marking", ccc: "CCC", bis: "BIS – ISI Mark · CRS", vn: "Conformity · Standard Certification" },
  },
  ko: {
    title: "제품 인증",
    intro: "CERINS가 직접 인증하거나 컨설팅하는 시장별 의무 제품 인증입니다.",
    all: "전체",
    regions: { cis: "CIS", eu: "유럽", asia: "아시아" },
    roleCert: "CERINS 직접 인증",
    roleConsult: "컨설팅",
    eaeu: "EAEU 회원국",
    specEyebrow: "분야별",
    specTitle: "분야별 인증 및 등록",
    colProc: "절차",
    colMarket: "시장",
    names: { gost: "GOST R · GOST K", uz: "O’zstandart", ce: "CE 마킹", ccc: "CCC", bis: "BIS – ISI 마크 · CRS", vn: "적합성 인증 · 표준 인증" },
  },
  zh: {
    title: "产品认证",
    intro: "按市场划分的强制性产品认证，由CERINS发证或提供咨询。",
    all: "全部",
    regions: { cis: "独联体", eu: "欧洲", asia: "亚洲" },
    roleCert: "CERINS发证",
    roleConsult: "咨询",
    eaeu: "EAEU成员国",
    specEyebrow: "专项",
    specTitle: "专项认证与注册",
    colProc: "程序",
    colMarket: "市场",
    names: { gost: "GOST R · GOST K", uz: "O’zstandart", ce: "CE标志", ccc: "CCC", bis: "BIS – ISI标志 · CRS", vn: "技术法规符合性 · 标准符合性认证" },
  },
  ru: {
    title: "Сертификация продукции",
    intro: "Обязательная сертификация продукции по рынкам, которую CERINS проводит сама или по которой консультирует.",
    all: "Все",
    regions: { cis: "СНГ", eu: "Европа", asia: "Азия" },
    roleCert: "Сертифицирует CERINS",
    roleConsult: "Консалтинг",
    eaeu: "страны ЕАЭС",
    specEyebrow: "Отраслевые",
    specTitle: "Отраслевая сертификация и регистрация",
    colProc: "Процедура",
    colMarket: "Рынок",
    names: { gost: "ГОСТ Р · ГОСТ К", uz: "O’zstandart", ce: "Маркировка CE", ccc: "CCC", bis: "BIS – знак ISI · CRS", vn: "Сертификация соответствия · стандартам" },
  },
  kk: {
    title: "Өнімді сертификаттау",
    intro: "CERINS өзі сертификаттайтын немесе кеңес беретін нарықтар бойынша міндетті өнім сертификаттауы.",
    all: "Барлығы",
    regions: { cis: "ТМД", eu: "Еуропа", asia: "Азия" },
    roleCert: "CERINS сертификаттайды",
    roleConsult: "Кеңес беру",
    eaeu: "ЕАЭО елдері",
    specEyebrow: "Салалық",
    specTitle: "Салалық сертификаттау және тіркеу",
    colProc: "Рәсім",
    colMarket: "Нарық",
    names: { gost: "ГОСТ Р · ГОСТ К", uz: "O’zstandart", ce: "CE таңбалауы", ccc: "CCC", bis: "BIS – ISI белгісі · CRS", vn: "Сәйкестік · стандарт сертификаттауы" },
  },
  ja: {
    title: "製品認証",
    intro: "CERINSが認証を発行、またはコンサルティングを行う市場別の強制製品認証です。",
    all: "すべて",
    regions: { cis: "CIS", eu: "欧州", asia: "アジア" },
    roleCert: "CERINSが認証",
    roleConsult: "コンサルティング",
    eaeu: "EAEU加盟国",
    specEyebrow: "分野別",
    specTitle: "分野別の認証と登録",
    colProc: "手続き",
    colMarket: "市場",
    names: { gost: "GOST R · GOST K", uz: "O’zstandart", ce: "CEマーキング", ccc: "CCC", bis: "BIS – ISIマーク · CRS", vn: "適合性認証 · 規格認証" },
  },
};

export function pcText(locale: LocaleCode): PcText {
  return PC_TEXT[locale] ?? PC_TEXT.en;
}
