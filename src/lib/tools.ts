// 0259 (Brian 30/12): trang "Công Cụ Tra Cứu" (/vi/tools, /en/tools) + trang riêng từng công cụ (/vi/tools/<slug>).
// Thêm công cụ mới: thêm 1 mục vào TOOLS (file công cụ đặt trong public/tools/...). Giao diện không phải sửa.
// 0264 (Brian 30/12, cách 2): trang công cụ có đủ 7 ngôn ngữ; bản thân công cụ chỉ có VI/EN -> ngôn ngữ khác nhúng bản EN.
//   Chữ ko/ru/kk/zh/ja của trang: TOOLS_MORE + TOOLS_UI cuối file. Thiếu ngôn ngữ nào thì lấy EN (hàm tr).
import type { LocaleCode } from "@/src/lib/types";

export type ToolLang = "vi" | "en"; // ngôn ngữ có trong file công cụ
export type ToolLocale = LocaleCode; // ngôn ngữ của trang
export const TOOL_LOCALES: LocaleCode[] = ["vi", "en", "ko", "ru", "kk", "zh", "ja"];
export const isToolLocale = (l: string): l is LocaleCode => (TOOL_LOCALES as string[]).includes(l);
/** ngôn ngữ nhúng công cụ (?lang=): ngôn ngữ trang nếu file công cụ có (tool.langs), không thì VI giữ VI, còn lại EN */
export const toolLang = (l: LocaleCode, tool?: { langs?: LocaleCode[] }): LocaleCode =>
  tool?.langs?.includes(l) ? l : l === "vi" ? "vi" : "en";

export type ToolIcon = "cbam" | "cost" | "eudr" | "container" | "furniture" | "risk";
export type ToolMarket = "eu" | "global" | "vn";

type T<V = string> = Record<ToolLang, V> & Partial<Record<LocaleCode, V>>;
/** chữ theo ngôn ngữ trang, thiếu thì lấy EN */
export const tr = <V,>(r: T<V>, l: LocaleCode): V => r[l] ?? r.en;

export interface ToolDef {
  slug: string; // /vi/tools/<slug> – không trùng thư mục public/tools/<...> vì có tiền tố ngôn ngữ
  file: string; // file công cụ trong public (nhúng bằng iframe, ?lang=vi|en)
  langs?: LocaleCode[]; // 0265: ngôn ngữ có trong file công cụ (mặc định vi, en). Dịch xong công cụ nào thì thêm vào đây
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
    // 0269 (Brian 31/12): chỉ tên/mã HS -> rủi ro cao/trung bình; chi tiết thì liên hệ CERINS (nút trong công cụ).
    // Dữ liệu: du-lieu-rui-ro.json xuất từ Excel QMS (bản rà soát song ngữ 24/12) bằng D:/cerins-web-tintuc/cong-cu-rui-ro-vn/tao-du-lieu.py
    slug: "rui-ro-vn",
    file: "/tools/rui-ro-vn/cong-cu-rui-ro-vn.html",
    langs: ["vi", "en", "ko", "ru", "kk", "zh", "ja"], // 0270
    height: 760,
    icon: "risk",
    market: "vn",
    updated: "2026-12-31",
    isNew: true,
    name: { vi: "Tra Cứu Mức Rủi Ro Hàng Hóa Việt Nam", en: "Vietnam Product Risk Level Lookup" },
    desc: {
      vi: "Nhập tên sản phẩm hoặc mã HS để biết hàng thuộc danh mục rủi ro cao hay rủi ro trung bình tại Việt Nam.",
      en: "Enter a product name or HS code to see whether the goods are on Vietnam's high-risk or medium-risk list.",
    },
    steps: {
      vi: [
        "Nhập tên sản phẩm (có dấu hoặc không dấu) hoặc mã HS, ít nhất 4 số.",
        "Xem mức rủi ro của từng dòng sản phẩm tìm thấy: rủi ro cao hoặc rủi ro trung bình.",
        "Cần thông tin chi tiết (quy chuẩn, phương thức đánh giá, hồ sơ), liên hệ CERINS.",
      ],
      en: [
        "Enter a product name or an HS code (at least 4 digits).",
        "See the risk level of each matching product line: high risk or medium risk.",
        "For details (technical regulation, assessment scheme, documents), contact CERINS.",
      ],
    },
    source: {
      vi: "Danh mục hàng hóa rủi ro trung bình, rủi ro cao do các bộ ban hành năm 2026 theo Nghị định 37/2026/NĐ-CP.",
      en: "Lists of medium-risk and high-risk goods issued by the ministries in 2026 under Decree 37/2026/ND-CP.",
    },
    articles: ["hang-rui-ro-trung-binh-rui-ro-cao-2026"],
    services: [
      { path: "/certification/vietnam/vietnam-lotrinh", label: { vi: "Chứng Nhận Hợp Quy", en: "Conformity Certification (QCVN)" } },
      { path: "/certification/vietnam/vietnam-cr", label: { vi: "Dấu Hợp Quy CR", en: "CR Mark" } },
    ],
  },
  {
    slug: "cbam",
    file: "/tools/cbam/cong-cu-cbam.html",
    langs: ["vi", "en", "ko", "ru", "kk", "zh", "ja"], // 0268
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
    langs: ["vi", "en", "ko", "ru", "kk", "zh", "ja"], // 0267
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
    langs: ["vi", "en", "ko", "ru", "kk", "zh", "ja"], // 0266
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
    langs: ["vi", "en", "ko", "ru", "kk", "zh", "ja"], // 0265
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

// 0264: chữ trang công cụ cho ko, ru, kk, zh, ja. Công cụ hiện tiếng Anh -> tên nút trong "Cách Dùng" giữ chữ tiếng Anh trong ngoặc kép.
// 0265: công cụ đã dịch (langs) -> tên nút trong "Cách Dùng" theo chữ đã dịch trong công cụ.
type More = Partial<Record<LocaleCode, { name: string; desc: string; steps: string[] }>>;
const TOOLS_MORE: Record<string, More> = {
  "rui-ro-vn": {
    ko: { name: "베트남 제품 위험 등급 조회", desc: "제품명 또는 HS 코드를 입력하면 베트남의 고위험 또는 중위험 목록에 해당하는지 알 수 있습니다.", steps: ["제품명(영어 또는 베트남어) 또는 HS 코드(4자리 이상)를 입력합니다.", "찾은 제품별 위험 등급(고위험 또는 중위험)을 확인합니다.", "세부 정보(기술규정, 평가 방식, 서류)가 필요하면 CERINS에 문의하세요."] },
    ru: { name: "Проверка уровня риска товаров во Вьетнаме", desc: "Введите наименование товара или код HS, чтобы узнать, входит ли товар во вьетнамский перечень высокого или среднего риска.", steps: ["Введите наименование товара (на английском или вьетнамском) или код HS (не менее 4 цифр).", "Посмотрите уровень риска для каждой найденной позиции: высокий или средний.", "За подробностями (технический регламент, схема оценки, документы) обращайтесь в CERINS."] },
    kk: { name: "Вьетнамдағы тауар тәуекел деңгейін тексеру", desc: "Тауар атауын немесе HS кодын енгізіп, тауардың Вьетнамның жоғары немесе орташа тәуекел тізбесіне жататынын біліңіз.", steps: ["Тауар атауын (ағылшын немесе вьетнам тілінде) немесе HS кодын енгізіңіз (кемінде 4 сан).", "Табылған әр позицияның тәуекел деңгейін көріңіз: жоғары немесе орташа.", "Толық ақпарат (техникалық регламент, бағалау сызбасы, құжаттар) үшін CERINS-ке хабарласыңыз."] },
    zh: { name: "越南商品风险等级查询", desc: "输入产品名称或 HS 编码，即可了解商品是否属于越南高风险或中等风险目录。", steps: ["输入产品名称（英文或越南文）或 HS 编码（至少4位）。", "查看每个匹配产品的风险等级：高风险或中等风险。", "如需详细信息（技术法规、评估方式、文件），请联系 CERINS。"] },
    ja: { name: "ベトナム製品リスクレベル検索", desc: "製品名またはHSコードを入力すると、ベトナムの高リスクまたは中リスクのリストに該当するかがわかります。", steps: ["製品名（英語またはベトナム語）またはHSコード（4桁以上）を入力します。", "見つかった製品ごとのリスクレベル（高リスクまたは中リスク）を確認します。", "詳細（技術規則、評価方式、書類）が必要な場合は CERINS にお問い合わせください。"] },
  },
  cbam: {
    ko: { name: "CBAM 빠른 확인", desc: "몇 가지 질문에 답하면 귀사 제품이 CBAM 대상인지, 무엇을 준비해야 하는지 알 수 있습니다.", steps: ["EU에 판매하는 제품군을 고르거나 HS 코드(4자리 이상)를 입력합니다.", "EU 고객이 연간 50톤 넘게 CBAM 대상 제품을 수입하는지 선택합니다.", "공장이 이미 가진 데이터를 체크하고, 다음 할 일을 확인한 뒤 목록을 내려받습니다."] },
    ru: { name: "Быстрая проверка CBAM", desc: "Ответьте на несколько вопросов, чтобы узнать, подпадает ли ваш товар под CBAM и что нужно подготовить.", steps: ["Выберите группу товаров, которые вы продаёте в ЕС, или введите код ТН ВЭД (не менее 4 цифр).", "Укажите, ввозит ли ваш покупатель в ЕС более 50 тонн товаров CBAM в год.", "Отметьте данные, которые уже есть у завода, посмотрите следующие шаги и скачайте список."] },
    kk: { name: "CBAM жылдам тексеру", desc: "Бірнеше сұраққа жауап беріп, тауарыңыз CBAM-ға жататынын және не дайындау керегін біліңіз.", steps: ["ЕО-ға сататын тауар тобын таңдаңыз немесе СЭҚ ТН кодын енгізіңіз (кемінде 4 сан).", "ЕО-дағы сатып алушыңыз жылына 50 тоннадан астам CBAM тауарын әкелетінін көрсетіңіз.", "Зауытта бар деректерді белгілеп, келесі қадамдарды көріңіз де, тізімді жүктеп алыңыз."] },
    zh: { name: "CBAM 快速检查", desc: "回答几个问题，即可了解您的产品是否属于 CBAM 范围以及需要准备什么。", steps: ["选择销往欧盟的产品类别，或输入 HS 编码（至少4位）。", "说明您的欧盟客户每年进口的 CBAM 产品是否超过50吨。", "勾选工厂已有的数据，查看下一步工作并下载清单。"] },
    ja: { name: "CBAM クイックチェック", desc: "いくつかの質問に答えるだけで、製品が CBAM の対象かどうか、何を準備すべきかがわかります。", steps: ["EUに販売する製品グループを選ぶか、HSコード（4桁以上）を入力します。", "EUの顧客が CBAM 対象品を年間50トン超輸入しているかを選びます。", "工場にすでにあるデータにチェックを入れ、次にやることを確認してリストをダウンロードします。"] },
  },
  "cbam-chi-phi": {
    ko: { name: "CBAM 비용 계산기", desc: "EU 기본값을 기준으로 EU 고객이 제품 1톤당 부담할 CBAM 비용을 추정합니다.", steps: ["제품과 생산 국가를 선택합니다.", "연간 EU 판매 톤수와 인증서 가격을 입력합니다.", "톤당 비용, 전체 물량 비용, 연도별 비용을 보고 다른 나라와 비교합니다."] },
    ru: { name: "Калькулятор затрат CBAM", desc: "Оценка затрат CBAM, которые ваш покупатель в ЕС платит за тонну товара, по значениям ЕС по умолчанию.", steps: ["Выберите товар и страну производства.", "Введите объём продаж в ЕС в тоннах за год и цену сертификата.", "Посмотрите затраты на тонну, на весь объём, по годам и в сравнении с другими странами."] },
    kk: { name: "CBAM шығынын есептеу", desc: "ЕО-ның әдепкі мәндері бойынша ЕО-дағы сатып алушыңыз бір тонна тауар үшін төлейтін CBAM шығынын бағалау.", steps: ["Тауар мен өндіруші елді таңдаңыз.", "ЕО-ға жылына сатылатын тонна көлемін және сертификат бағасын енгізіңіз.", "Бір тоннаға, бүкіл көлемге, жылдар бойынша шығынды көріп, басқа елдермен салыстырыңыз."] },
    zh: { name: "CBAM 费用计算器", desc: "按欧盟默认值，估算欧盟客户每吨货物需支付的 CBAM 费用。", steps: ["选择产品和生产国。", "输入每年销往欧盟的吨数和证书价格。", "查看每吨费用、全部货量费用、逐年费用，并与其他国家比较。"] },
    ja: { name: "CBAM コスト計算ツール", desc: "EUのデフォルト値に基づき、EUの顧客が製品1トンあたりに支払う CBAM コストを試算します。", steps: ["製品と生産国を選びます。", "年間のEU向け販売トン数と証書価格を入力します。", "1トンあたり、全量、年ごとのコストを確認し、他の国と比較します。"] },
  },
  eudr: {
    ko: { name: "EUDR 필지 좌표 확인", desc: "EU 고객에게 보내기 전에 재배 필지 좌표가 EUDR 형식에 맞는지 확인합니다.", steps: ["HS 코드를 입력해 제품이 EUDR 대상인지 확인합니다.", "좌표를 붙여 넣거나 파일(Excel, CSV, GeoJSON, KML, KMZ)을 올립니다.", "수정이 필요한 필지를 확인한 뒤 GeoJSON 파일과 점검 보고서를 내려받습니다."] },
    ru: { name: "Проверка координат участков EUDR", desc: "Проверьте, соответствуют ли координаты участков формату EUDR, до отправки покупателю в ЕС.", steps: ["Введите код ТН ВЭД, чтобы узнать, подпадает ли товар под EUDR.", "Вставьте координаты или загрузите файл (Excel, CSV, GeoJSON, KML, KMZ).", "Посмотрите, какие участки нужно исправить, затем скачайте файл GeoJSON и отчёт о проверке."] },
    kk: { name: "EUDR учаске координаттарын тексеру", desc: "ЕО-дағы сатып алушыға жібермес бұрын учаске координаттарының EUDR пішіміне сәйкестігін тексеріңіз.", steps: ["Тауар EUDR-ға жататынын білу үшін СЭҚ ТН кодын енгізіңіз.", "Координаттарды қойыңыз немесе файл жүктеңіз (Excel, CSV, GeoJSON, KML, KMZ).", "Қай учаскелерді түзету керегін көріп, GeoJSON файлы мен тексеру есебін жүктеп алыңыз."] },
    zh: { name: "EUDR 地块坐标检查", desc: "在发给欧盟客户之前，检查种植地块坐标是否符合 EUDR 要求的格式。", steps: ["输入 HS 编码，查看产品是否属于 EUDR 范围。", "粘贴坐标或上传文件（Excel、CSV、GeoJSON、KML、KMZ）。", "查看需要修改的地块，然后下载 GeoJSON 文件和检查报告。"] },
    ja: { name: "EUDR 区画座標チェック", desc: "EUの顧客に送る前に、栽培区画の座標が EUDR の形式に合っているか確認します。", steps: ["HSコードを入力し、製品が EUDR の対象か確認します。", "座標を貼り付けるか、ファイル（Excel、CSV、GeoJSON、KML、KMZ）をアップロードします。", "修正が必要な区画を確認し、GeoJSON ファイルとチェック報告書をダウンロードします。"] },
  },
  container: {
    ko: { name: "컨테이너 번호 확인", desc: "ISO 6346에 따라 컨테이너 번호의 체크 디지트를 하나씩 또는 목록으로 확인합니다.", steps: ["컨테이너 번호를 입력합니다(예: CSQU3054383). 소문자, 공백, 하이픈도 됩니다.", "결과가 \"맞음\"인지 \"틀림\"인지 확인합니다. 틀리면 올바른 체크 디지트가 표시됩니다.", "여러 번호는 \"여러 번호\"를 선택하고 한 줄에 하나씩 붙여 넣은 뒤 CSV로 내려받습니다."] },
    ru: { name: "Проверка номера контейнера", desc: "Проверка контрольной цифры номера контейнера по ISO 6346 — по одному номеру или списком.", steps: ["Введите номер контейнера, например CSQU3054383. Можно строчными буквами, с пробелами или дефисами.", "Посмотрите результат: \"Верно\" или \"Неверно\". Если номер неверный, инструмент покажет правильную контрольную цифру.", "Для нескольких номеров выберите \"Несколько номеров\", вставьте список по одному номеру в строке и скачайте CSV."] },
    kk: { name: "Контейнер нөмірін тексеру", desc: "ISO 6346 бойынша контейнер нөмірінің бақылау санын тексеру — бір-бірден немесе тізіммен.", steps: ["Контейнер нөмірін енгізіңіз, мысалы CSQU3054383. Кіші әріптер, бос орын не сызықша болса да болады.", "Нәтижені көріңіз: \"Дұрыс\" немесе \"Қате\". Қате болса, құрал дұрыс бақылау санын көрсетеді.", "Бірнеше нөмір үшін \"Бірнеше нөмір\" таңдап, әр жолға бір нөмірден қойып, CSV жүктеп алыңыз."] },
    zh: { name: "集装箱号校验", desc: "按 ISO 6346 校验集装箱号的校验位，可逐个或批量校验。", steps: ["输入集装箱号，例如 CSQU3054383。可输入小写字母、空格或连字符。", "查看结果是“正确”还是“错误”。如有错误，工具会显示正确的校验位。", "批量校验：选择“批量箱号”，每行粘贴一个号码，然后下载 CSV。"] },
    ja: { name: "コンテナ番号チェック", desc: "ISO 6346 に基づき、コンテナ番号のチェックデジットを1件ずつ、またはリストで確認します。", steps: ["コンテナ番号を入力します（例：CSQU3054383）。小文字、スペース、ハイフンも使えます。", "結果が「正しい」か「誤り」かを確認します。誤りの場合は正しいチェックデジットが表示されます。", "複数の番号は「複数件」を選び、1行に1件ずつ貼り付けて CSV をダウンロードします。"] },
  },
  en581: {
    ko: { name: "EN 581 야외용 가구 시험 항목 찾기", desc: "EN 581-2:2026 및 EN 581-3:2026에 따라 야외용 의자와 테이블을 다시 시험해야 하는 항목을 확인합니다.", steps: ["제품(의자, 접이식 천 의자, 선베드, 테이블)과 사용 장소를 선택합니다.", "치수를 입력하고 팔걸이, 유리 상판, 접이식 다리 등 제품 특징을 체크합니다.", "구판과 비교해 새 시험, 변경, 유지, 삭제된 항목을 확인하고 목록을 복사합니다."] },
    ru: { name: "Подбор испытаний уличной мебели EN 581", desc: "Узнайте, какие испытания уличных стульев и столов нужно повторить по EN 581-2:2026 и EN 581-3:2026.", steps: ["Выберите изделие (стул, складной шезлонг, лежак, стол) и место использования.", "Введите размеры и отметьте особенности изделия, например подлокотники, стеклянную столешницу, складные ножки.", "Посмотрите новые, изменённые, сохранённые и отменённые испытания по сравнению со старыми редакциями и скопируйте список."] },
    kk: { name: "EN 581 көшеге арналған жиһаз сынақтарын іздеу", desc: "EN 581-2:2026 және EN 581-3:2026 бойынша көшеге арналған орындықтар мен үстелдерді қандай сынақтардан қайта өткізу керегін біліңіз.", steps: ["Бұйымды (орындық, жиналмалы шезлонг, лежак, үстел) және пайдалану орнын таңдаңыз.", "Өлшемдерді енгізіп, бұйым ерекшеліктерін белгілеңіз, мысалы шынтақша, шыны үстел беті, жиналмалы аяқтар.", "Ескі редакциялармен салыстырғанда жаңа, өзгерген, сақталған және алынып тасталған сынақтарды көріп, тізімді көшіріңіз."] },
    zh: { name: "EN 581 户外家具测试项目查询", desc: "按 EN 581-2:2026 和 EN 581-3:2026，查看户外椅子和桌子需要重新做哪些测试。", steps: ["选择产品（椅子、折叠布躺椅、躺椅、桌子）和使用场所。", "输入尺寸，并勾选产品特征，例如扶手、玻璃桌面、折叠腿。", "查看与旧版相比新增、变更、保留和取消的测试项目，然后复制清单。"] },
    ja: { name: "EN 581 屋外用家具 試験項目チェック", desc: "EN 581-2:2026 と EN 581-3:2026 に基づき、屋外用の椅子とテーブルで再試験が必要な項目を確認します。", steps: ["製品（椅子、折りたたみデッキチェア、ラウンジャー、テーブル）と使用場所を選びます。", "寸法を入力し、ひじ掛け、ガラス天板、折りたたみ脚などの特徴にチェックを入れます。", "旧版と比べた新規・変更・据え置き・削除の試験項目を確認し、リストをコピーします。"] },
  },
};
const SERVICES_MORE: Record<string, Partial<Record<LocaleCode, string>>> = {
  "/certification/vietnam/vietnam-lotrinh": { ko: "적합성 인증(기술규정)", ru: "Сертификация соответствия", kk: "Техникалық регламентке сәйкестікті сертификаттау", zh: "合规认证（技术法规）", ja: "適合性認証（技術規則）" },
  "/certification/vietnam/vietnam-cr": { ko: "CR 마크", ru: "Знак CR", kk: "CR белгісі", zh: "CR标志", ja: "CRマーク" },
  "/inspection/general-inspection/container-loading-supervision": { ko: "컨테이너 적입 감독", ru: "Надзор За Загрузкой Контейнеров", kk: "Контейнерге Тиеуді Қадағалау", zh: "监装", ja: "コンテナ積付け監督" },
  "/inspection/general-inspection/pre-shipment-inspection": { ko: "선적 전 검사", ru: "Предотгрузочная Инспекция", kk: "Тиеу Алдындағы Инспекция", zh: "装运前检验", ja: "船積前検査" },
};
for (const t of TOOLS) {
  for (const [l, m] of Object.entries(TOOLS_MORE[t.slug] ?? {}) as [LocaleCode, { name: string; desc: string; steps: string[] }][]) {
    t.name[l] = m.name;
    t.desc[l] = m.desc;
    t.steps[l] = m.steps;
  }
  for (const s of t.services ?? []) Object.assign(s.label, SERVICES_MORE[s.path] ?? {});
}

export const TOOL_MARKET: Record<ToolMarket, Record<LocaleCode, string>> = {
  eu: { vi: "EU", en: "EU", ko: "EU", ru: "ЕС", kk: "ЕО", zh: "欧盟", ja: "EU" },
  vn: { vi: "Việt Nam", en: "Vietnam", ko: "베트남", ru: "Вьетнам", kk: "Вьетнам", zh: "越南", ja: "ベトナム" },
  global: { vi: "Quốc Tế", en: "Global", ko: "국제", ru: "Международные", kk: "Халықаралық", zh: "国际", ja: "国際" },
};

export const TOOLS_UI: Record<
  LocaleCode,
  {
    title: string; lead: string; home: string; news: string; open: string; isNew: string;
    search: string; all: string; cards: string; table: string; colTool: string; colMarket: string; empty: string;
    howTo: string; disclaimer: string; enNote?: string; articles: string; services: string; contact: string;
  }
> = {
  vi: {
    title: "Công Cụ Tra Cứu",
    lead: "Công cụ miễn phí để kiểm tra nhanh một số yêu cầu khi xuất khẩu. Kết quả chỉ để tham khảo, không thay thế văn bản chính thức.",
    home: "Trang Chủ", news: "Tin Tức", open: "Mở Công Cụ", isNew: "Mới",
    search: "Tìm công cụ: CBAM, EUDR, container…", all: "Tất Cả", cards: "Thẻ", table: "Bảng",
    colTool: "Công Cụ", colMarket: "Thị Trường", empty: "Không tìm thấy công cụ phù hợp.",
    howTo: "Cách Dùng", disclaimer: "Kết quả chỉ để tham khảo, không thay thế văn bản chính thức.",
    articles: "Bài Viết Liên Quan", services: "Dịch Vụ Liên Quan", contact: "Liên Hệ",
  },
  en: {
    title: "Compliance Tools",
    lead: "Free tools for a quick check of some export requirements. Results are for reference only and do not replace official documents.",
    home: "Home", news: "News", open: "Open Tool", isNew: "New",
    search: "Search tools: CBAM, EUDR, container…", all: "All", cards: "Cards", table: "Table",
    colTool: "Tool", colMarket: "Market", empty: "No matching tools.",
    howTo: "How to Use", disclaimer: "Results are for reference only and do not replace official documents.",
    articles: "Related Articles", services: "Related Services", contact: "Contact",
  },
  ko: {
    title: "컴플라이언스 도구",
    lead: "수출 요건 일부를 빠르게 확인할 수 있는 무료 도구입니다. 결과는 참고용이며 공식 문서를 대체하지 않습니다.",
    home: "홈", news: "뉴스", open: "도구 열기", isNew: "신규",
    search: "도구 검색: CBAM, EUDR, 컨테이너…", all: "전체", cards: "카드", table: "표",
    colTool: "도구", colMarket: "시장", empty: "해당하는 도구가 없습니다.",
    howTo: "사용 방법", disclaimer: "결과는 참고용이며 공식 문서를 대체하지 않습니다.", enNote: "도구 화면은 영어로 표시됩니다.",
    articles: "관련 글", services: "관련 서비스", contact: "문의하기",
  },
  ru: {
    title: "Инструменты Проверки",
    lead: "Бесплатные инструменты для быстрой проверки некоторых экспортных требований. Результаты носят справочный характер и не заменяют официальные документы.",
    home: "Главная", news: "Новости", open: "Открыть", isNew: "Новое",
    search: "Поиск: CBAM, EUDR, контейнер…", all: "Все", cards: "Карточки", table: "Таблица",
    colTool: "Инструмент", colMarket: "Рынок", empty: "Подходящих инструментов не найдено.",
    howTo: "Как Пользоваться", disclaimer: "Результаты носят справочный характер и не заменяют официальные документы.", enNote: "Интерфейс инструмента на английском языке.",
    articles: "Статьи По Теме", services: "Связанные Услуги", contact: "Связаться",
  },
  kk: {
    title: "Тексеру Құралдары",
    lead: "Экспорттың кейбір талаптарын жылдам тексеруге арналған тегін құралдар. Нәтижелер анықтама үшін ғана берілген және ресми құжаттарды алмастырмайды.",
    home: "Басты бет", news: "Жаңалықтар", open: "Ашу", isNew: "Жаңа",
    search: "Іздеу: CBAM, EUDR, контейнер…", all: "Барлығы", cards: "Карточкалар", table: "Кесте",
    colTool: "Құрал", colMarket: "Нарық", empty: "Сәйкес құрал табылмады.",
    howTo: "Қалай Пайдалану", disclaimer: "Нәтижелер анықтама үшін ғана берілген және ресми құжаттарды алмастырмайды.", enNote: "Құрал ағылшын тілінде көрсетіледі.",
    articles: "Тақырыптас Мақалалар", services: "Байланысты Қызметтер", contact: "Байланысу",
  },
  zh: {
    title: "合规查询工具",
    lead: "免费工具，可快速核查部分出口要求。结果仅供参考，不能替代官方文件。",
    home: "首页", news: "新闻", open: "打开工具", isNew: "新",
    search: "搜索工具：CBAM、EUDR、集装箱…", all: "全部", cards: "卡片", table: "表格",
    colTool: "工具", colMarket: "市场", empty: "未找到相应工具。",
    howTo: "使用方法", disclaimer: "结果仅供参考，不能替代官方文件。", enNote: "工具界面为英文。",
    articles: "相关文章", services: "相关服务", contact: "联系我们",
  },
  ja: {
    title: "コンプライアンスツール",
    lead: "輸出要件の一部をすばやく確認できる無料ツールです。結果は参考情報であり、公式文書に代わるものではありません。",
    home: "ホーム", news: "ニュース", open: "ツールを開く", isNew: "新着",
    search: "ツールを検索：CBAM、EUDR、コンテナ…", all: "すべて", cards: "カード", table: "表",
    colTool: "ツール", colMarket: "市場", empty: "該当するツールがありません。",
    howTo: "使い方", disclaimer: "結果は参考情報であり、公式文書に代わるものではありません。", enNote: "ツールの画面は英語で表示されます。",
    articles: "関連記事", services: "関連サービス", contact: "お問い合わせ",
  },
};

export const toolLocale = (l: LocaleCode | string): LocaleCode | null => (isToolLocale(l) ? l : null);
