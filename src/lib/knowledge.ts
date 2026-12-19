// "Kiến Thức" (Insights) articles: they live in the news board with category "knowledge".
// kind = loại bài; topics = chủ đề (comma separated, e.g. "TR CU, CE").
import type { LocaleCode } from "@/src/lib/types";

export const KNOWLEDGE_KINDS = ["compare", "standard", "guide", "experience"] as const; // standard: 0179 (Brian 19/12)
export type KnowledgeKind = (typeof KNOWLEDGE_KINDS)[number];

export function isKnowledgeKind(v: unknown): v is KnowledgeKind {
  return typeof v === "string" && (KNOWLEDGE_KINDS as readonly string[]).includes(v);
}

const KIND_LABELS: Record<LocaleCode, Record<KnowledgeKind, string>> = {
  vi: { compare: "So Sánh Kỹ Thuật", standard: "Tìm Hiểu Tiêu Chuẩn", guide: "Hướng Dẫn Thủ Tục", experience: "Chia Sẻ Kinh Nghiệm" },
  en: { compare: "Technical Comparison", standard: "Standards Explained", guide: "Procedure Guide", experience: "Field Experience" },
  ko: { compare: "기술 비교", standard: "표준 해설", guide: "절차 안내", experience: "경험 공유" },
  ru: { compare: "Техническое сравнение", standard: "Разбор стандартов", guide: "Порядок оформления", experience: "Опыт и практика" },
  kk: { compare: "Техникалық салыстыру", standard: "Стандарттарды түсіндіру", guide: "Рәсімдеу тәртібі", experience: "Тәжірибе бөлісу" },
  zh: { compare: "技术对比", standard: "标准解读", guide: "办理指南", experience: "经验分享" },
  ja: { compare: "技術比較", standard: "規格解説", guide: "手続きガイド", experience: "経験の共有" },
};

export function kindLabel(kind: string | null | undefined, locale: LocaleCode): string {
  if (!isKnowledgeKind(kind)) return "";
  return (KIND_LABELS[locale] ?? KIND_LABELS.en)[kind];
}

// 0186 (Brian 19/12): ngành – thay ô Chủ đề ở bộ lọc Kiến Thức (chủ đề giữ làm từ khóa ẩn cho ô tìm kiếm).
export const KNOWLEDGE_INDUSTRIES = ["electrical", "machinery", "medical", "furniture", "textile", "toys", "food", "cosmetics", "materials", "scrap", "management", "regulation"] as const; // 0186a: + materials, scrap; dùng cho mọi tin
export type KnowledgeIndustry = (typeof KNOWLEDGE_INDUSTRIES)[number];
export function isKnowledgeIndustry(v: unknown): v is KnowledgeIndustry {
  return typeof v === "string" && (KNOWLEDGE_INDUSTRIES as readonly string[]).includes(v);
}
const INDUSTRY_LABELS: Record<LocaleCode, Record<KnowledgeIndustry, string>> = {
  vi: { electrical: "Điện – Điện Tử", machinery: "Máy Móc Và Thiết Bị Áp Lực", furniture: "Nội Thất Và Gỗ", textile: "Dệt May", toys: "Đồ Chơi", food: "Thực Phẩm", cosmetics: "Mỹ Phẩm", medical: "Thiết Bị Y Tế", materials: "Vật Liệu Và Hóa Chất", scrap: "Phế Liệu", management: "Hệ Thống Quản Lý", regulation: "Quy Định Thị Trường" },
  en: { electrical: "Electrical & Electronics", machinery: "Machinery & Pressure Equipment", furniture: "Furniture & Wood", textile: "Textiles & Apparel", toys: "Toys", food: "Food", cosmetics: "Cosmetics", medical: "Medical Devices", materials: "Materials & Chemicals", scrap: "Scrap", management: "Management Systems", regulation: "Market Regulations" },
  ko: { electrical: "전기·전자", machinery: "기계·압력장비", furniture: "가구·목재", textile: "섬유·의류", toys: "완구", food: "식품", cosmetics: "화장품", medical: "의료기기", materials: "소재·화학", scrap: "스크랩", management: "경영시스템", regulation: "시장 규제" },
  ru: { electrical: "Электротехника и электроника", machinery: "Машины и оборудование под давлением", furniture: "Мебель и древесина", textile: "Текстиль и одежда", toys: "Игрушки", food: "Пищевая продукция", cosmetics: "Косметика", medical: "Медицинские изделия", materials: "Материалы и химия", scrap: "Лом и отходы", management: "Системы менеджмента", regulation: "Регулирование рынков" },
  kk: { electrical: "Электротехника және электроника", machinery: "Машиналар және қысымдағы жабдық", furniture: "Жиһаз және ағаш", textile: "Тоқыма және киім", toys: "Ойыншықтар", food: "Тамақ өнімдері", cosmetics: "Косметика", medical: "Медициналық бұйымдар", materials: "Материалдар және химия", scrap: "Сынық және қалдықтар", management: "Менеджмент жүйелері", regulation: "Нарықтық реттеу" },
  zh: { electrical: "电气电子", machinery: "机械与承压设备", furniture: "家具与木材", textile: "纺织服装", toys: "玩具", food: "食品", cosmetics: "化妆品", medical: "医疗器械", materials: "材料与化学品", scrap: "废料", management: "管理体系", regulation: "市场法规" },
  ja: { electrical: "電気・電子", machinery: "機械・圧力機器", furniture: "家具・木材", textile: "繊維・衣料", toys: "玩具", food: "食品", cosmetics: "化粧品", medical: "医療機器", materials: "材料・化学品", scrap: "スクラップ", management: "マネジメントシステム", regulation: "市場規制" },
};
export function industryLabel(v: string | null | undefined, locale: LocaleCode): string {
  if (!isKnowledgeIndustry(v)) return "";
  return (INDUSTRY_LABELS[locale] ?? INDUSTRY_LABELS.en)[v];
}
export const INDUSTRY_UI: Record<LocaleCode, { industry: string; search: string }> = {
  vi: { industry: "Ngành", search: "Tìm bài: IEC 60335, pin, dệt may…" },
  en: { industry: "Industry", search: "Search: IEC 60335, battery, textiles…" },
  ko: { industry: "산업", search: "검색: IEC 60335, 배터리, 섬유…" },
  ru: { industry: "Отрасль", search: "Поиск: IEC 60335, батареи, текстиль…" },
  kk: { industry: "Сала", search: "Іздеу: IEC 60335, батарея, тоқыма…" },
  zh: { industry: "行业", search: "搜索：IEC 60335、电池、纺织…" },
  ja: { industry: "業界", search: "検索：IEC 60335、電池、繊維…" },
};

export function parseTopics(raw: string | null | undefined): string[] {
  return (raw ?? "")
    .split(",")
    .map((s) => s.trim())
    .filter(Boolean)
    .slice(0, 8);
}

/** Labels for the news / knowledge list filters and knowledge article extras. */
export const NEWS_UI: Record<
  LocaleCode,
  {
    catKnowledge: string; all: string; type: string; market: string; kind: string; topic: string;
    knowledgeTitle: string; knowledgeLead: string; minRead: (n: number) => string; author: string;
    toc: string; related: string; empty: string; details: string;
    home: string; news: string; relatedNews: string; viewAll: string; ctaTitle: string;
  }
> = {
  vi: { catKnowledge: "Kiến Thức", all: "Tất Cả", type: "Loại tin", market: "Thị trường", kind: "Loại bài", topic: "Chủ đề", knowledgeTitle: "Kiến Thức", knowledgeLead: "So sánh kỹ thuật, tìm hiểu tiêu chuẩn, hướng dẫn thủ tục và chia sẻ kinh nghiệm từ chuyên gia CERINS.", minRead: (n) => `${n} phút đọc`, author: "CERINS Teams", toc: "Mục Lục", related: "Bài Liên Quan", empty: "Chưa có bài viết.", details: "Chi Tiết", home: "Trang Chủ", news: "Tin Tức", relatedNews: "Tin Liên Quan", viewAll: "Xem Tất Cả", ctaTitle: "CERINS đồng hành cùng doanh nghiệp" },
  en: { catKnowledge: "Insights", all: "All", type: "Type", market: "Market", kind: "Article type", topic: "Topic", knowledgeTitle: "Insights", knowledgeLead: "Technical comparisons, standards explained, procedure guides and field experience from CERINS experts.", minRead: (n) => `${n} min read`, author: "CERINS Teams", toc: "Contents", related: "Related Articles", empty: "No articles yet.", details: "Details", home: "Home", news: "News", relatedNews: "Related News", viewAll: "View All", ctaTitle: "CERINS works alongside your business" },
  ko: { catKnowledge: "인사이트", all: "전체", type: "분류", market: "시장", kind: "글 유형", topic: "주제", knowledgeTitle: "인사이트", knowledgeLead: "CERINS 전문가의 기술 비교, 표준 해설, 절차 안내, 경험 공유.", minRead: (n) => `${n}분 읽기`, author: "CERINS Teams", toc: "목차", related: "관련 글", empty: "아직 글이 없습니다.", details: "자세히", home: "홈", news: "뉴스", relatedNews: "관련 뉴스", viewAll: "전체 보기", ctaTitle: "CERINS가 함께합니다" },
  ru: { catKnowledge: "Экспертиза", all: "Все", type: "Тип", market: "Рынок", kind: "Тип статьи", topic: "Тема", knowledgeTitle: "Экспертиза", knowledgeLead: "Технические сравнения, разбор стандартов, порядок оформления и практический опыт экспертов CERINS.", minRead: (n) => `${n} мин чтения`, author: "CERINS Teams", toc: "Содержание", related: "Похожие статьи", empty: "Статей пока нет.", details: "Подробнее", home: "Главная", news: "Новости", relatedNews: "Похожие новости", viewAll: "Все новости", ctaTitle: "CERINS рядом с вашим бизнесом" },
  kk: { catKnowledge: "Білім", all: "Барлығы", type: "Түрі", market: "Нарық", kind: "Мақала түрі", topic: "Тақырып", knowledgeTitle: "Білім", knowledgeLead: "CERINS сарапшыларының техникалық салыстырулары, стандарттарды түсіндіру, рәсімдеу тәртібі және тәжірибесі.", minRead: (n) => `${n} мин оқу`, author: "CERINS Teams", toc: "Мазмұны", related: "Ұқсас мақалалар", empty: "Әзірге мақала жоқ.", details: "Толығырақ", home: "Басты бет", news: "Жаңалықтар", relatedNews: "Ұқсас жаңалықтар", viewAll: "Барлығын көру", ctaTitle: "CERINS бизнесіңізбен бірге" },
  zh: { catKnowledge: "专业知识", all: "全部", type: "类别", market: "市场", kind: "文章类型", topic: "主题", knowledgeTitle: "专业知识", knowledgeLead: "来自 CERINS 专家的技术对比、标准解读、办理指南与经验分享。", minRead: (n) => `阅读约 ${n} 分钟`, author: "CERINS Teams", toc: "目录", related: "相关文章", empty: "暂无文章。", details: "详情", home: "首页", news: "新闻", relatedNews: "相关新闻", viewAll: "查看全部", ctaTitle: "CERINS 与企业同行" },
  ja: { catKnowledge: "ナレッジ", all: "すべて", type: "種類", market: "市場", kind: "記事の種類", topic: "テーマ", knowledgeTitle: "ナレッジ", knowledgeLead: "CERINSの専門家による技術比較、規格解説、手続きガイド、経験の共有。", minRead: (n) => `${n}分で読めます`, author: "CERINS Teams", toc: "目次", related: "関連記事", empty: "まだ記事はありません。", details: "詳細", home: "ホーム", news: "ニュース", relatedNews: "関連ニュース", viewAll: "すべて見る", ctaTitle: "CERINSが企業に寄り添います" },
};

/** Reading time from HTML (about 200 words / 500 CJK characters per minute). */
export function readingMinutes(html: string, locale: LocaleCode): number {
  const text = (html || "").replace(/<[^>]+>/g, " ");
  if (locale === "zh" || locale === "ja") return Math.max(1, Math.round(text.replace(/\s/g, "").length / 500));
  return Math.max(1, Math.round(text.split(/\s+/).filter(Boolean).length / 200));
}

/** Ngày đăng: dd/mm/yyyy (ko/zh/ja: yyyy.mm.dd) */
export function fmtNewsDate(d: string, locale: LocaleCode): string {
  const m = /^(\d{4})-(\d{2})-(\d{2})/.exec(d || "");
  if (!m) return d;
  return locale === "ko" || locale === "zh" || locale === "ja" ? `${m[1]}.${m[2]}.${m[3]}` : `${m[3]}/${m[2]}/${m[1]}`;
}
