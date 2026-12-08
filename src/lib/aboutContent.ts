// About section content (Giới Thiệu) in all site languages.
// Pages: about-cerins (intro), vision, business-ethics-and-compliance, certificate-status.
// HTML strings here are authored in code (trusted) — only <b> is used.
import type { LocaleCode } from "@/src/lib/types";

type Pair = [title: string, text: string];

export interface AboutContent {
  docsTitle: string;
  intro: string[];
  vision: {
    visionLabel: string;
    vision: string;
    missionTitle: string;
    missionLead: string;
    mission: Pair[];
    principlesTitle: string;
    principlesLead: string;
    principles: Pair[];
    philosophyTitle: string;
    slogan: string;
    philosophyLead: string;
    training: Pair[];
  };
  ethics: {
    quote: string;
    programTitle: string;
    programLead: string;
    principles: Pair[];
    programAfter: string;
    committeeTitle: string;
    committeeLead: string;
    committee: string[];
    sanctionsTitle: string;
    sanctions: string[];
    reportTitle: string;
    report: string;
    hotline: string;
  };
  accr: {
    intro: string;
    certTitle: string;
    inspTitle: string;
    commitment: string;
    /** 8 cards, same order as ACCR_CARDS */
    names: string[];
    scopes: string[];
    /** Localized standard text where it differs (index → text) */
    stds: Record<number, string>;
    /** Label before an accreditation number */
    accrNo: string;
    countries: Record<"ru" | "kz" | "uz" | "kr" | "cn" | "vn" | "in" | "all", string>;
  };
}

export type CountryKey = keyof AboutContent["accr"]["countries"];

/** Logos / standards / countries shared by all languages. */
export const ACCR_CARDS: {
  group: "cert" | "insp";
  logo?: string;
  badge?: string;
  std?: string;
  countries: CountryKey[];
  certificate?: string; // PDF link — button hidden until a file is set
  /** Official website of the accrediting / recognizing organisation */
  site?: string;
  /** Text shown for the link when `site` is a deep link (default: domain of `site`) */
  siteLabel?: string;
  /** Accreditation numbers – 0126: from the official certificates in D:\CERINS-accreditation (RU RA.RU.11НК31; KZ CB KZ.O.02.E1097, lab KZ.T.04.E1118). ISE number still from the company profile. */
  numbers?: { k: CountryKey; no: string }[];
}[] = [
  { group: "cert", logo: "/accreditation/eac-2.png", std: "GOST / ISO/IEC 17065", countries: ["ru", "kz"], numbers: [{ k: "ru", no: "RA.RU.11НК31" }, { k: "kz", no: "KZ.O.02.E1097" }] },
  { group: "cert", logo: "/accreditation/gost-uz.png", badge: "GOST UZ", std: "GOST", countries: ["uz"] },
  { group: "cert", badge: "LAB", std: "GOST / ISO/IEC 17025", countries: ["kz", "uz"], numbers: [{ k: "kz", no: "KZ.T.04.E1118" }] },
  { group: "cert", badge: "ISE", countries: ["kz"], numbers: [{ k: "kz", no: "KZ67VEK00011845" }] },
  { group: "insp", logo: "/accreditation/anab-2.png", std: "ANAB – ISO/IEC 17020:2012", countries: ["kr", "cn", "vn"], site: "https://search.anab.org/public/organization_files/CERINS-Co-Ltd-Cert-and-Scope-File-08-05-2026_1785963654.pdf", siteLabel: "anab.ansi.org" },
  { group: "insp", logo: "/accreditation/tic-council.png", std: "TIC Council", countries: ["all"], site: "https://www.tic-council.org/membership/members-directory", siteLabel: "tic-council.org" },
  { group: "insp", logo: "/accreditation/dgft-2.png", countries: ["vn", "ru", "cn", "in"], site: "https://www.dgft.gov.in/CP/?opt=psia", siteLabel: "dgft.gov.in" },
  { group: "insp", logo: "/accreditation/iei.png", countries: ["kr"], site: "https://www.ieindia.org" },
];

/** Company profile PDFs (code → file). Shown with the visitor's language first. */
export const BROCHURES: { code: LocaleCode; label: string; file: string }[] = [
  { code: "vi", label: "Tiếng Việt", file: "/brochures/cerins-2026-vi.pdf" },
  { code: "en", label: "English", file: "/brochures/cerins-2026-en.pdf" },
  { code: "zh", label: "中文", file: "/brochures/cerins-2026-zh.pdf" },
];

/** Image slots — replace the files to change the pictures. */
export const ABOUT_IMAGES = {
  vision: "/about/vision.jpg",
  principles: ["/about/principle-integrity-2.jpg", "/about/principle-confidentiality-2.jpg", "/about/principle-accountability-2.jpg"],
  ethics: "/about/ethics.jpg",
};

export const COMPLIANCE_EMAIL = "compliance@cerins.net";
export const COMPLIANCE_HOTLINE = "+82 2 6341 4613";

const vi: AboutContent = {
  docsTitle: "Hồ sơ năng lực công ty",
  intro: [
    "Được thành lập năm 2006, CERINS kế thừa nền tảng kinh nghiệm và chuyên môn trong lĩnh vực chứng nhận tại Nga từ năm 1994. Tên gọi CERINS kết hợp hai thuật ngữ <b>CER</b>tification (Chứng nhận) và <b>INS</b>pection (Giám định), là hai lĩnh vực cốt lõi để CERINS đồng hành cùng doanh nghiệp xuất nhập khẩu.",
    "Khởi đầu từ thị trường Nga và Liên minh Kinh tế Á-Âu (EAEU), CERINS đã mở rộng hoạt động sang Trung Á, châu Âu, Ấn Độ, Trung Quốc và Việt Nam, và tiếp tục phát triển mạng lưới văn phòng, đối tác tại các thị trường mới. Với tổ chức chứng nhận và phòng thử nghiệm được công nhận của riêng mình, cùng mối quan hệ làm việc trực tiếp với cơ quan hải quan và các đối tác, CERINS giúp hồ sơ của khách hàng đúng yêu cầu ngay từ đầu, từ chứng nhận, giám định, thử nghiệm, hồ sơ kỹ thuật đến thông quan.",
    "Đội ngũ chuyên gia của CERINS theo sát thay đổi quy định tại từng thị trường, tư vấn đúng loại chứng nhận cho từng sản phẩm và đồng hành cùng khách hàng từ khâu chuẩn bị hồ sơ đến khi được cấp phép.",
  ],
  vision: {
    visionLabel: "Tầm Nhìn",
    vision: "Trở thành đối tác tin cậy của doanh nghiệp trong thương mại quốc tế với giải pháp một đầu mối: chứng nhận, giám định, thử nghiệm, hỗ trợ thủ tục hải quan và cấp phép, góp phần giúp giao thương xuyên biên giới an toàn, thuận lợi và hiệu quả.",
    missionTitle: "Sứ Mệnh",
    missionLead: "CERINS mang đến dịch vụ chuyên nghiệp, khách quan và đáng tin cậy, giúp doanh nghiệp đáp ứng các yêu cầu về chất lượng, an toàn, kỹ thuật và pháp lý của từng thị trường.",
    mission: [
      ["Chuyên Nghiệp Và Lấy Khách Hàng Làm Trọng Tâm", "Dịch vụ dựa trên kinh nghiệm thực tiễn và sự am hiểu quy định, tiêu chuẩn quốc tế; liên tục cải tiến để theo kịp thay đổi của thị trường."],
      ["Bảo Mật Thông Tin Khách Hàng", "Mọi thông tin, tài liệu tiếp nhận trong quá trình cung cấp dịch vụ đều được giữ bí mật và chỉ dùng đúng mục đích."],
      ["Nhanh Chóng Và Hiệu Quả", "Quy trình rõ ràng, tư vấn kịp thời và hướng dẫn chính xác, giúp khách hàng tiết kiệm thời gian và chi phí."],
      ["Độc Lập, Khách Quan, Tuân Thủ Pháp Luật", "Kết quả chứng nhận và giám định dựa trên đánh giá độc lập, bằng chứng khách quan và quy định pháp luật hiện hành."],
    ],
    principlesTitle: "Nguyên Tắc Hoạt Động",
    principlesLead: "Ba giá trị định hướng mọi công việc của CERINS.",
    principles: [
      ["Liêm Chính", "Trung thực, độc lập và công bằng; không để lợi ích cá nhân hay tác động bên ngoài ảnh hưởng đến kết luận chuyên môn."],
      ["Bảo Mật", "Có biện pháp quản lý và kiểm soát phù hợp để bảo vệ dữ liệu kinh doanh và thông tin chuyên môn của khách hàng."],
      ["Trách Nhiệm", "Tận tâm với từng công việc; cung cấp thông tin chính xác, minh bạch và sẵn sàng giải trình về kết quả chuyên môn."],
    ],
    philosophyTitle: "Triết Lý Kinh Doanh",
    slogan: "Uy tín được xây dựng từ chuyên môn, niềm tin được khẳng định bằng hành động.",
    philosophyLead: "CERINS không chỉ cung cấp dịch vụ mà còn là đối tác đồng hành, giúp doanh nghiệp giải quyết các yêu cầu về chứng nhận, giám định và tuân thủ quy định trong thương mại quốc tế. Để giữ vững chất lượng, chúng tôi đào tạo đội ngũ liên tục và hoàn thiện hệ thống quản lý, tập trung vào:",
    training: [
      ["Bảo mật thông tin", "nâng cao nhận thức và năng lực bảo vệ dữ liệu khách hàng."],
      ["Hệ thống quản lý", "ISO/IEC 17020, ISO/IEC 17025, ISO/IEC 17065 và ISO 9001."],
      ["Hải quan quốc tế", "cập nhật quy định và hướng dẫn của Tổ chức Hải quan Thế giới (WCO)."],
      ["Chuẩn mực ngành TIC", "tuân thủ nguyên tắc và quy tắc ứng xử của TIC Council."],
      ["Chứng nhận sản phẩm", "cập nhật quy chuẩn, tiêu chuẩn tại các thị trường quốc tế."],
    ],
  },
  ethics: {
    quote: "Tại CERINS, đạo đức kinh doanh và tuân thủ luôn được ưu tiên cao hơn mọi lợi ích hoặc mục tiêu thương mại.",
    programTitle: "Chương Trình Đạo Đức Kinh Doanh Và Tuân Thủ",
    programLead: "CERINS áp dụng Bộ Quy tắc Đạo đức Kinh doanh và Tuân thủ cho toàn bộ nhân viên và nhà thầu phụ. Mọi người đều cam kết thực hiện và được đào tạo định kỳ. Bộ Quy tắc gồm 6 nguyên tắc:",
    principles: [
      ["Liêm Chính", "Trung thực, khách quan và nhất quán trong mọi hoạt động."],
      ["Xung Đột Lợi Ích", "Nhận diện, công khai và kiểm soát mọi tình huống xung đột lợi ích."],
      ["Bảo Mật", "Bảo vệ thông tin của khách hàng, đối tác và dữ liệu kinh doanh."],
      ["Chống Hối Lộ Và Tham Nhũng", "Không dung thứ mọi hình thức hối lộ, tham nhũng hay lợi ích không phù hợp."],
      ["Tiếp Thị Công Bằng", "Trung thực và minh bạch trong quảng bá và giao dịch."],
      ["An Toàn Và Lao Động Công Bằng", "Môi trường làm việc an toàn, tôn trọng quyền lợi người lao động."],
    ],
    programAfter: "Cán bộ Tuân thủ hỗ trợ Ban lãnh đạo triển khai và giám sát chương trình, và chương trình được xem xét định kỳ để liên tục cải tiến.",
    committeeTitle: "Ủy Ban Tuân Thủ",
    committeeLead: "Ủy ban do Tổng Giám đốc làm trưởng ban, gồm Cán bộ Tuân thủ và đại diện các bộ phận kinh doanh, pháp lý, nhân sự. Nhiệm vụ:",
    committee: [
      "Định kỳ đánh giá hiệu lực của chương trình tuân thủ.",
      "Rà soát và hướng dẫn các chính sách liên quan.",
      "Thẩm định các đối tác kinh doanh và nhà cung cấp chủ chốt.",
      "Theo dõi các biện pháp khắc phục và cải tiến.",
    ],
    sanctionsTitle: "Chính Sách Trừng Phạt Quốc Tế",
    sanctions: [
      "CERINS tuân thủ các lệnh trừng phạt kinh tế, thương mại và cấm vận do các quốc gia và tổ chức quốc tế có thẩm quyền ban hành.",
      "Chúng tôi nhận diện, đánh giá và kiểm soát rủi ro trừng phạt trong mọi giao dịch, quan hệ đối tác và dịch vụ, trên cơ sở pháp luật hiện hành và chính sách nội bộ.",
    ],
    reportTitle: "Báo Cáo Vi Phạm",
    report: "Nhân viên, khách hàng và đối tác có thể phản ánh mọi hành vi có dấu hiệu vi phạm. Cán bộ Tuân thủ tiếp nhận và xác minh, mọi thông tin được xử lý nghiêm túc, khách quan và bảo mật.",
    hotline: "Đường dây nóng",
  },
  accr: {
    intro: "CERINS vận hành các tổ chức chứng nhận và phòng thử nghiệm được công nhận tại Nga, Kazakhstan và Uzbekistan, đồng thời là tổ chức giám định được ANAB công nhận theo ISO/IEC 17020 và thành viên TIC Council. Nhờ đó, CERINS cung cấp dịch vụ chứng nhận EAC, GOST và giám định cho doanh nghiệp tại Hàn Quốc, Việt Nam, Trung Quốc và nhiều thị trường khác.",
    certTitle: "Chứng Nhận Và Thử Nghiệm",
    inspTitle: "Giám Định",
    commitment: "Mọi kết quả chứng nhận và giám định của CERINS đều được thực hiện độc lập, khách quan, trong đúng phạm vi được công nhận hoặc phê duyệt.",
    names: ["Tổ Chức Chứng Nhận Sản Phẩm", "Tổ Chức Chứng Nhận Sản Phẩm", "Phòng Thử Nghiệm", "Thẩm Định An Toàn Công Nghiệp", "Tổ Chức Giám Định", "Thành Viên TIC Council", "Tổ Chức Giám Định Được DGFT Công Nhận", "Chứng Thư Kỹ Sư (CEC)"],
    scopes: ["EAC / TR CU", "GOST UZ", "EAC / TR CU / GOST UZ", "An toàn công nghiệp", "Giám định theo phạm vi được công nhận", "Giám định, thử nghiệm và chứng nhận độc lập", "Giám định trước xếp hàng phục vụ nhập khẩu vào Ấn Độ", "Chứng thư kỹ sư cho thủ tục hải quan Ấn Độ"],
    stds: { 6: "DGFT (Ấn Độ)", 7: "Viện Kỹ sư Ấn Độ (IEI)" },
    accrNo: "Số công nhận",
    countries: { ru: "Nga", kz: "Kazakhstan", uz: "Uzbekistan", kr: "Hàn Quốc", cn: "Trung Quốc", vn: "Việt Nam", in: "Ấn Độ", all: "Toàn hệ thống CERINS" },
  },
};

const en: AboutContent = {
  docsTitle: "Company Profile",
  intro: [
    "Founded in 2006, CERINS builds on the certification experience and expertise it has gained in Russia since 1994. The name CERINS combines <b>CER</b>tification and <b>INS</b>pection — the two core fields through which CERINS supports exporters and importers.",
    "Starting from Russia and the Eurasian Economic Union (EAEU), CERINS has expanded into Central Asia, Europe, India, China and Vietnam, and continues to grow its network of offices and partners in new markets. With its own accredited certification bodies and testing laboratory, and direct working relationships with customs authorities and partners, CERINS makes sure clients' documents meet requirements from the start — from certification, inspection and testing to technical documentation and customs clearance.",
    "Our experts follow regulatory changes in every market, advise on the right certification for each product and support clients from document preparation until approval.",
  ],
  vision: {
    visionLabel: "Vision",
    vision: "To be a trusted partner for businesses in international trade, offering a one-stop solution — certification, inspection, testing, customs support and permits — that makes cross-border trade safe, smooth and efficient.",
    missionTitle: "Mission",
    missionLead: "CERINS delivers professional, impartial and reliable services that help businesses meet the quality, safety, technical and legal requirements of every market.",
    mission: [
      ["Professional and Customer-Focused", "Services built on hands-on experience and a deep understanding of international regulations and standards, continuously improved to keep pace with the market."],
      ["Client Confidentiality", "All information and documents received while providing our services are kept confidential and used only for their intended purpose."],
      ["Fast and Efficient", "Clear processes, timely advice and accurate guidance that save our clients time and cost."],
      ["Independent, Impartial and Compliant", "Certification and inspection results are based on independent assessment, objective evidence and applicable law."],
    ],
    principlesTitle: "Operating Principles",
    principlesLead: "Three values that guide all of CERINS' work.",
    principles: [
      ["Integrity", "Honest, independent and fair; personal interests or outside pressure never influence professional conclusions."],
      ["Confidentiality", "Appropriate management and controls protect clients' business data and technical information."],
      ["Accountability", "Dedicated to every task; accurate, transparent information and readiness to explain our results."],
    ],
    philosophyTitle: "Business Philosophy",
    slogan: "Reputation is built on expertise; trust is proven through action.",
    philosophyLead: "CERINS is more than a service provider — we are a partner that helps businesses meet certification, inspection and regulatory requirements in international trade. To maintain quality, we train our team continuously and keep improving our management system, focusing on:",
    training: [
      ["Information security", "raising awareness and capability to protect client data."],
      ["Management systems", "ISO/IEC 17020, ISO/IEC 17025, ISO/IEC 17065 and ISO 9001."],
      ["International customs", "regulations and guidance of the World Customs Organization (WCO)."],
      ["TIC industry standards", "principles and code of conduct of the TIC Council."],
      ["Product certification", "technical regulations and standards in international markets."],
    ],
  },
  ethics: {
    quote: "At CERINS, business ethics and compliance always take priority over any commercial interest or target.",
    programTitle: "Business Ethics and Compliance Program",
    programLead: "CERINS applies its Code of Business Ethics and Compliance to all employees and subcontractors. Everyone commits to it and receives regular training. The Code covers six principles:",
    principles: [
      ["Integrity", "Honest, impartial and consistent in all activities."],
      ["Conflict of Interest", "Identify, disclose and control any conflict of interest."],
      ["Confidentiality", "Protect the information of clients and partners and all business data."],
      ["Anti-Bribery and Anti-Corruption", "Zero tolerance for bribery, corruption or any improper benefit."],
      ["Fair Marketing", "Honest and transparent promotion and dealings."],
      ["Safety and Fair Labor", "A safe workplace that respects employees' rights."],
    ],
    programAfter: "The Compliance Officer supports management in implementing and monitoring the program, which is reviewed regularly for continual improvement.",
    committeeTitle: "Compliance Committee",
    committeeLead: "The committee is chaired by the CEO and includes the Compliance Officer and representatives of the business, legal and HR functions. Its duties:",
    committee: [
      "Regularly assess the effectiveness of the compliance program.",
      "Review and guide related policies.",
      "Vet key business partners and suppliers.",
      "Follow up on corrective and improvement actions.",
    ],
    sanctionsTitle: "International Sanctions Policy",
    sanctions: [
      "CERINS complies with economic and trade sanctions and embargoes issued by competent countries and international organizations.",
      "We identify, assess and control sanctions risk in all transactions, partnerships and services, based on applicable law and internal policy.",
    ],
    reportTitle: "Report a Violation",
    report: "Employees, clients and partners can report any suspected misconduct. The Compliance Officer receives and investigates every report, and all information is handled seriously, impartially and confidentially.",
    hotline: "Hotline",
  },
  accr: {
    intro: "CERINS operates accredited certification bodies and testing laboratories in Russia, Kazakhstan and Uzbekistan, and is an inspection body accredited by ANAB to ISO/IEC 17020 and a member of the TIC Council. This allows CERINS to provide EAC and GOST certification and inspection services to businesses in Korea, Vietnam, China and many other markets.",
    certTitle: "Certification and Testing",
    inspTitle: "Inspection",
    commitment: "All CERINS certification and inspection results are produced independently and impartially, strictly within the accredited or approved scope.",
    names: ["Product Certification Body", "Product Certification Body", "Testing Laboratory", "Industrial Safety Expertise", "Inspection Body", "TIC Council Member", "DGFT-Recognized Inspection Agency", "Chartered Engineer Certificate (CEC)"],
    scopes: ["EAC / TR CU", "GOST UZ", "EAC / TR CU / GOST UZ", "Industrial safety", "Inspection within the accredited scope", "Independent testing, inspection and certification", "Pre-shipment inspection for imports into India", "Chartered engineer certificates for Indian customs"],
    stds: { 6: "DGFT (India)", 7: "Institution of Engineers (India) – IEI" },
    accrNo: "Accreditation No.",
    countries: { ru: "Russia", kz: "Kazakhstan", uz: "Uzbekistan", kr: "Korea", cn: "China", vn: "Vietnam", in: "India", all: "All CERINS offices" },
  },
};

const ko: AboutContent = {
  docsTitle: "회사 소개서",
  intro: [
    "2006년에 설립된 CERINS는 1994년부터 러시아에서 쌓아 온 인증 경험과 전문성을 이어받았습니다. CERINS라는 이름은 <b>CER</b>tification(인증)과 <b>INS</b>pection(검사)을 결합한 것으로, 수출입 기업과 함께하는 두 가지 핵심 분야를 뜻합니다.",
    "러시아와 유라시아경제연합(EAEU)에서 출발한 CERINS는 중앙아시아, 유럽, 인도, 중국, 베트남으로 사업을 확대했으며, 새로운 시장에서 사무소와 파트너 네트워크를 계속 넓혀 가고 있습니다. 자체 인정 인증기관과 시험소, 그리고 세관 및 파트너와의 직접적인 협력을 바탕으로 인증·검사·시험부터 기술 문서, 통관까지 고객의 서류가 처음부터 요건에 맞도록 지원합니다.",
    "CERINS의 전문가들은 각 시장의 규정 변화를 면밀히 파악하고, 제품별로 알맞은 인증을 안내하며, 서류 준비부터 인허가 취득까지 고객과 함께합니다.",
  ],
  vision: {
    visionLabel: "비전",
    vision: "인증, 검사, 시험, 통관 지원, 인허가까지 원스톱 솔루션으로 국제 무역에서 기업이 신뢰하는 파트너가 되어, 안전하고 원활하며 효율적인 국경 간 교역에 기여합니다.",
    missionTitle: "미션",
    missionLead: "CERINS는 전문적이고 공정하며 신뢰할 수 있는 서비스로 기업이 각 시장의 품질·안전·기술·법적 요건을 충족하도록 돕습니다.",
    mission: [
      ["전문성과 고객 중심", "현장 경험과 국제 규정·표준에 대한 깊은 이해를 바탕으로 서비스를 제공하며, 시장 변화에 맞춰 지속적으로 개선합니다."],
      ["고객 정보 보안", "서비스 과정에서 받은 모든 정보와 문서는 기밀로 관리되며 정해진 목적으로만 사용됩니다."],
      ["신속성과 효율성", "명확한 절차, 적시 상담, 정확한 안내로 고객의 시간과 비용을 줄입니다."],
      ["독립성·공정성·법규 준수", "인증 및 검사 결과는 독립적인 평가, 객관적 증거와 현행 법규에 근거합니다."],
    ],
    principlesTitle: "운영 원칙",
    principlesLead: "CERINS의 모든 업무를 이끄는 세 가지 가치입니다.",
    principles: [
      ["청렴", "정직하고 독립적이며 공정하게 일하며, 개인적 이해관계나 외부 압력이 전문적 판단에 영향을 주지 않도록 합니다."],
      ["보안", "적절한 관리와 통제로 고객의 사업 데이터와 기술 정보를 보호합니다."],
      ["책임", "모든 업무에 성실히 임하고, 정확하고 투명한 정보를 제공하며 결과에 대해 설명할 준비가 되어 있습니다."],
    ],
    philosophyTitle: "경영 철학",
    slogan: "전문성으로 신뢰를 쌓고, 행동으로 믿음을 증명합니다.",
    philosophyLead: "CERINS는 단순한 서비스 제공자를 넘어, 기업이 국제 무역에서 인증·검사·규정 준수 요건을 해결하도록 함께하는 파트너입니다. 품질 유지를 위해 지속적인 교육과 관리 체계 개선에 힘쓰며, 다음에 중점을 둡니다:",
    training: [
      ["정보 보안", "고객 데이터 보호에 대한 인식과 역량 강화."],
      ["경영 시스템", "ISO/IEC 17020, ISO/IEC 17025, ISO/IEC 17065, ISO 9001."],
      ["국제 관세", "세계관세기구(WCO)의 규정과 지침."],
      ["TIC 산업 기준", "TIC Council의 원칙과 행동 강령."],
      ["제품 인증", "국제 시장의 기술 규정과 표준."],
    ],
  },
  ethics: {
    quote: "CERINS에서 기업 윤리와 컴플라이언스는 언제나 어떤 상업적 이익이나 목표보다 우선합니다.",
    programTitle: "기업 윤리 및 컴플라이언스 프로그램",
    programLead: "CERINS는 모든 임직원과 하도급업체에 기업 윤리 및 컴플라이언스 강령을 적용합니다. 모두가 준수를 약속하고 정기적으로 교육을 받습니다. 강령은 6가지 원칙으로 구성됩니다:",
    principles: [
      ["청렴", "모든 활동에서 정직하고 공정하며 일관되게 행동합니다."],
      ["이해 상충", "이해 상충 상황을 파악하고 공개하며 관리합니다."],
      ["보안", "고객과 파트너의 정보, 사업 데이터를 보호합니다."],
      ["뇌물 및 부패 방지", "뇌물, 부패 또는 부적절한 이익을 일절 용납하지 않습니다."],
      ["공정한 마케팅", "홍보와 거래에서 정직하고 투명하게 행동합니다."],
      ["안전 및 공정 노동", "안전한 근무 환경을 조성하고 근로자의 권리를 존중합니다."],
    ],
    programAfter: "컴플라이언스 책임자는 경영진이 프로그램을 시행하고 감독하도록 지원하며, 프로그램은 지속적인 개선을 위해 정기적으로 검토됩니다.",
    committeeTitle: "컴플라이언스 위원회",
    committeeLead: "위원회는 대표이사가 위원장을 맡고, 컴플라이언스 책임자와 영업·법무·인사 부문 대표로 구성됩니다. 주요 업무:",
    committee: [
      "컴플라이언스 프로그램의 효과성 정기 평가",
      "관련 정책 검토 및 지침 제공",
      "주요 사업 파트너 및 공급업체 심사",
      "시정 및 개선 조치 이행 점검",
    ],
    sanctionsTitle: "국제 제재 정책",
    sanctions: [
      "CERINS는 권한 있는 국가 및 국제기구가 시행하는 경제·무역 제재와 금수 조치를 준수합니다.",
      "모든 거래, 파트너십 및 서비스에서 현행 법규와 내부 정책에 따라 제재 관련 위험을 파악, 평가, 관리합니다.",
    ],
    reportTitle: "위반 신고",
    report: "임직원, 고객, 파트너 누구나 위반이 의심되는 행위를 신고할 수 있습니다. 컴플라이언스 책임자가 접수하여 확인하며, 모든 신고는 신중하고 공정하게, 비밀이 보장된 상태로 처리됩니다.",
    hotline: "핫라인",
  },
  accr: {
    intro: "CERINS는 러시아, 카자흐스탄, 우즈베키스탄에서 인정받은 인증기관과 시험소를 운영하고 있으며, ANAB로부터 ISO/IEC 17020 인정을 받은 검사기관이자 TIC Council 회원사입니다. 이를 바탕으로 한국, 베트남, 중국 등 여러 시장의 기업에 EAC·GOST 인증과 검사 서비스를 제공합니다.",
    certTitle: "인증 및 시험",
    inspTitle: "검사",
    commitment: "CERINS의 모든 인증 및 검사 결과는 인정 또는 승인된 범위 내에서 독립적이고 공정하게 수행됩니다.",
    names: ["제품 인증기관", "제품 인증기관", "시험소", "산업안전 심사", "검사기관", "TIC Council 회원사", "DGFT 인정 검사기관", "공인기술사 증명서 (CEC)"],
    scopes: ["EAC / TR CU", "GOST UZ", "EAC / TR CU / GOST UZ", "산업안전", "인정 범위 내 검사", "독립적인 시험·검사·인증", "인도 수입을 위한 선적 전 검사", "인도 통관용 공인기술사 증명서"],
    stds: { 6: "DGFT (인도)", 7: "인도 기술사협회 (IEI)" },
    accrNo: "인정 번호",
    countries: { ru: "러시아", kz: "카자흐스탄", uz: "우즈베키스탄", kr: "한국", cn: "중국", vn: "베트남", in: "인도", all: "CERINS 전체" },
  },
};

const ru: AboutContent = {
  docsTitle: "Презентация компании",
  intro: [
    "Компания CERINS основана в 2006 году и опирается на опыт и компетенции в области сертификации, накопленные в России с 1994 года. Название CERINS объединяет слова <b>CER</b>tification (сертификация) и <b>INS</b>pection (инспекция) — два ключевых направления, в которых CERINS помогает экспортёрам и импортёрам.",
    "Начав с России и Евразийского экономического союза (ЕАЭС), CERINS расширила деятельность на Центральную Азию, Европу, Индию, Китай и Вьетнам и продолжает развивать сеть офисов и партнёров на новых рынках. Собственные аккредитованные органы по сертификации и испытательная лаборатория, а также прямое взаимодействие с таможенными органами и партнёрами позволяют CERINS с самого начала обеспечивать соответствие документов клиентов требованиям — от сертификации, инспекции и испытаний до технической документации и таможенного оформления.",
    "Эксперты CERINS отслеживают изменения требований на каждом рынке, подбирают подходящий вид сертификации для каждой продукции и сопровождают клиентов от подготовки документов до получения разрешений.",
  ],
  vision: {
    visionLabel: "Видение",
    vision: "Стать надёжным партнёром для бизнеса в международной торговле, предлагая решения в одном окне — сертификация, инспекция, испытания, таможенное сопровождение и разрешительная документация — для безопасной, удобной и эффективной трансграничной торговли.",
    missionTitle: "Миссия",
    missionLead: "CERINS предоставляет профессиональные, беспристрастные и надёжные услуги, помогая компаниям соответствовать требованиям каждого рынка к качеству, безопасности, техническим и правовым нормам.",
    mission: [
      ["Профессионализм и ориентация на клиента", "Услуги основаны на практическом опыте и глубоком знании международных норм и стандартов и постоянно совершенствуются вместе с рынком."],
      ["Конфиденциальность информации клиентов", "Вся информация и документы, полученные при оказании услуг, хранятся в тайне и используются только по назначению."],
      ["Оперативность и эффективность", "Понятные процессы, своевременные консультации и точные рекомендации экономят время и средства клиентов."],
      ["Независимость, беспристрастность, соблюдение закона", "Результаты сертификации и инспекции основаны на независимой оценке, объективных доказательствах и действующем законодательстве."],
    ],
    principlesTitle: "Принципы работы",
    principlesLead: "Три ценности, которыми руководствуется CERINS в любой работе.",
    principles: [
      ["Честность", "Правдивость, независимость и справедливость; личные интересы и внешнее давление не влияют на профессиональные выводы."],
      ["Конфиденциальность", "Надлежащие меры управления и контроля защищают коммерческие данные и техническую информацию клиентов."],
      ["Ответственность", "Добросовестное отношение к каждой задаче, точная и прозрачная информация, готовность объяснить результаты."],
    ],
    philosophyTitle: "Философия бизнеса",
    slogan: "Репутация строится на компетентности, доверие подтверждается делами.",
    philosophyLead: "CERINS — не просто поставщик услуг, а партнёр, который помогает компаниям выполнять требования по сертификации, инспекции и соблюдению норм в международной торговле. Чтобы поддерживать качество, мы постоянно обучаем команду и совершенствуем систему менеджмента, уделяя особое внимание:",
    training: [
      ["Информационная безопасность", "повышение осведомлённости и навыков защиты данных клиентов."],
      ["Системы менеджмента", "ISO/IEC 17020, ISO/IEC 17025, ISO/IEC 17065 и ISO 9001."],
      ["Международная таможня", "правила и рекомендации Всемирной таможенной организации (ВТамО)."],
      ["Стандарты отрасли TIC", "принципы и кодекс поведения TIC Council."],
      ["Сертификация продукции", "технические регламенты и стандарты международных рынков."],
    ],
  },
  ethics: {
    quote: "В CERINS деловая этика и комплаенс всегда важнее любых коммерческих интересов и целей.",
    programTitle: "Программа деловой этики и комплаенса",
    programLead: "CERINS применяет Кодекс деловой этики и комплаенса ко всем сотрудникам и субподрядчикам. Каждый обязуется его соблюдать и регулярно проходит обучение. Кодекс включает шесть принципов:",
    principles: [
      ["Честность", "Правдивость, беспристрастность и последовательность во всех действиях."],
      ["Конфликт интересов", "Выявление, раскрытие и контроль любых конфликтов интересов."],
      ["Конфиденциальность", "Защита информации клиентов и партнёров, а также коммерческих данных."],
      ["Противодействие коррупции", "Нулевая терпимость к взяткам, коррупции и любой неправомерной выгоде."],
      ["Честный маркетинг", "Правдивость и прозрачность в продвижении и сделках."],
      ["Охрана труда и справедливые условия", "Безопасное рабочее место и уважение прав работников."],
    ],
    programAfter: "Комплаенс-офицер помогает руководству внедрять программу и контролировать её выполнение; программа регулярно пересматривается для постоянного улучшения.",
    committeeTitle: "Комитет по комплаенсу",
    committeeLead: "Комитет возглавляет генеральный директор; в него входят комплаенс-офицер и представители коммерческого, юридического и кадрового подразделений. Задачи комитета:",
    committee: [
      "Регулярная оценка эффективности программы комплаенса.",
      "Пересмотр и разъяснение соответствующих политик.",
      "Проверка ключевых деловых партнёров и поставщиков.",
      "Контроль корректирующих мер и улучшений.",
    ],
    sanctionsTitle: "Политика в отношении международных санкций",
    sanctions: [
      "CERINS соблюдает экономические и торговые санкции и эмбарго, введённые уполномоченными государствами и международными организациями.",
      "Мы выявляем, оцениваем и контролируем санкционные риски во всех сделках, партнёрствах и услугах на основе действующего законодательства и внутренней политики.",
    ],
    reportTitle: "Сообщить о нарушении",
    report: "Сотрудники, клиенты и партнёры могут сообщить о любых признаках нарушений. Комплаенс-офицер принимает и проверяет каждое сообщение; вся информация рассматривается серьёзно, беспристрастно и конфиденциально.",
    hotline: "Горячая линия",
  },
  accr: {
    intro: "CERINS располагает аккредитованными органами по сертификации и испытательными лабораториями в России, Казахстане и Узбекистане, является инспекционным органом, аккредитованным ANAB по ISO/IEC 17020, и членом TIC Council. Это позволяет CERINS оказывать услуги по сертификации EAC и GOST и инспекции компаниям в Корее, Вьетнаме, Китае и на многих других рынках.",
    certTitle: "Сертификация и испытания",
    inspTitle: "Инспекция",
    commitment: "Все результаты сертификации и инспекции CERINS выдаются независимо и беспристрастно, строго в пределах аккредитованной или утверждённой области.",
    names: ["Орган по сертификации продукции", "Орган по сертификации продукции", "Испытательная лаборатория", "Экспертиза промышленной безопасности", "Инспекционный орган", "Член TIC Council", "Инспекционная организация, признанная DGFT", "Сертификат инженера (CEC)"],
    scopes: ["EAC / ТР ТС", "GOST UZ", "EAC / ТР ТС / GOST UZ", "Промышленная безопасность", "Инспекция в рамках области аккредитации", "Независимые испытания, инспекция и сертификация", "Предотгрузочная инспекция для импорта в Индию", "Сертификаты инженера для таможни Индии"],
    stds: { 6: "DGFT (Индия)", 7: "Институт инженеров Индии (IEI)" },
    accrNo: "Аттестат аккредитации №",
    countries: { ru: "Россия", kz: "Казахстан", uz: "Узбекистан", kr: "Корея", cn: "Китай", vn: "Вьетнам", in: "Индия", all: "Вся группа CERINS" },
  },
};

const kk: AboutContent = {
  docsTitle: "Компания туралы буклет",
  intro: [
    "2006 жылы құрылған CERINS 1994 жылдан бері Ресейде жинақталған сертификаттау тәжірибесі мен біліктілігін жалғастырады. CERINS атауы <b>CER</b>tification (сертификаттау) және <b>INS</b>pection (инспекция) сөздерінен құралған — бұл CERINS экспорттаушы және импорттаушы кәсіпорындарға қолдау көрсететін екі негізгі сала.",
    "Ресей мен Еуразиялық экономикалық одақтан (ЕАЭО) бастаған CERINS қызметін Орталық Азияға, Еуропаға, Үндістанға, Қытайға және Вьетнамға кеңейтті және жаңа нарықтарда кеңселер мен серіктестер желісін дамытуды жалғастыруда. Өзінің аккредиттелген сертификаттау органдары мен сынақ зертханасының, сондай-ақ кеден органдарымен және серіктестермен тікелей жұмыстың арқасында CERINS клиенттер құжаттарының талаптарға басынан бастап сәйкес келуін қамтамасыз етеді — сертификаттау, инспекция және сынақтан бастап техникалық құжаттама мен кедендік рәсімдеуге дейін.",
    "CERINS сарапшылары әр нарықтағы талаптардың өзгерісін қадағалап, әр өнімге сәйкес сертификаттау түрін ұсынады және клиенттерді құжаттарды дайындаудан бастап рұқсат алғанға дейін сүйемелдейді.",
  ],
  vision: {
    visionLabel: "Пайым",
    vision: "Сертификаттау, инспекция, сынақ, кедендік рәсімдеуге көмек және рұқсат беру бойынша бір терезе шешімімен халықаралық саудада кәсіпорындардың сенімді серіктесі болу және шекаралық сауданың қауіпсіз, ыңғайлы әрі тиімді болуына үлес қосу.",
    missionTitle: "Миссия",
    missionLead: "CERINS кәсіби, бейтарап және сенімді қызметтер көрсетіп, кәсіпорындарға әр нарықтың сапа, қауіпсіздік, техникалық және құқықтық талаптарын орындауға көмектеседі.",
    mission: [
      ["Кәсібилік және клиентке бағдар", "Қызметтер практикалық тәжірибе мен халықаралық нормалар мен стандарттарды терең білуге негізделеді және нарықпен бірге үнемі жетілдіріледі."],
      ["Клиент ақпаратының құпиялылығы", "Қызмет көрсету барысында алынған барлық ақпарат пен құжаттар құпия сақталып, тек мақсаты бойынша пайдаланылады."],
      ["Жылдамдық және тиімділік", "Түсінікті процестер, уақтылы кеңес және нақты нұсқаулар клиенттердің уақыты мен шығынын үнемдейді."],
      ["Тәуелсіздік, бейтараптық, заңды сақтау", "Сертификаттау мен инспекция нәтижелері тәуелсіз бағалауға, объективті дәлелдерге және қолданыстағы заңнамаға негізделеді."],
    ],
    principlesTitle: "Жұмыс қағидаттары",
    principlesLead: "CERINS жұмысының барлығын бағыттайтын үш құндылық.",
    principles: [
      ["Адалдық", "Шыншылдық, тәуелсіздік және әділдік; жеке мүдде немесе сырттан қысым кәсіби қорытындыға әсер етпейді."],
      ["Құпиялылық", "Тиісті басқару және бақылау шаралары клиенттердің коммерциялық деректері мен техникалық ақпаратын қорғайды."],
      ["Жауапкершілік", "Әр тапсырмаға адал көзқарас, нақты әрі ашық ақпарат, нәтижелерді түсіндіруге дайындық."],
    ],
    philosophyTitle: "Бизнес философиясы",
    slogan: "Бедел біліктілікпен құрылады, сенім іспен дәлелденеді.",
    philosophyLead: "CERINS — жай ғана қызмет көрсетуші емес, халықаралық саудада сертификаттау, инспекция және нормаларды сақтау талаптарын шешуге көмектесетін серіктес. Сапаны сақтау үшін біз команданы үздіксіз оқытып, менеджмент жүйесін жетілдіреміз және мыналарға назар аударамыз:",
    training: [
      ["Ақпараттық қауіпсіздік", "клиент деректерін қорғау бойынша хабардарлық пен дағдыны арттыру."],
      ["Менеджмент жүйелері", "ISO/IEC 17020, ISO/IEC 17025, ISO/IEC 17065 және ISO 9001."],
      ["Халықаралық кеден", "Дүниежүзілік кеден ұйымының (ДКҰ) ережелері мен нұсқаулары."],
      ["TIC саласының стандарттары", "TIC Council қағидаттары мен әдеп кодексі."],
      ["Өнімді сертификаттау", "халықаралық нарықтардың техникалық регламенттері мен стандарттары."],
    ],
  },
  ethics: {
    quote: "CERINS-те іскерлік әдеп пен комплаенс әрқашан кез келген коммерциялық мүдде мен мақсаттан жоғары тұрады.",
    programTitle: "Іскерлік әдеп және комплаенс бағдарламасы",
    programLead: "CERINS Іскерлік әдеп және комплаенс кодексін барлық қызметкерлер мен қосалқы мердігерлерге қолданады. Әркім оны сақтауға міндеттеме алады және тұрақты оқудан өтеді. Кодекс алты қағидаттан тұрады:",
    principles: [
      ["Адалдық", "Барлық қызметте шыншыл, бейтарап және жүйелі болу."],
      ["Мүдделер қақтығысы", "Мүдделер қақтығысын анықтау, ашу және бақылау."],
      ["Құпиялылық", "Клиенттер мен серіктестер ақпаратын және коммерциялық деректерді қорғау."],
      ["Сыбайлас жемқорлыққа қарсы іс-қимыл", "Пара, сыбайлас жемқорлық немесе кез келген заңсыз пайдаға мүлдем жол бермеу."],
      ["Әділ маркетинг", "Жарнама мен мәмілелерде шыншылдық пен ашықтық."],
      ["Еңбек қауіпсіздігі және әділ еңбек", "Қауіпсіз жұмыс орны және қызметкерлер құқықтарын құрметтеу."],
    ],
    programAfter: "Комплаенс-офицер басшылыққа бағдарламаны енгізуге және бақылауға көмектеседі; бағдарлама үздіксіз жетілдіру үшін тұрақты түрде қайта қаралады.",
    committeeTitle: "Комплаенс комитеті",
    committeeLead: "Комитетті бас директор басқарады; оның құрамына комплаенс-офицер және коммерциялық, заң және кадр бөлімшелерінің өкілдері кіреді. Міндеттері:",
    committee: [
      "Комплаенс бағдарламасының тиімділігін тұрақты бағалау.",
      "Тиісті саясаттарды қайта қарау және түсіндіру.",
      "Негізгі іскер серіктестер мен жеткізушілерді тексеру.",
      "Түзету және жақсарту шараларын бақылау.",
    ],
    sanctionsTitle: "Халықаралық санкциялар саясаты",
    sanctions: [
      "CERINS уәкілетті мемлекеттер мен халықаралық ұйымдар енгізген экономикалық және сауда санкциялары мен эмбаргоны сақтайды.",
      "Біз қолданыстағы заңнама мен ішкі саясат негізінде барлық мәмілелерде, серіктестіктерде және қызметтерде санкциялық тәуекелдерді анықтаймыз, бағалаймыз және бақылаймыз.",
    ],
    reportTitle: "Бұзушылық туралы хабарлау",
    report: "Қызметкерлер, клиенттер мен серіктестер кез келген бұзушылық белгілері туралы хабарлай алады. Комплаенс-офицер әр хабарламаны қабылдап, тексереді; барлық ақпарат байыпты, бейтарап және құпия түрде қаралады.",
    hotline: "Сенім телефоны",
  },
  accr: {
    intro: "CERINS Ресей, Қазақстан және Өзбекстанда аккредиттелген сертификаттау органдары мен сынақ зертханаларын басқарады, ANAB ISO/IEC 17020 бойынша аккредиттеген инспекция органы және TIC Council мүшесі болып табылады. Осының арқасында CERINS Корея, Вьетнам, Қытай және басқа да көптеген нарықтардағы кәсіпорындарға EAC және GOST сертификаттау мен инспекция қызметтерін көрсетеді.",
    certTitle: "Сертификаттау және сынақ",
    inspTitle: "Инспекция",
    commitment: "CERINS-тің барлық сертификаттау және инспекция нәтижелері аккредиттелген немесе бекітілген сала шегінде тәуелсіз және бейтарап түрде беріледі.",
    names: ["Өнімді сертификаттау органы", "Өнімді сертификаттау органы", "Сынақ зертханасы", "Өнеркәсіптік қауіпсіздік сараптамасы", "Инспекция органы", "TIC Council мүшесі", "DGFT таныған инспекция ұйымы", "Инженер сертификаты (CEC)"],
    scopes: ["EAC / КО ТР", "GOST UZ", "EAC / КО ТР / GOST UZ", "Өнеркәсіптік қауіпсіздік", "Аккредиттеу саласы шегіндегі инспекция", "Тәуелсіз сынақ, инспекция және сертификаттау", "Үндістанға импорт үшін тиеу алдындағы инспекция", "Үндістан кедені үшін инженер сертификаттары"],
    stds: { 6: "DGFT (Үндістан)", 7: "Үндістан инженерлер институты (IEI)" },
    accrNo: "Аккредиттеу аттестаты №",
    countries: { ru: "Ресей", kz: "Қазақстан", uz: "Өзбекстан", kr: "Корея", cn: "Қытай", vn: "Вьетнам", in: "Үндістан", all: "CERINS тобы толығымен" },
  },
};

const zh: AboutContent = {
  docsTitle: "公司简介",
  intro: [
    "CERINS成立于2006年，传承了自1994年起在俄罗斯积累的认证经验与专业能力。CERINS由<b>CER</b>tification（认证）和<b>INS</b>pection（检验）组合而成，代表我们服务进出口企业的两大核心领域。",
    "CERINS从俄罗斯和欧亚经济联盟（EAEU）起步，业务已拓展至中亚、欧洲、印度、中国和越南，并持续在新市场发展办事处与合作伙伴网络。凭借自有的获认可认证机构和测试实验室，以及与海关和合作伙伴的直接合作，CERINS确保客户文件从一开始就符合要求——从认证、检验、测试到技术文件和清关。",
    "CERINS的专家团队密切关注各市场的法规变化，为每种产品推荐合适的认证类型，并从文件准备到获得许可全程陪伴客户。",
  ],
  vision: {
    visionLabel: "愿景",
    vision: "通过认证、检验、测试、清关协助及许可办理的一站式解决方案，成为国际贸易中值得企业信赖的合作伙伴，助力安全、顺畅、高效的跨境贸易。",
    missionTitle: "使命",
    missionLead: "CERINS提供专业、公正、可靠的服务，帮助企业满足各市场在质量、安全、技术和法规方面的要求。",
    mission: [
      ["专业与以客户为中心", "以实践经验和对国际法规、标准的深入理解为基础，并随市场变化持续改进。"],
      ["客户信息保密", "服务过程中获得的所有信息和文件均严格保密，仅用于既定用途。"],
      ["快速高效", "清晰的流程、及时的咨询和准确的指导，为客户节省时间和成本。"],
      ["独立、公正、守法", "认证和检验结果基于独立评估、客观证据和现行法律法规。"],
    ],
    principlesTitle: "经营原则",
    principlesLead: "指导CERINS所有工作的三项价值观。",
    principles: [
      ["诚信", "诚实、独立、公正；个人利益或外部压力绝不影响专业结论。"],
      ["保密", "通过适当的管理和控制措施，保护客户的商业数据和技术信息。"],
      ["责任", "认真对待每项工作，提供准确、透明的信息，并随时对结果作出说明。"],
    ],
    philosophyTitle: "经营理念",
    slogan: "以专业铸就信誉，以行动赢得信任。",
    philosophyLead: "CERINS不仅提供服务，更是帮助企业解决国际贸易中认证、检验和合规要求的合作伙伴。为保持服务质量，我们持续培训团队、完善管理体系，重点关注：",
    training: [
      ["信息安全", "提升保护客户数据的意识和能力。"],
      ["管理体系", "ISO/IEC 17020、ISO/IEC 17025、ISO/IEC 17065和ISO 9001。"],
      ["国际海关", "世界海关组织（WCO）的规定和指南。"],
      ["TIC行业准则", "TIC Council的原则和行为准则。"],
      ["产品认证", "国际市场的技术法规和标准。"],
    ],
  },
  ethics: {
    quote: "在CERINS，商业道德与合规始终高于任何商业利益或目标。",
    programTitle: "商业道德与合规计划",
    programLead: "CERINS的《商业道德与合规准则》适用于全体员工和分包商。每个人都承诺遵守并定期接受培训。准则包含六项原则：",
    principles: [
      ["诚信", "在所有活动中保持诚实、公正和一致。"],
      ["利益冲突", "识别、披露并控制任何利益冲突。"],
      ["保密", "保护客户、合作伙伴的信息及商业数据。"],
      ["反贿赂与反腐败", "对贿赂、腐败或任何不当利益零容忍。"],
      ["公平营销", "在推广和交易中保持诚实与透明。"],
      ["安全与公平用工", "营造安全的工作环境，尊重员工权益。"],
    ],
    programAfter: "合规官协助管理层实施和监督该计划，计划定期评审以持续改进。",
    committeeTitle: "合规委员会",
    committeeLead: "委员会由总经理担任主任，成员包括合规官以及业务、法务和人力资源部门代表。主要职责：",
    committee: [
      "定期评估合规计划的有效性。",
      "审查并指导相关政策。",
      "审核主要业务合作伙伴和供应商。",
      "跟踪纠正和改进措施的落实。",
    ],
    sanctionsTitle: "国际制裁政策",
    sanctions: [
      "CERINS遵守有权国家和国际组织实施的经济、贸易制裁及禁运措施。",
      "我们依据现行法律和内部政策，在所有交易、合作关系和服务中识别、评估并控制制裁风险。",
    ],
    reportTitle: "违规举报",
    report: "员工、客户和合作伙伴均可举报任何疑似违规行为。合规官负责受理和核实，所有信息都将得到认真、公正和保密的处理。",
    hotline: "热线",
  },
  accr: {
    intro: "CERINS在俄罗斯、哈萨克斯坦和乌兹别克斯坦运营获认可的认证机构和测试实验室，同时是获ANAB依据ISO/IEC 17020认可的检验机构及TIC Council成员。因此，CERINS能够为韩国、越南、中国等众多市场的企业提供EAC、GOST认证及检验服务。",
    certTitle: "认证与测试",
    inspTitle: "检验",
    commitment: "CERINS的所有认证和检验结果均在认可或批准的范围内独立、公正地出具。",
    names: ["产品认证机构", "产品认证机构", "测试实验室", "工业安全鉴定", "检验机构", "TIC Council成员", "DGFT认可检验机构", "特许工程师证书（CEC）"],
    scopes: ["EAC / TR CU", "GOST UZ", "EAC / TR CU / GOST UZ", "工业安全", "认可范围内的检验", "独立的测试、检验和认证", "出口至印度的装运前检验", "用于印度海关的特许工程师证书"],
    stds: { 6: "DGFT（印度）", 7: "印度工程师学会（IEI）" },
    accrNo: "认可编号",
    countries: { ru: "俄罗斯", kz: "哈萨克斯坦", uz: "乌兹别克斯坦", kr: "韩国", cn: "中国", vn: "越南", in: "印度", all: "CERINS全体" },
  },
};

const ja: AboutContent = {
  docsTitle: "会社案内",
  intro: [
    "2006年に設立されたCERINSは、1994年からロシアで培ってきた認証の経験と専門性を受け継いでいます。CERINSという名称は<b>CER</b>tification（認証）と<b>INS</b>pection（検査）を組み合わせたもので、輸出入企業を支える2つの中核分野を表しています。",
    "ロシアとユーラシア経済連合（EAEU）から始まったCERINSは、中央アジア、欧州、インド、中国、ベトナムへと事業を拡大し、新たな市場で事務所とパートナーのネットワークを広げ続けています。自社の認定認証機関と試験所、そして税関やパートナーとの直接の連携により、認証・検査・試験から技術文書、通関まで、お客様の書類が最初から要件を満たすようサポートします。",
    "CERINSの専門家は各市場の規制変更を常に把握し、製品ごとに適切な認証を案内し、書類準備から許可取得までお客様に寄り添います。",
  ],
  vision: {
    visionLabel: "ビジョン",
    vision: "認証、検査、試験、通関サポート、許認可までのワンストップソリューションで、国際貿易において企業から信頼されるパートナーとなり、安全・円滑・効率的な越境取引に貢献します。",
    missionTitle: "ミッション",
    missionLead: "CERINSは、専門的で公正かつ信頼できるサービスを通じて、企業が各市場の品質・安全・技術・法規制の要件を満たせるよう支援します。",
    mission: [
      ["専門性と顧客志向", "現場経験と国際規則・規格への深い理解に基づくサービスを提供し、市場の変化に合わせて継続的に改善します。"],
      ["顧客情報の機密保持", "サービス提供の過程で受け取ったすべての情報と書類は機密として管理し、目的以外には使用しません。"],
      ["迅速かつ効率的", "明確なプロセス、タイムリーな相談、正確な案内で、お客様の時間とコストを削減します。"],
      ["独立性・公正性・法令遵守", "認証および検査の結果は、独立した評価、客観的な証拠、現行の法令に基づきます。"],
    ],
    principlesTitle: "行動原則",
    principlesLead: "CERINSのすべての業務を導く3つの価値観です。",
    principles: [
      ["誠実", "正直・独立・公正を貫き、個人的な利害や外部からの圧力が専門的な結論に影響することはありません。"],
      ["機密保持", "適切な管理と統制により、お客様の事業データと技術情報を保護します。"],
      ["責任", "一つひとつの業務に真摯に取り組み、正確で透明性のある情報を提供し、結果について説明する用意があります。"],
    ],
    philosophyTitle: "経営理念",
    slogan: "専門性で信頼を築き、行動で信頼を証明する。",
    philosophyLead: "CERINSはサービスを提供するだけでなく、国際貿易における認証、検査、規制遵守の課題を解決するために企業と歩むパートナーです。品質を維持するため、継続的な教育とマネジメントシステムの改善に取り組み、次の点に重点を置いています：",
    training: [
      ["情報セキュリティ", "顧客データ保護に関する意識と能力の向上。"],
      ["マネジメントシステム", "ISO/IEC 17020、ISO/IEC 17025、ISO/IEC 17065、ISO 9001。"],
      ["国際税関", "世界税関機構（WCO）の規則とガイドライン。"],
      ["TIC業界基準", "TIC Councilの原則と行動規範。"],
      ["製品認証", "国際市場の技術規則と規格。"],
    ],
  },
  ethics: {
    quote: "CERINSでは、企業倫理とコンプライアンスを常にあらゆる商業的利益や目標よりも優先します。",
    programTitle: "企業倫理・コンプライアンスプログラム",
    programLead: "CERINSは、企業倫理・コンプライアンス規範をすべての従業員と協力会社に適用しています。全員が遵守を誓約し、定期的に研修を受けています。規範は次の6つの原則で構成されています：",
    principles: [
      ["誠実", "すべての活動において正直・公正・一貫した姿勢を保ちます。"],
      ["利益相反", "利益相反を特定し、開示し、管理します。"],
      ["機密保持", "お客様とパートナーの情報、事業データを保護します。"],
      ["贈収賄・汚職の防止", "贈収賄、汚職、不適切な利益供与を一切容認しません。"],
      ["公正なマーケティング", "宣伝と取引において正直かつ透明に行動します。"],
      ["安全と公正な労働", "安全な職場をつくり、従業員の権利を尊重します。"],
    ],
    programAfter: "コンプライアンス責任者は経営陣によるプログラムの実施と監督を支援し、プログラムは継続的改善のため定期的に見直されます。",
    committeeTitle: "コンプライアンス委員会",
    committeeLead: "委員会は代表取締役社長が委員長を務め、コンプライアンス責任者と営業・法務・人事部門の代表で構成されます。主な任務：",
    committee: [
      "コンプライアンスプログラムの有効性を定期的に評価",
      "関連方針の見直しと指導",
      "主要な取引先・サプライヤーの審査",
      "是正・改善措置の実施状況の確認",
    ],
    sanctionsTitle: "国際制裁ポリシー",
    sanctions: [
      "CERINSは、権限ある国家および国際機関が実施する経済・貿易制裁および禁輸措置を遵守します。",
      "現行法令と社内方針に基づき、すべての取引、提携、サービスにおいて制裁リスクを特定、評価、管理します。",
    ],
    reportTitle: "違反の報告",
    report: "従業員、お客様、パートナーは、違反が疑われる行為を報告することができます。コンプライアンス責任者が受け付けて確認し、すべての情報は真摯に、公正に、秘密を守って取り扱われます。",
    hotline: "ホットライン",
  },
  accr: {
    intro: "CERINSは、ロシア、カザフスタン、ウズベキスタンで認定された認証機関と試験所を運営し、ANABからISO/IEC 17020の認定を受けた検査機関であり、TIC Councilの会員です。これにより、韓国、ベトナム、中国をはじめ多くの市場の企業にEAC・GOST認証と検査サービスを提供しています。",
    certTitle: "認証・試験",
    inspTitle: "検査",
    commitment: "CERINSのすべての認証・検査結果は、認定または承認された範囲内で、独立かつ公正に提供されます。",
    names: ["製品認証機関", "製品認証機関", "試験所", "産業安全審査", "検査機関", "TIC Council 会員", "DGFT認定検査機関", "公認技術者証明書（CEC）"],
    scopes: ["EAC / TR CU", "GOST UZ", "EAC / TR CU / GOST UZ", "産業安全", "認定範囲内の検査", "独立した試験・検査・認証", "インド向け輸入の船積前検査", "インド通関用の公認技術者証明書"],
    stds: { 6: "DGFT（インド）", 7: "インド技術者協会（IEI）" },
    accrNo: "認定番号",
    countries: { ru: "ロシア", kz: "カザフスタン", uz: "ウズベキスタン", kr: "韓国", cn: "中国", vn: "ベトナム", in: "インド", all: "CERINSグループ全体" },
  },
};

const DICT: Partial<Record<LocaleCode, AboutContent>> = { vi, en, ko, ru, kk, zh, ja };

export function aboutContent(locale: LocaleCode): AboutContent {
  return DICT[locale] ?? en;
}

/** Page slugs handled by the structured About layouts (live slug + older seed slug). */
export const ABOUT_SLUGS = {
  intro: ["about-cerins"],
  vision: ["vision"],
  ethics: ["business-ethics-and-compliance"],
  accr: ["certificate-status", "certification-and-accreditations"],
};
