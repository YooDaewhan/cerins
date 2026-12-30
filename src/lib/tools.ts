// 0259 (Brian 30/12): trang "Công Cụ Tra Cứu" (/vi/tools, /en/tools) + trang riêng từng công cụ (/vi/tools/<slug>).
// Thêm công cụ mới: thêm 1 mục vào TOOLS (file công cụ đặt trong public/tools/...). Giao diện không phải sửa.
// Chỉ VI và EN (các công cụ có 2 ngôn ngữ này); ngôn ngữ khác trả 404 và ẩn khỏi menu (LOCALE_ONLY_PAGES "tools").
import type { LocaleCode } from "@/src/lib/types";

export type ToolLocale = "vi" | "en";
export const TOOL_LOCALES: ToolLocale[] = ["vi", "en"];
export const isToolLocale = (l: string): l is ToolLocale => l === "vi" || l === "en";

export type ToolIcon = "cbam" | "cost" | "eudr" | "container" | "furniture";
export type ToolMarket = "eu" | "global";

type T<V = string> = Record<ToolLocale, V>;

export interface ToolDef {
  slug: string; // /vi/tools/<slug> – không trùng thư mục public/tools/<...> vì có tiền tố ngôn ngữ
  file: string; // file công cụ trong public (nhúng bằng iframe, ?lang=vi|en)
  height: number; // chiều cao khung ban đầu (công cụ tự báo chiều cao thật)
  icon: ToolIcon;
  market: ToolMarket;
  updated: string; // YYYY-MM-DD – ngày dữ liệu/công cụ cập nhật
  isNew?: boolean;
  requiresPost?: string; // chỉ hiện khi bài tin này đã đăng (ở bất kỳ ngôn ngữ nào)
  name: T;
  desc: T;
  steps: T<string[]>;
  source: T;
  articles?: string[]; // slug bài tin liên quan (chỉ hiện bài đã đăng ở ngôn ngữ đang xem)
  services?: { path: string; label: T }[];
}

export const TOOLS: ToolDef[] = [
  {
    slug: "cbam",
    file: "/tools/cbam/cong-cu-cbam.html",
    height: 460,
    icon: "cbam",
    market: "eu",
    updated: "2026-12-22",
    name: { vi: "Kiểm Tra Nhanh CBAM", en: "CBAM Quick Check" },
    desc: {
      vi: "Trả lời vài câu hỏi để biết hàng của bạn có thuộc CBAM không và cần chuẩn bị những gì.",
      en: "Answer a few questions to see whether your goods fall under CBAM and what you need to prepare.",
    },
    steps: {
      vi: [
        "Chọn nhóm hàng bán sang EU hoặc nhập mã HS (ít nhất 4 số).",
        "Cho biết khách hàng EU có nhập trên 50 tấn hàng CBAM mỗi năm không.",
        "Đánh dấu những số liệu nhà máy đã có, xem việc cần làm tiếp và tải danh sách về.",
      ],
      en: [
        "Choose the product group you sell to the EU or enter the HS code (at least 4 digits).",
        "Say whether your EU customer imports over 50 tonnes of CBAM goods a year.",
        "Tick the data your factory already has, see the next steps and download the list.",
      ],
    },
    source: {
      vi: "Danh mục theo Phụ lục I Quy định (EU) 2023/956, bản hợp nhất 20/10/2025.",
      en: "List based on Annex I of Regulation (EU) 2023/956, consolidated version of 20 October 2025.",
    },
    articles: ["cbam-mau-bao-cao-phat-thai-moi-2026", "cbam-tinh-chi-phi-gia-tri-mac-dinh"],
  },
  {
    slug: "cbam-chi-phi",
    file: "/tools/cbam/cong-cu-chi-phi-cbam.html",
    height: 1720,
    icon: "cost",
    market: "eu",
    updated: "2026-12-30",
    requiresPost: "cbam-tinh-chi-phi-gia-tri-mac-dinh",
    name: { vi: "Tính Chi Phí CBAM", en: "CBAM Cost Calculator" },
    desc: {
      vi: "Ước tính số tiền CBAM khách EU phải trả cho mỗi tấn hàng, theo giá trị mặc định của EU.",
      en: "Estimate the CBAM cost your EU customer pays per tonne of goods, based on EU default values.",
    },
    steps: {
      vi: [
        "Chọn mặt hàng và nước sản xuất.",
        "Nhập số tấn bán sang EU mỗi năm và giá chứng chỉ.",
        "Xem chi phí mỗi tấn, cả lô, theo từng năm và so sánh với các nước khác.",
      ],
      en: [
        "Choose the product and the country of production.",
        "Enter the tonnes sold to the EU per year and the certificate price.",
        "See the cost per tonne, for the full volume, year by year and against other countries.",
      ],
    },
    source: {
      vi: "Giá trị mặc định theo Quy định thực thi (EU) 2026/1740; phần được trừ theo Quy định thực thi (EU) 2025/2620.",
      en: "Default values from Implementing Regulation (EU) 2026/1740; deduction from Implementing Regulation (EU) 2025/2620.",
    },
    articles: ["cbam-tinh-chi-phi-gia-tri-mac-dinh", "cbam-mau-bao-cao-phat-thai-moi-2026"],
  },
  {
    slug: "eudr",
    file: "/tools/eudr/cong-cu-eudr.html",
    height: 980,
    icon: "eudr",
    market: "eu",
    updated: "2026-12-24",
    name: { vi: "Kiểm Tra Tọa Độ Lô Đất EUDR", en: "EUDR Plot Coordinate Check" },
    desc: {
      vi: "Kiểm tra tọa độ lô đất trồng có đúng định dạng EUDR yêu cầu trước khi gửi cho khách EU.",
      en: "Check that plot coordinates meet the EUDR format before you send them to your EU customer.",
    },
    steps: {
      vi: [
        "Nhập mã HS để xem hàng có thuộc EUDR không.",
        "Dán tọa độ hoặc tải file lên (Excel, CSV, GeoJSON, KML, KMZ).",
        "Xem lô nào cần sửa, rồi tải file GeoJSON và phiếu kiểm tra.",
      ],
      en: [
        "Enter the HS code to see whether the goods fall under the EUDR.",
        "Paste coordinates or upload a file (Excel, CSV, GeoJSON, KML, KMZ).",
        "See which plots need fixing, then download the GeoJSON file and the check report.",
      ],
    },
    source: {
      vi: "Theo Quy định (EU) 2023/1115 và danh mục sửa đổi bởi Quy định ủy quyền (EU) 2026/2102.",
      en: "Based on Regulation (EU) 2023/1115 and the product list amended by Delegated Regulation (EU) 2026/2102.",
    },
    articles: ["eudr-chong-pha-rung-go-ca-phe-cao-su-30-12-2026"],
  },
  {
    // 0260 (Brian 30/12): đưa lên ngay, không chờ bài en-581-2026-ban-ghe-ngoai-troi (bài chưa cài; link bài tự hiện khi đăng)
    slug: "en581",
    file: "/tools/en581/cong-cu-en581.html",
    height: 1100,
    icon: "furniture",
    market: "eu",
    updated: "2026-12-24",
    isNew: true,
    name: { vi: "Tra Phép Thử Bàn Ghế Ngoài Trời EN 581", en: "EN 581 Outdoor Furniture Test Finder" },
    desc: {
      vi: "Xem ghế, bàn ngoài trời của bạn phải thử lại những gì theo EN 581-2:2026 và EN 581-3:2026.",
      en: "See which tests your outdoor chairs and tables need again under EN 581-2:2026 and EN 581-3:2026.",
    },
    steps: {
      vi: [
        "Chọn sản phẩm (ghế ngồi, ghế vải xếp, ghế nằm, bàn) và nơi sử dụng.",
        "Nhập kích thước và đánh dấu đặc điểm của sản phẩm, ví dụ tay vịn, mặt kính, chân gấp.",
        "Xem phép thử mới, thay đổi, giữ nguyên hoặc được bỏ so với bản cũ, rồi chép danh sách.",
      ],
      en: [
        "Choose the product (chair, deckchair, lounger, table) and the intended use.",
        "Enter the dimensions and tick the product features, e.g. armrests, glass top, folding legs.",
        "See which tests are new, changed, unchanged or removed against the previous editions, then copy the list.",
      ],
    },
    source: {
      vi: "So sánh EN 581-2:2026 với EN 581-2:2015+AC:2016 (ghế) và EN 581-3:2026 với EN 581-3:2017 (bàn).",
      en: "Comparison of EN 581-2:2026 with EN 581-2:2015+AC:2016 (seating) and EN 581-3:2026 with EN 581-3:2017 (tables).",
    },
    articles: ["en-581-2026-ban-ghe-ngoai-troi"],
  },
  {
    slug: "container",
    file: "/tools/container/cong-cu-container.html",
    height: 900,
    icon: "container",
    market: "global",
    updated: "2026-12-30",
    isNew: true,
    name: { vi: "Kiểm Tra Số Container", en: "Container Number Check" },
    desc: {
      vi: "Kiểm tra số kiểm tra của số container theo ISO 6346, từng số hoặc cả danh sách.",
      en: "Check the check digit of container numbers under ISO 6346, one at a time or as a list.",
    },
    steps: {
      vi: [
        "Nhập số container, ví dụ CSQU3054383. Có thể gõ chữ thường, khoảng trắng hoặc dấu gạch.",
        "Xem kết quả Đúng hoặc Sai. Nếu sai, công cụ hiện số kiểm tra đúng.",
        "Kiểm tra nhiều số: chọn \"Nhiều số\", dán danh sách, mỗi dòng một số, rồi tải kết quả CSV.",
      ],
      en: [
        "Enter a container number, e.g. CSQU3054383. Lower case, spaces and hyphens are fine.",
        "See whether it is Correct or Wrong. If wrong, the tool shows the correct check digit.",
        "To check many numbers, choose \"Many numbers\", paste the list one per line and download the CSV.",
      ],
    },
    source: { vi: "Quy tắc tính số kiểm tra theo ISO 6346.", en: "Check digit rule under ISO 6346." },
    services: [
      { path: "/inspection/general-inspection/container-loading-supervision", label: { vi: "Giám Sát Đóng Container", en: "Container Loading Supervision" } },
      { path: "/inspection/general-inspection/pre-shipment-inspection", label: { vi: "Giám Định Trước Khi Xếp Hàng", en: "Pre-Shipment Inspection" } },
    ],
  },
];

export const getTool = (slug: string) => TOOLS.find((t) => t.slug === slug);

export const TOOL_MARKET: Record<ToolMarket, T> = {
  eu: { vi: "EU", en: "EU" },
  global: { vi: "Quốc Tế", en: "Global" },
};

export const TOOLS_UI: T<{
  title: string; lead: string; home: string; news: string; updated: string; open: string; isNew: string;
  search: string; all: string; cards: string; table: string; colTool: string; colMarket: string; colUpdated: string; empty: string;
  howTo: string; source: string; disclaimer: string; articles: string; services: string; contact: string;
}> = {
  vi: {
    title: "Công Cụ Tra Cứu",
    lead: "Công cụ miễn phí để kiểm tra nhanh một số yêu cầu khi xuất khẩu. Kết quả chỉ để tham khảo, không thay thế văn bản chính thức.",
    home: "Trang Chủ", news: "Tin Tức", updated: "Cập nhật", open: "Mở Công Cụ", isNew: "Mới",
    search: "Tìm công cụ: CBAM, EUDR, container…", all: "Tất Cả", cards: "Thẻ", table: "Bảng",
    colTool: "Công Cụ", colMarket: "Thị Trường", colUpdated: "Cập Nhật", empty: "Không tìm thấy công cụ phù hợp.",
    howTo: "Cách Dùng", source: "Nguồn Dữ Liệu", disclaimer: "Kết quả chỉ để tham khảo, không thay thế văn bản chính thức.",
    articles: "Bài Viết Liên Quan", services: "Dịch Vụ Liên Quan", contact: "Liên Hệ",
  },
  en: {
    title: "Compliance Tools",
    lead: "Free tools for a quick check of some export requirements. Results are for reference only and do not replace official documents.",
    home: "Home", news: "News", updated: "Updated", open: "Open Tool", isNew: "New",
    search: "Search tools: CBAM, EUDR, container…", all: "All", cards: "Cards", table: "Table",
    colTool: "Tool", colMarket: "Market", colUpdated: "Updated", empty: "No matching tools.",
    howTo: "How to Use", source: "Data Source", disclaimer: "Results are for reference only and do not replace official documents.",
    articles: "Related Articles", services: "Related Services", contact: "Contact",
  },
};

/** 2026-12-30 → 30/12/2026 */
export const fmtToolDate = (d: string) => d.split("-").reverse().join("/");

export const toolLocale = (l: LocaleCode | string): ToolLocale | null => (isToolLocale(l) ? l : null);
