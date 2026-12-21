import type { LocaleCode } from "@/src/lib/types";

/**
 * Public-site UI text (buttons, section headings, fixed copy) for each locale.
 * Page content lives in the DB/admin; this file only covers text that is
 * written in components. ko / en / vi are reviewed; ru / kk / zh / ja fall
 * back to English until translations are added below.
 */

/** A heading with one highlighted part: pre + <hi> + post */
export interface Highlight {
  pre: string;
  hi: string;
  post: string;
}

export interface SiteText {
  common: {
    getQuote: string;
    requestQuote: string;
    contactUs: string;
    viewDetails: string;
    backTo: (title: string) => string;
    certification: string;
    inspection: string;
    backToCertification: string;
    backToInspection: string;
    needCertQuote: string;
    needCertQuoteDesc: string;
    certItems: string;
    detailItems: string;
    enquiries: string;
    inspectionEnquiry: string;
    certIntro: { pre: string; post: string };
    viewAllNews: string;
  };
  header: {
    searchPlaceholder: string;
    searchLabel: string;
    advancedSearch: string;
    advanced: string;
    groupEaeu: string;
    groupAsiaEurope: string;
    toggleMenu: string;
    verify: string;
    verifyTitle: string;
    modeLight: string;
    modeDark: string;
    // 유틸 바 왼쪽 연락처 (언어별: vi = 베트남 사무소, 그 외 = 본사)
    contactPhone: string;
    contactEmail: string;
    viewAll: string;
    viewDetail: string;
  };
  user: {
    login: string;
    myPage: string;
    admin: string;
    adminPage: string;
    logout: string;
    loggingOut: string;
  };
  footer: {
    readyToStart: string;
    tagline: string; // followed by brand name
    about: string;
    headquarters: string;
    hqAddress: string;
    email: string;
    globalOffices: string;
    officeList: string;
    rights: string;
    contact: string;
    news: string;
    privacy: string;
    terms: string;
    phone: string;
    offices: string;
    cities: string[];
    allOffices: string;
  };
  hero: {
    ourServices: string;
    playVideo: string;
    soundOn: string;
    mute: string;
    close: string;
    prevSlide: string;
    nextSlide: string;
  };
  bento: {
    eyebrow: string;
    title: Highlight;
    intro: string;
    viewMore: string;
    items: Record<
      "certification" | "inspection" | "ndt" | "fat" | "witness",
      { title: string; eyebrow: string; description: string }
    >;
  };
  process: {
    eyebrow: string;
    certItems: string;
    ariaLabel: string;
    prevCountry: string;
    nextCountry: string;
  };
  map: {
    eyebrow: string;
    title: string;
    intro: string;
    hint: string;
    ariaLabel: string;
  };
  values: {
    eyebrow: string;
    principles: string;
    clients: string;
    slides: Record<
      "speed" | "coverage" | "compliance" | "trust",
      { eyebrow: string; title: Highlight; desc: string; metric: string }
    >;
  };
  search: {
    breadcrumb: string;
    title: (q: string) => string;
    titleEmpty: string;
    count: (n: number) => string;
    prompt: string;
    noResults: (q: string) => string;
    tryAgain: string;
    notFound: string;
    contactLink: string;
    prev: string;
    next: string;
    types: Record<string, string>;
  };
  news: {
    eyebrow: string;
    title: string;
    /** Single heading of the homepage news section */
    latest: string;
    more: string;
    totalPre: string;
    totalPost: string;
    pageOf: (page: number, total: number) => string;
    colNo: string;
    colTitle: string;
    colAuthor: string;
    colDate: string;
    colCategory: string;
    filterAll: string;
    catCompany: string;
    catRegulation: string;
    catOther: string;
  };
}

const ko: SiteText = {
  common: {
    getQuote: "견적 요청",
    requestQuote: "견적 요청",
    contactUs: "문의하기",
    viewDetails: "자세히 보기",
    backTo: (t) => `${t}(으)로 돌아가기`,
    certification: "인증",
    inspection: "검사",
    backToCertification: "인증 목록으로",
    backToInspection: "검사 목록으로",
    needCertQuote: "인증 견적이 필요하신가요?",
    needCertQuoteDesc: "전문가가 제품을 검토하고 상세 제안서를 드립니다.",
    certItems: "인증 항목",
    detailItems: "세부 항목",
    enquiries: "문의",
    inspectionEnquiry: "진행하실 프로젝트가 있나요? 검사팀에 문의해 주세요.",
    certIntro: {
      pre: "CERINS는 ",
      post: " 시장을 위한 인증을 서류 준비부터 인증서 발급까지 원스톱으로 지원합니다.",
    },
    viewAllNews: "← 전체 뉴스 보기",
  },
  header: {
    searchPlaceholder: "검색",
    searchLabel: "인증 검색",
    advancedSearch: "상세 검색",
    advanced: "상세",
    groupEaeu: "EAEU · CIS",
    groupAsiaEurope: "아시아 · 유럽",
    toggleMenu: "메뉴 열기/닫기",
    verify: "인증서 조회",
    verifyTitle: "인증서 조회",
    modeLight: "밝은 화면",
    modeDark: "어두운 화면",
    contactPhone: "+82 2 337 4611",
    contactEmail: "inquiry@cerins.net",
    viewAll: "모두 보기",
    viewDetail: "자세히 보기",
  },
  user: {
    login: "로그인",
    myPage: "마이페이지",
    admin: "관리자",
    adminPage: "관리자 페이지",
    logout: "로그아웃",
    loggingOut: "로그아웃 중...",
  },
  footer: {
    readyToStart: "시작할 준비가 되셨나요?",
    tagline: "글로벌 시장 진출, 함께하는 파트너",
    about: "표준과 시장, 신뢰를 잇는 글로벌 적합성평가 파트너.",
    headquarters: "본사",
    hqAddress: "대한민국 서울",
    email: "이메일",
    globalOffices: "해외 사무소",
    officeList: "서울 · 모스크바 · 호치민",
    rights: "All rights reserved.",
    contact: "문의",
    news: "뉴스",
    privacy: "개인정보처리방침",
    terms: "이용약관",
    phone: "전화",
    offices: "사무소",
    cities: ["서울 (본사)", "모스크바, 러시아", "알마티, 카자흐스탄", "타슈켄트, 우즈베키스탄", "상하이, 중국", "호치민, 베트남", "구자라트, 인도"],
    allOffices: "전체 사무소 보기 →",
  },
  hero: {
    ourServices: "서비스 보기",
    playVideo: "소개 동영상 확대 재생",
    soundOn: "소리 켜기",
    mute: "음소거",
    close: "닫기",
    prevSlide: "이전 슬라이드",
    nextSlide: "다음 슬라이드",
  },
  bento: {
    eyebrow: "서비스",
    title: { pre: "글로벌 진출에 필요한 ", hi: "모든 것", post: "." },
    intro: "검사, 시험, 인증 및 컴플라이언스 교육 서비스를 제공합니다.",
    viewMore: "자세히 보기",
    items: {
      certification: {
        title: "인증",
        eyebrow: "시장 진입",
        description: "러시아·CIS·유럽·아시아 시장을 위한 EAC, GOST-R, CE, BIS 원스톱 인증.",
      },
      inspection: {
        title: "검사",
        eyebrow: "품질",
        description: "공인 검사원의 현장 품질검사 및 선적전 검사.",
      },
      ndt: {
        title: "비파괴 검사(NDT)",
        eyebrow: "엔지니어링",
        description: "ISO 9712 자격 기술자가 수행하는 용접부·소재 초음파 검사(UT) 및 두께 측정.",
      },
      fat: {
        title: "공급업체 평가 및 FAT",
        eyebrow: "공장",
        description: "출하 전 공급업체 역량 평가 및 공장 인수 시험(FAT).",
      },
      witness: {
        title: "제품 시험 입회",
        eyebrow: "시험",
        description: "고객을 대신하여 시험소 또는 공장에서 제품 시험에 입회합니다.",
      },
    },
  },
  process: {
    eyebrow: "국가",
    certItems: "서비스 범위",
    ariaLabel: "인증 서비스 국가",
    prevCountry: "이전 국가",
    nextCountry: "다음 국가",
  },
  map: {
    eyebrow: "서비스 커버리지",
    title: "평면 지도로 한눈에 확인하세요.",
    intro: "강조된 국가에 마우스를 올리거나 클릭하면 해당 지역의 인증 서비스 정보가 표시됩니다.",
    hint: "강조된 국가를 클릭해 보세요.",
    ariaLabel: "서비스 커버리지 지도",
  },
  values: {
    eyebrow: "CERINS를 선택하는 이유",
    principles: "운영 원칙",
    clients: "고객사 및 프로젝트",
    slides: {
      speed: {
        eyebrow: "신속성",
        title: { pre: "시장 출시 ", hi: "기간을 단축", post: "하세요." },
        desc: "인증·시험·검사를 병렬로 진행 — 품질 타협 없이 기간을 압축합니다.",
        metric: "",
      },
      coverage: {
        eyebrow: "커버리지",
        title: { pre: "모든 서비스를 ", hi: "하나의 창구로.", post: "" },
        desc: "한국·러시아·카자흐스탄·우즈베키스탄·중국·인도·베트남 사무소 — 인증, 검사, 시험, 교육을 하나의 창구에서 진행합니다.",
        metric: "7개국 7개 사무소",
      },
      compliance: {
        eyebrow: "컴플라이언스",
        title: { pre: "정확한 서류, ", hi: "원활한 통관.", post: "" },
        desc: "러시아·카자흐스탄·우즈베키스탄의 CERINS 공인 인증기관과 시험소가 처음부터 요구사항에 맞는 서류를 준비하여 통관 리스크를 줄입니다.",
        metric: "",
      },
      trust: {
        eyebrow: "신뢰",
        title: { pre: "30년 이상. ", hi: "주요 프로젝트와 대형 고객사.", post: "" },
        desc: "1994년부터 인증 분야에서 활동하며 현대중공업, 삼성, 두산, 린데, TechnipFMC 등과 함께 러시아·중앙아시아의 석유·가스, 석유화학, 에너지 프로젝트를 수행해 왔습니다.",
        metric: "1994년부터 · 서울 본사",
      },
    },
  },
  search: {
    breadcrumb: "검색",
    title: (q) => `“${q}” 검색 결과`,
    titleEmpty: "검색",
    count: (n) => `${n}건`,
    prompt: "검색어를 입력해 주세요.",
    noResults: (q) => `“${q}”에 대한 검색 결과가 없습니다.`,
    tryAgain: "다른 검색어로 다시 시도해 보세요.",
    notFound: "찾으시는 내용이 없나요?",
    contactLink: "문의하기",
    prev: "이전",
    next: "다음",
    types: { home: "홈", about: "회사소개", certification: "인증", inspection: "검사", services: "서비스", news_list: "뉴스", faq_list: "FAQ", contact: "문의", simple: "페이지", news: "뉴스", faq: "FAQ" },
  },
  news: {
    eyebrow: "최신 소식",
    title: "뉴스룸",
    latest: "최신 뉴스",
    more: "더 보기",
    totalPre: "총 ",
    totalPost: "건",
    pageOf: (p, t) => `${p} / ${t} 페이지`,
    colNo: "번호",
    colTitle: "제목",
    colAuthor: "작성자",
    colDate: "날짜",
    colCategory: "분류",
    filterAll: "전체",
    catCompany: "회사 소식",
    catRegulation: "시장 소식",
    catOther: "기타 소식",
  },
};

const en: SiteText = {
  common: {
    getQuote: "Get a Quote",
    requestQuote: "Request a Quote",
    contactUs: "Contact Us",
    viewDetails: "View Details",
    backTo: (t) => `Back to ${t}`,
    certification: "Certification",
    inspection: "Inspection",
    backToCertification: "Back to Certification",
    backToInspection: "Back to Inspection",
    needCertQuote: "Need a certification quote?",
    needCertQuoteDesc: "Our experts will review your product and provide a detailed proposal.",
    certItems: "Certification Items",
    detailItems: "Details",
    enquiries: "Enquiries",
    inspectionEnquiry: "Have a project in mind? Reach out to our inspection team.",
    certIntro: {
      pre: "CERINS provides end-to-end certification support for ",
      post: " — from documentation preparation to certificate issuance.",
    },
    viewAllNews: "← View All News",
  },
  header: {
    searchPlaceholder: "Search",
    searchLabel: "Search",
    advancedSearch: "Advanced search",
    advanced: "Advanced",
    groupEaeu: "EAEU · CIS",
    groupAsiaEurope: "Asia · Europe",
    toggleMenu: "Toggle menu",
    verify: "Verify",
    verifyTitle: "Certificate Verification",
    modeLight: "Light mode",
    modeDark: "Dark mode",
    contactPhone: "+82 2 337 4611",
    contactEmail: "inquiry@cerins.net",
    viewAll: "View all",
    viewDetail: "View details",
  },
  user: {
    login: "Login",
    myPage: "My Page",
    admin: "Admin",
    adminPage: "Admin Page",
    logout: "Logout",
    loggingOut: "Logging out...",
  },
  footer: {
    readyToStart: "Ready to start?",
    tagline: "Bring your products to global markets with",
    about: "Global conformity assessment partner, connecting standards, markets and trust.",
    headquarters: "Headquarters",
    hqAddress: "Seoul, Republic of Korea",
    email: "Email",
    globalOffices: "Global Offices",
    officeList: "Seoul · Moscow · Ho Chi Minh City",
    rights: "All rights reserved.",
    contact: "Contact",
    news: "News",
    privacy: "Privacy",
    terms: "Terms",
    phone: "Phone",
    offices: "Offices",
    cities: ["Seoul (Headquarters)", "Moscow, Russia", "Almaty, Kazakhstan", "Tashkent, Uzbekistan", "Shanghai, China", "Ho Chi Minh City, Vietnam", "Gujarat, India"],
    allOffices: "View All Offices →",
  },
  hero: {
    ourServices: "Our Services",
    playVideo: "Play introduction video",
    soundOn: "Turn sound on",
    mute: "Mute",
    close: "Close",
    prevSlide: "Previous slide",
    nextSlide: "Next slide",
  },
  bento: {
    eyebrow: "Services",
    title: { pre: "All-In ", hi: "Bundle", post: "" },
    intro: "Inspection, testing, certification and compliance training services.",
    viewMore: "View Details",
    items: {
      certification: {
        title: "Certification",
        eyebrow: "Market Access",
        description: "One-stop EAC, GOST-R, CE and BIS certification for Russia, CIS, Europe and Asia.",
      },
      inspection: {
        title: "Inspection",
        eyebrow: "Quality",
        description: "On-site quality and pre-shipment inspection by accredited inspectors.",
      },
      ndt: {
        title: "Non-Destructive Testing",
        eyebrow: "Engineering",
        description: "Ultrasonic testing (UT) of welds and materials and thickness measurement by ISO 9712 certified technicians.",
      },
      fat: {
        title: "Supplier Audit And FAT",
        eyebrow: "Factory",
        description: "Supplier capability audits and factory acceptance tests before delivery.",
      },
      witness: {
        title: "Witnessing Product Testing",
        eyebrow: "Testing",
        description: "Witnessing product tests at the laboratory or factory on the client's behalf.",
      },
    },
  },
  process: {
    eyebrow: "Countries",
    certItems: "Scope of Services",
    ariaLabel: "Certification countries",
    prevCountry: "Previous country",
    nextCountry: "Next country",
  },
  map: {
    eyebrow: "Service Coverage",
    title: "See our coverage at a glance.",
    intro: "Hover over or click a highlighted country to see the certification services for that region.",
    hint: "Click a highlighted country.",
    ariaLabel: "Service coverage map",
  },
  values: {
    eyebrow: "Why CERINS",
    principles: "Operating Principles",
    clients: "Clients & Projects",
    slides: {
      speed: {
        eyebrow: "Speed",
        title: { pre: "Cut your ", hi: "time", post: " to market." },
        desc: "Certification, testing and inspection run in parallel — shorter timelines without compromising quality.",
        metric: "",
      },
      coverage: {
        eyebrow: "Coverage",
        title: { pre: "One point of contact ", hi: "for every service.", post: "" },
        desc: "Offices in Korea, Russia, Kazakhstan, Uzbekistan, China, India and Vietnam — certification, inspection, testing and training through a single point of contact.",
        metric: "7 offices in 7 countries",
      },
      compliance: {
        eyebrow: "Compliance",
        title: { pre: "Documents done right, ", hi: "smooth customs clearance.", post: "" },
        desc: "CERINS's own accredited certification bodies and testing laboratory in Russia, Kazakhstan and Uzbekistan get your documents right from the start and reduce the risk at customs.",
        metric: "",
      },
      trust: {
        eyebrow: "Trust",
        title: { pre: "30+ years. ", hi: "Major projects and clients.", post: "" },
        desc: "Active in certification since 1994, CERINS has worked with Hyundai Heavy Industries, Samsung, Doosan, Linde, TechnipFMC and others on oil and gas, petrochemical and energy projects in Russia and Central Asia.",
        metric: "Since 1994 · Headquartered in Seoul",
      },
    },
  },
  search: {
    breadcrumb: "Search",
    title: (q) => `Search results for “${q}”`,
    titleEmpty: "Search",
    count: (n) => `${n} result${n === 1 ? "" : "s"}`,
    prompt: "Enter a search term.",
    noResults: (q) => `No results for “${q}”.`,
    tryAgain: "Try a different search term.",
    notFound: "Can’t find what you need?",
    contactLink: "Contact us",
    prev: "Previous",
    next: "Next",
    types: { home: "Home", about: "About", certification: "Certification", inspection: "Inspection", services: "Services", news_list: "News", faq_list: "FAQ", contact: "Contact", simple: "Page", news: "News", faq: "FAQ" },
  },
  news: {
    eyebrow: "Latest News",
    title: "Newsroom",
    latest: "Latest News",
    more: "View More",
    totalPre: "Total ",
    totalPost: " articles",
    pageOf: (p, t) => `Page ${p} of ${t}`,
    colNo: "No.",
    colTitle: "Title",
    colAuthor: "Author",
    colDate: "Date",
    colCategory: "Category",
    filterAll: "All",
    catCompany: "Company News",
    catRegulation: "Market News",
    catOther: "Other News",
  },
};

const vi: SiteText = {
  common: {
    getQuote: "Yêu Cầu Báo Giá",
    requestQuote: "Yêu Cầu Báo Giá",
    contactUs: "Liên Hệ",
    viewDetails: "Xem Chi Tiết",
    backTo: (t) => `Quay Lại ${t}`,
    certification: "Chứng Nhận",
    inspection: "Giám Định",
    backToCertification: "Quay Lại Chứng Nhận",
    backToInspection: "Quay Lại Giám Định",
    needCertQuote: "Cần báo giá chứng nhận?",
    needCertQuoteDesc: "Chuyên gia của chúng tôi sẽ xem xét sản phẩm và gửi đề xuất chi tiết.",
    certItems: "Hạng Mục Chứng Nhận",
    detailItems: "Hạng Mục Chi Tiết",
    enquiries: "Liên Hệ",
    inspectionEnquiry: "Bạn có dự án cần giám định? Hãy liên hệ đội ngũ giám định của chúng tôi.",
    certIntro: {
      pre: "CERINS hỗ trợ trọn gói chứng nhận cho thị trường ",
      post: " — từ chuẩn bị hồ sơ đến cấp chứng chỉ.",
    },
    viewAllNews: "← Xem Tất Cả Tin Tức",
  },
  header: {
    searchPlaceholder: "Tìm kiếm",
    searchLabel: "Tìm kiếm",
    advancedSearch: "Tìm kiếm nâng cao",
    advanced: "Nâng Cao",
    groupEaeu: "EAEU · CIS",
    groupAsiaEurope: "Châu Á · Châu Âu",
    toggleMenu: "Mở/đóng menu",
    verify: "Tra Cứu",
    verifyTitle: "Tra Cứu Chứng Chỉ",
    modeLight: "Giao diện sáng",
    modeDark: "Giao diện tối",
    contactPhone: "+84 28 3620 2526",
    contactEmail: "inquiry@cerins.net",
    viewAll: "Xem Tất Cả",
    viewDetail: "Xem Chi Tiết",
  },
  user: {
    login: "Đăng Nhập",
    myPage: "Trang Của Tôi",
    admin: "Quản Trị",
    adminPage: "Trang Quản Trị",
    logout: "Đăng Xuất",
    loggingOut: "Đang đăng xuất...",
  },
  footer: {
    readyToStart: "Sẵn sàng bắt đầu?",
    tagline: "Đưa sản phẩm của bạn ra thị trường toàn cầu cùng",
    about: "Đối tác đánh giá sự phù hợp toàn cầu, kết nối tiêu chuẩn, thị trường và niềm tin.",
    headquarters: "Trụ Sở Chính",
    hqAddress: "Seoul, Hàn Quốc",
    email: "Email",
    globalOffices: "Văn Phòng Toàn Cầu",
    officeList: "Seoul · Moscow · TP. Hồ Chí Minh",
    rights: "Bảo lưu mọi quyền.",
    contact: "Liên Hệ",
    news: "Tin Tức",
    privacy: "Chính Sách Bảo Mật",
    terms: "Điều Khoản Sử Dụng",
    phone: "Điện Thoại",
    offices: "Văn Phòng",
    cities: ["Seoul (Trụ sở chính)", "Moscow, Nga", "Almaty, Kazakhstan", "Tashkent, Uzbekistan", "Thượng Hải, Trung Quốc", "TP. Hồ Chí Minh, Việt Nam", "Gujarat, Ấn Độ"],
    allOffices: "Xem Tất Cả Văn Phòng →",
  },
  hero: {
    ourServices: "Dịch Vụ Của Chúng Tôi",
    playVideo: "Phát video giới thiệu",
    soundOn: "Bật âm thanh",
    mute: "Tắt âm thanh",
    close: "Đóng",
    prevSlide: "Slide trước",
    nextSlide: "Slide tiếp theo",
  },
  bento: {
    eyebrow: "Dịch Vụ",
    title: { pre: "Mọi thứ bạn cần để ", hi: "vươn ra toàn cầu", post: "." },
    intro: "Dịch vụ giám định, thử nghiệm, chứng nhận và đào tạo tuân thủ.",
    viewMore: "Xem Chi Tiết",
    items: {
      certification: {
        title: "Chứng Nhận",
        eyebrow: "Tiếp Cận Thị Trường",
        description: "Chứng nhận EAC, GOST-R, CE, BIS trọn gói cho thị trường Nga, CIS, châu Âu và châu Á.",
      },
      inspection: {
        title: "Giám Định",
        eyebrow: "Chất Lượng",
        description: "Giám định chất lượng tại hiện trường và trước khi xếp hàng bởi giám định viên.",
      },
      ndt: {
        title: "Kiểm Tra Không Phá Hủy",
        eyebrow: "Kỹ Thuật",
        description: "Kiểm tra siêu âm (UT) mối hàn, vật liệu và đo chiều dày bởi kỹ thuật viên chứng chỉ ISO 9712.",
      },
      fat: {
        title: "Đánh Giá Nhà Cung Cấp Và FAT",
        eyebrow: "Nhà Máy",
        description: "Đánh giá năng lực nhà cung cấp và nghiệm thu thiết bị tại nhà máy trước khi giao hàng.",
      },
      witness: {
        title: "Chứng Kiến Thử Nghiệm Sản Phẩm",
        eyebrow: "Thử Nghiệm",
        description: "Đại diện khách hàng chứng kiến thử nghiệm sản phẩm tại phòng thử nghiệm hoặc nhà máy.",
      },
    },
  },
  process: {
    eyebrow: "Quốc Gia",
    certItems: "Phạm Vi Dịch Vụ",
    ariaLabel: "Quốc gia chứng nhận",
    prevCountry: "Quốc gia trước",
    nextCountry: "Quốc gia tiếp theo",
  },
  map: {
    eyebrow: "Phạm Vi Dịch Vụ",
    title: "Xem phạm vi dịch vụ trên bản đồ.",
    intro: "Di chuột hoặc nhấp vào quốc gia được tô sáng để xem dịch vụ chứng nhận tại khu vực đó.",
    hint: "Nhấp vào một quốc gia được tô sáng.",
    ariaLabel: "Bản đồ phạm vi dịch vụ",
  },
  values: {
    eyebrow: "Vì Sao Chọn CERINS",
    principles: "Nguyên Tắc Hoạt Động",
    clients: "Khách Hàng Và Dự Án",
    slides: {
      speed: {
        eyebrow: "Tốc Độ",
        title: { pre: "Rút ngắn ", hi: "thời gian", post: " đưa sản phẩm ra thị trường." },
        desc: "Chứng nhận, thử nghiệm và giám định được triển khai song song — rút ngắn thời gian mà không đánh đổi chất lượng.",
        metric: "",
      },
      coverage: {
        eyebrow: "Phạm Vi",
        title: { pre: "Một đầu mối ", hi: "cho tất cả dịch vụ.", post: "" },
        desc: "Văn phòng tại Hàn Quốc, Nga, Kazakhstan, Uzbekistan, Trung Quốc, Ấn Độ và Việt Nam — chứng nhận, giám định, thử nghiệm và đào tạo qua một đầu mối duy nhất.",
        metric: "7 văn phòng tại 7 quốc gia",
      },
      compliance: {
        eyebrow: "Tuân Thủ",
        title: { pre: "Hồ sơ đúng chuẩn, ", hi: "thông quan suôn sẻ.", post: "" },
        desc: "Tổ chức chứng nhận và phòng thử nghiệm được công nhận của CERINS tại Nga, Kazakhstan và Uzbekistan giúp hồ sơ đúng yêu cầu ngay từ đầu, hạn chế rủi ro khi thông quan.",
        metric: "",
      },
      trust: {
        eyebrow: "Uy Tín",
        title: { pre: "30+ năm. ", hi: "Nhiều dự án và khách hàng lớn.", post: "" },
        desc: "Hoạt động trong lĩnh vực chứng nhận từ năm 1994, CERINS đồng hành cùng Hyundai Heavy Industries, Samsung, Doosan, Linde, TechnipFMC… trong các dự án dầu khí, hóa dầu và năng lượng tại Nga và Trung Á.",
        metric: "Từ năm 1994 · Trụ sở tại Seoul",
      },
    },
  },
  search: {
    breadcrumb: "Tìm Kiếm",
    title: (q) => `Kết quả tìm kiếm “${q}”`,
    titleEmpty: "Tìm Kiếm",
    count: (n) => `Tìm thấy ${n} kết quả`,
    prompt: "Vui lòng nhập từ khóa tìm kiếm.",
    noResults: (q) => `Không tìm thấy kết quả cho “${q}”.`,
    tryAgain: "Hãy thử với từ khóa khác.",
    notFound: "Không tìm thấy nội dung cần tìm?",
    contactLink: "Liên hệ chúng tôi",
    prev: "Trước",
    next: "Sau",
    types: { home: "Trang Chủ", about: "Giới Thiệu", certification: "Chứng Nhận", inspection: "Giám Định", services: "Dịch Vụ", news_list: "Tin Tức", faq_list: "FAQ", contact: "Liên Hệ", simple: "Trang", news: "Tin Tức", faq: "FAQ" },
  },
  news: {
    eyebrow: "Tin Mới Nhất",
    title: "Tin Tức",
    latest: "Tin Tức Mới Nhất",
    more: "Xem Thêm",
    totalPre: "Tổng cộng ",
    totalPost: " bài viết",
    pageOf: (p, t) => `Trang ${p}/${t}`,
    colNo: "STT",
    colTitle: "Tiêu Đề",
    colAuthor: "Người Đăng",
    colDate: "Ngày",
    colCategory: "Loại",
    filterAll: "Tất Cả",
    catCompany: "Tin Công Ty",
    catRegulation: "Tin Thị Trường",
    catOther: "Tin Khác",
  },
};

const DICTS: Partial<Record<LocaleCode, SiteText>> = { ko, en, vi };

// 뉴스 분류 라벨은 ru/kk/zh/ja 도 현지어로 (나머지 문구는 아직 영어 사전 사용)
const NEWS_LABELS: Partial<Record<LocaleCode, Pick<SiteText["news"], "filterAll" | "catCompany" | "catRegulation" | "catOther" | "colCategory" | "colTitle" | "colDate" | "latest" | "more">>> = {
  ru: { filterAll: "Все", catCompany: "Новости компании", catRegulation: "Новости рынка", catOther: "Другие новости", colCategory: "Категория", colTitle: "Заголовок", colDate: "Дата", latest: "Последние новости", more: "Смотреть все" },
  kk: { filterAll: "Барлығы", catCompany: "Компания жаңалықтары", catRegulation: "Нарық жаңалықтары", catOther: "Басқа жаңалықтар", colCategory: "Санат", colTitle: "Тақырып", colDate: "Күні", latest: "Соңғы жаңалықтар", more: "Барлығын көру" },
  zh: { filterAll: "全部", catCompany: "公司新闻", catRegulation: "市场动态", catOther: "其他资讯", colCategory: "类别", colTitle: "标题", colDate: "日期", latest: "最新新闻", more: "查看更多" },
  ja: { filterAll: "すべて", catCompany: "会社ニュース", catRegulation: "市場ニュース", catOther: "その他のお知らせ", colCategory: "カテゴリー", colTitle: "タイトル", colDate: "日付", latest: "最新ニュース", more: "もっと見る" },
};

// Mega menu links for locales without their own dictionary.
const MENU_LABELS: Partial<Record<LocaleCode, { viewAll: string; viewDetail: string }>> = {
  ru: { viewAll: "Смотреть все", viewDetail: "Подробнее" },
  kk: { viewAll: "Барлығын көру", viewDetail: "Толығырақ" },
  zh: { viewAll: "查看全部", viewDetail: "查看详情" },
  ja: { viewAll: "すべて見る", viewDetail: "詳しく見る" },
};

// Nhãn nhỏ trên số lớn ở khung quốc gia trang chủ.
const PROCESS_EYEBROW: Partial<Record<LocaleCode, string>> = {
  ru: "Страны",
  kk: "Елдер",
  zh: "国家",
  ja: "国・地域",
};
// Nhãn "Phạm Vi Dịch Vụ" trên khung quốc gia trang chủ.
const PROCESS_ITEMS: Partial<Record<LocaleCode, string>> = {
  ru: "Сфера услуг",
  kk: "Қызмет аясы",
  zh: "服务范围",
  ja: "サービス範囲",
};


// "Why CERINS" screen (homepage page 4) and the map eyebrow for locales without their own dictionary.
const VALUES_TEXT: Partial<Record<LocaleCode, SiteText["values"]>> = {
  ru: {
    eyebrow: "Почему CERINS",
    principles: "Принципы работы",
    clients: "Клиенты и проекты",
    slides: {
      speed: { eyebrow: "Скорость", title: { pre: "Сократите ", hi: "срок", post: " вывода продукции на рынок." }, desc: "Сертификация, испытания и инспекция ведутся параллельно — сроки короче без ущерба для качества.", metric: "" },
      coverage: { eyebrow: "Охват", title: { pre: "Единое окно ", hi: "для всех услуг.", post: "" }, desc: "Офисы в Корее, России, Казахстане, Узбекистане, Китае, Индии и Вьетнаме — сертификация, инспекция, испытания и обучение через единое окно.", metric: "7 офисов в 7 странах" },
      compliance: { eyebrow: "Соответствие", title: { pre: "Документы без ошибок, ", hi: "таможня без задержек.", post: "" }, desc: "Собственные аккредитованные органы по сертификации и испытательная лаборатория CERINS в России, Казахстане и Узбекистане готовят документы правильно с первого раза и снижают риски на таможне.", metric: "" },
      trust: { eyebrow: "Надёжность", title: { pre: "Более 30 лет. ", hi: "Крупные проекты и клиенты.", post: "" }, desc: "Работая в сфере сертификации с 1994 года, CERINS сотрудничает с Hyundai Heavy Industries, Samsung, Doosan, Linde, TechnipFMC и другими компаниями в нефтегазовых, нефтехимических и энергетических проектах в России и Центральной Азии.", metric: "С 1994 года · Штаб-квартира в Сеуле" },
    },
  },
  kk: {
    eyebrow: "Неліктен CERINS",
    principles: "Жұмыс қағидаттары",
    clients: "Клиенттер мен жобалар",
    slides: {
      speed: { eyebrow: "Жылдамдық", title: { pre: "Өнімді нарыққа шығару ", hi: "мерзімін", post: " қысқартыңыз." }, desc: "Сертификаттау, сынақ және инспекция қатар жүргізіледі — сапаны төмендетпей мерзімді қысқартамыз.", metric: "" },
      coverage: { eyebrow: "Қамту", title: { pre: "Барлық қызметке ", hi: "бір терезе.", post: "" }, desc: "Корея, Ресей, Қазақстан, Өзбекстан, Қытай, Үндістан және Вьетнамдағы кеңселер — сертификаттау, инспекция, сынақ және оқыту бір терезе арқылы.", metric: "7 елде 7 кеңсе" },
      compliance: { eyebrow: "Сәйкестік", title: { pre: "Дұрыс құжаттар, ", hi: "кедергісіз кеден.", post: "" }, desc: "CERINS-тің Ресей, Қазақстан және Өзбекстандағы аккредиттелген сертификаттау органдары мен сынақ зертханасы құжаттарды басынан дұрыс дайындап, кедендегі тәуекелді азайтады.", metric: "" },
      trust: { eyebrow: "Сенімділік", title: { pre: "30 жылдан астам. ", hi: "Ірі жобалар мен клиенттер.", post: "" }, desc: "1994 жылдан бері сертификаттау саласында жұмыс істейтін CERINS Ресей мен Орталық Азиядағы мұнай-газ, мұнай-химия және энергетика жобаларында Hyundai Heavy Industries, Samsung, Doosan, Linde, TechnipFMC және басқа компаниялармен бірге жұмыс істеді.", metric: "1994 жылдан бері · Бас кеңсе Сеулде" },
    },
  },
  zh: {
    eyebrow: "为什么选择 CERINS",
    principles: "运营原则",
    clients: "客户与项目",
    slides: {
      speed: { eyebrow: "速度", title: { pre: "缩短产品", hi: "上市时间", post: "。" }, desc: "认证、测试与检验同步推进——在不牺牲质量的前提下缩短周期。", metric: "" },
      coverage: { eyebrow: "覆盖", title: { pre: "一个窗口，", hi: "全部服务。", post: "" }, desc: "在韩国、俄罗斯、哈萨克斯坦、乌兹别克斯坦、中国、印度和越南设有办事处——认证、检验、测试与培训均通过一个窗口完成。", metric: "7个国家 · 7个办事处" },
      compliance: { eyebrow: "合规", title: { pre: "文件准确，", hi: "清关顺畅。", post: "" }, desc: "CERINS 在俄罗斯、哈萨克斯坦和乌兹别克斯坦拥有自己的获认可认证机构和测试实验室，从一开始就确保文件符合要求，降低清关风险。", metric: "" },
      trust: { eyebrow: "信誉", title: { pre: "30余年。", hi: "重大项目与大型客户。", post: "" }, desc: "自1994年起从事认证业务，CERINS 与现代重工、三星、斗山、林德、TechnipFMC 等企业合作，参与俄罗斯和中亚的油气、石化及能源项目。", metric: "始于1994年 · 总部位于首尔" },
    },
  },
  ja: {
    eyebrow: "CERINSが選ばれる理由",
    principles: "運営方針",
    clients: "顧客とプロジェクト",
    slides: {
      speed: { eyebrow: "スピード", title: { pre: "製品の市場投入までの", hi: "期間を短縮", post: "。" }, desc: "認証・試験・検査を並行して進め、品質を損なうことなく期間を短縮します。", metric: "" },
      coverage: { eyebrow: "対応範囲", title: { pre: "すべてのサービスを", hi: "ひとつの窓口で。", post: "" }, desc: "韓国、ロシア、カザフスタン、ウズベキスタン、中国、インド、ベトナムに拠点——認証、検査、試験、研修をひとつの窓口で対応します。", metric: "7カ国・7拠点" },
      compliance: { eyebrow: "コンプライアンス", title: { pre: "正確な書類、", hi: "スムーズな通関。", post: "" }, desc: "ロシア、カザフスタン、ウズベキスタンにあるCERINS自社の認定認証機関と試験所が、最初から要件に合った書類を整え、通関リスクを抑えます。", metric: "" },
      trust: { eyebrow: "信頼", title: { pre: "30年以上。", hi: "大型プロジェクトと主要顧客。", post: "" }, desc: "1994年から認証分野で活動し、現代重工業、サムスン、斗山、リンデ、TechnipFMCなどとともに、ロシア・中央アジアの石油・ガス、石油化学、エネルギー案件を手がけてきました。", metric: "1994年から・ソウル本社" },
    },
  },
};

// "Services" screen (homepage page 2) for locales without their own dictionary.
const BENTO_TEXT: Partial<Record<LocaleCode, SiteText["bento"]>> = {
  ru: {
    eyebrow: "Услуги",
    title: { pre: "Всё, что нужно для ", hi: "выхода на мировой рынок", post: "." },
    intro: "Инспекция, испытания, сертификация и обучение требованиям соответствия.",
    viewMore: "Подробнее",
    items: {
      certification: { title: "Сертификация", eyebrow: "Доступ на рынок", description: "Сертификация EAC, ГОСТ Р, CE и BIS по принципу единого окна для России, СНГ, Европы и Азии." },
      inspection: { title: "Инспекция", eyebrow: "Качество", description: "Инспекция качества на месте и предотгрузочная инспекция аккредитованными инспекторами." },
      ndt: { title: "Неразрушающий контроль", eyebrow: "Инжиниринг", description: "Ультразвуковой контроль (УЗК) сварных швов и материалов и толщинометрия специалистами, сертифицированными по ISO 9712." },
      fat: { title: "Аудит поставщика и FAT", eyebrow: "Производство", description: "Аудит возможностей поставщика и заводские приёмочные испытания до отгрузки." },
      witness: { title: "Присутствие на испытаниях продукции", eyebrow: "Испытания", description: "Присутствие на испытаниях продукции в лаборатории или на заводе от имени клиента." },
    },
  },
  kk: {
    eyebrow: "Қызметтер",
    title: { pre: "Әлемдік нарыққа шығуға ", hi: "қажеттің бәрі", post: "." },
    intro: "Инспекция, сынақ, сертификаттау және сәйкестік талаптары бойынша оқыту.",
    viewMore: "Толығырақ",
    items: {
      certification: { title: "Сертификаттау", eyebrow: "Нарыққа шығу", description: "Ресей, ТМД, Еуропа және Азия үшін EAC, ГОСТ Р, CE және BIS сертификаттауы бір терезе қағидатымен." },
      inspection: { title: "Инспекция", eyebrow: "Сапа", description: "Аккредиттелген инспекторлардың орнындағы сапа инспекциясы және тиеу алдындағы инспекция." },
      ndt: { title: "Бұзбайтын бақылау", eyebrow: "Инжиниринг", description: "ISO 9712 бойынша сертификатталған мамандардың дәнекерлеу жіктері мен материалдарды ультрадыбыстық бақылауы (UT) және қалыңдықты өлшеуі." },
      fat: { title: "Жеткізушіні бағалау және FAT", eyebrow: "Өндіріс", description: "Жөнелту алдында жеткізушінің мүмкіндігін бағалау және зауыттық қабылдау сынақтары." },
      witness: { title: "Өнім сынақтарына қатысу", eyebrow: "Сынақ", description: "Клиент атынан зертханада немесе зауытта өнім сынақтарына қатысу." },
    },
  },
  zh: {
    eyebrow: "服务",
    title: { pre: "走向", hi: "全球", post: "所需的一切。" },
    intro: "检验、测试、认证及合规培训服务。",
    viewMore: "查看详情",
    items: {
      certification: { title: "认证", eyebrow: "市场准入", description: "面向俄罗斯、独联体、欧洲和亚洲的 EAC、GOST-R、CE 和 BIS 一站式认证。" },
      inspection: { title: "检验", eyebrow: "质量", description: "由认可检验员进行现场质量检验和装运前检验。" },
      ndt: { title: "无损检测", eyebrow: "工程", description: "由ISO 9712认证人员进行焊缝和材料超声检测（UT）及测厚。" },
      fat: { title: "供应商评估和 FAT", eyebrow: "工厂", description: "发货前的供应商能力评估及工厂验收测试。" },
      witness: { title: "产品测试见证", eyebrow: "测试", description: "代表客户在实验室或工厂见证产品测试。" },
    },
  },
  ja: {
    eyebrow: "サービス",
    title: { pre: "グローバル展開に", hi: "必要なすべて", post: "。" },
    intro: "検査、試験、認証、コンプライアンス研修のサービス。",
    viewMore: "詳しく見る",
    items: {
      certification: { title: "認証", eyebrow: "市場参入", description: "ロシア、CIS、欧州、アジア向けのEAC、GOST-R、CE、BIS認証をワンストップで。" },
      inspection: { title: "検査", eyebrow: "品質", description: "認定検査員による現地品質検査と船積前検査。" },
      ndt: { title: "非破壊検査", eyebrow: "エンジニアリング", description: "ISO 9712認証技術者による溶接部・材料の超音波探傷検査（UT）と板厚測定。" },
      fat: { title: "サプライヤー評価とFAT", eyebrow: "工場", description: "出荷前のサプライヤー能力評価と工場立会検査（FAT）。" },
      witness: { title: "製品試験の立会い", eyebrow: "試験", description: "お客様に代わり、試験所や工場で製品試験に立ち会います。" },
    },
  },
};
// 0165 (Brian 18/12): câu giới thiệu ở chân trang cho ru/kk/zh/ja (trước hiện tiếng Anh).
// 0198: chân trang RU/KK/ZH/JA (trước hiện tiếng Anh: Headquarters, Offices, tên thành phố…).
type FooterText = Pick<SiteText["footer"], "headquarters" | "hqAddress" | "phone" | "email" | "offices" | "cities" | "allOffices" | "rights">;
const FOOTER_TEXT: Partial<Record<LocaleCode, FooterText>> = {
  ru: {
    headquarters: "Головной офис", hqAddress: "Сеул, Республика Корея", phone: "Телефон", email: "Эл. почта", offices: "Офисы",
    cities: ["Сеул (головной офис)", "Москва, Россия", "Алматы, Казахстан", "Ташкент, Узбекистан", "Шанхай, Китай", "Хошимин, Вьетнам", "Гуджарат, Индия"],
    allOffices: "Все офисы →", rights: "Все права защищены.",
  },
  kk: {
    headquarters: "Бас кеңсе", hqAddress: "Сеул, Корея Республикасы", phone: "Телефон", email: "Эл. пошта", offices: "Кеңселер",
    cities: ["Сеул (бас кеңсе)", "Мәскеу, Ресей", "Алматы, Қазақстан", "Ташкент, Өзбекстан", "Шанхай, Қытай", "Хошимин, Вьетнам", "Гуджарат, Үндістан"],
    allOffices: "Барлық кеңселер →", rights: "Барлық құқықтар қорғалған.",
  },
  zh: {
    headquarters: "总部", hqAddress: "韩国首尔", phone: "电话", email: "邮箱", offices: "办事处",
    cities: ["首尔（总部）", "俄罗斯 莫斯科", "哈萨克斯坦 阿拉木图", "乌兹别克斯坦 塔什干", "中国 上海", "越南 胡志明市", "印度 古吉拉特"],
    allOffices: "查看全部办事处 →", rights: "版权所有。",
  },
  ja: {
    headquarters: "本社", hqAddress: "韓国・ソウル", phone: "電話", email: "メール", offices: "拠点",
    cities: ["ソウル（本社）", "ロシア・モスクワ", "カザフスタン・アルマトイ", "ウズベキスタン・タシケント", "中国・上海", "ベトナム・ホーチミン", "インド・グジャラート"],
    allOffices: "すべての拠点を見る →", rights: "無断転載を禁じます。",
  },
};

const FOOTER_ABOUT: Partial<Record<LocaleCode, string>> = {
  ru: "Глобальный партнёр по оценке соответствия, объединяющий стандарты, рынки и доверие.",
  kk: "Стандарттарды, нарықтар мен сенімді байланыстыратын жаһандық сәйкестікті бағалау серіктесі.",
  zh: "连接标准、市场与信任的全球合格评定合作伙伴。",
  ja: "規格・市場・信頼をつなぐ、グローバルな適合性評価パートナー。",
};
const MAP_EYEBROW: Partial<Record<LocaleCode, string>> = {
  ru: "Сфера услуг",
  kk: "Қызмет аясы",
  zh: "服务范围",
  ja: "サービス範囲",
};

export function siteText(locale: LocaleCode): SiteText {
  const base = DICTS[locale] ?? en;
  if (DICTS[locale]) return base;
  const nl = NEWS_LABELS[locale];
  const ml = MENU_LABELS[locale];
  // 0128: dải "Sẵn sàng bắt đầu?" ở chân trang + nút báo giá dùng bản dịch đã có của trang landing (trước hiện tiếng Anh ở ru/kk/zh/ja).
  const lt = LANDING_TEXT[locale];
  return {
    ...base,
    common: lt?.quote ? { ...base.common, getQuote: lt.quote } : base.common,
    footer: { ...base.footer, ...(lt?.ready ? { readyToStart: lt.ready } : {}), ...(lt?.tagline ? { tagline: lt.tagline } : {}), ...(FOOTER_ABOUT[locale] ? { about: FOOTER_ABOUT[locale] } : {}), ...(FOOTER_TEXT[locale] ?? {}) },
    news: nl ? { ...base.news, ...nl } : base.news,
    header: ml ? { ...base.header, ...ml } : base.header,
    values: VALUES_TEXT[locale] ?? base.values,
    bento: BENTO_TEXT[locale] ?? base.bento,
    map: MAP_EYEBROW[locale] ? { ...base.map, eyebrow: MAP_EYEBROW[locale]! } : base.map,
    hero: HERO_SOUND[locale] ? { ...base.hero, ...HERO_SOUND[locale] } : base.hero,
    process: {
      ...base.process,
      ...(PROCESS_EYEBROW[locale] ? { eyebrow: PROCESS_EYEBROW[locale]! } : {}),
      ...(PROCESS_ITEMS[locale] ? { certItems: PROCESS_ITEMS[locale]! } : {}),
    },
  };
}

// 0195: nút âm thanh / đóng của khung video chúc mừng trang chủ (trước hiện tiếng Anh ở ru/kk/zh/ja).
const HERO_SOUND: Partial<Record<LocaleCode, { soundOn: string; mute: string; close: string }>> = {
  ru: { soundOn: "Включить звук", mute: "Выключить звук", close: "Закрыть" },
  kk: { soundOn: "Дыбысты қосу", mute: "Дыбысты өшіру", close: "Жабу" },
  zh: { soundOn: "开启声音", mute: "静音", close: "关闭" },
  ja: { soundOn: "音声をオン", mute: "ミュート", close: "閉じる" },
};

/** Trang nước dạng landing (Chứng Nhận › Việt Nam, Châu Âu…): nút tư vấn nổi + nhãn nút báo giá và dải "Sẵn sàng bắt đầu?" dưới banner
 *  khi từ điển chung chưa có bản dịch (ru/kk/zh/ja). tagline luôn được nối thêm chữ CERINS phía sau. */
type LandingText = { needAdvice: string; quote?: string; ready?: string; tagline?: string };
const LANDING_TEXT: Partial<Record<LocaleCode, LandingText>> = {
  vi: { needAdvice: "Liên Hệ" },
  en: { needAdvice: "Contact Us" },
  ko: { needAdvice: "문의하기" },
  ru: { needAdvice: "Связаться с нами", quote: "Запросить цену", ready: "Готовы начать?", tagline: "Выведите вашу продукцию на мировые рынки вместе с" },
  kk: { needAdvice: "Байланысу", quote: "Баға сұрау", ready: "Бастауға дайынсыз ба?", tagline: "Өніміңізді әлемдік нарықтарға шығаратын серіктесіңіз —" },
  zh: { needAdvice: "联系我们", quote: "申请报价", ready: "准备好开始了吗？", tagline: "助您的产品走向全球市场 ——" },
  ja: { needAdvice: "お問い合わせ", quote: "見積依頼", ready: "始める準備はできましたか？", tagline: "貴社製品を世界市場へ導くパートナー ——" },
};

export function landingText(locale: LocaleCode): LandingText {
  return LANDING_TEXT[locale] ?? LANDING_TEXT.en!;
}

/** Trang Giám Định (bố cục xanh dầu – cam): nhãn thanh mục, tiêu đề các phần, bảng tra cứu và lưu đồ 4 bước. */
export type InspectionText = {
  overview: string;
  services: string;
  chooseType: string;
  process: string;
  processTitle: string;
  lookup: string;
  byCountry: string;
  colCountry: string;
  colItem: string;
  colGoods: string;
  viewDetail: string;
  steps: { title: string; desc: string }[];
  /** 0162: câu tuyên bố độc lập loại A ở cuối trang /inspection (chỉ vi/en/ko; ngôn ngữ khác không hiện). */
  statement?: string;
};
const INSPECTION_TEXT: Record<LocaleCode, InspectionText> = {
  vi: {
    overview: "Tổng Quan", services: "Dịch Vụ", chooseType: "Chọn Loại Giám Định", process: "Quy Trình",
    processTitle: "Giám Định Diễn Ra Thế Nào", lookup: "Tra Cứu", byCountry: "Hạng Mục Giám Định Theo Nước",
    colCountry: "Nước Nhập Khẩu", colItem: "Hạng Mục", colGoods: "Hàng Hóa", viewDetail: "Xem Chi Tiết ›",
    statement: "CERINS không cung cấp dịch vụ tư vấn đối với các đối tượng thuộc phạm vi giám định được công nhận độc lập loại A hoặc sản phẩm tương tự cạnh tranh, và không chứng nhận sản phẩm mà CERINS đã tư vấn. Để được trao đổi chi tiết, vui lòng liên hệ inquiry@cerins.net.",
    steps: [
      { title: "Đăng Ký Giám Định", desc: "Thống nhất phạm vi giám định theo hợp đồng dịch vụ ký với CERINS." },
      { title: "Kiểm Tra Tại Hiện Trường", desc: "Kiểm tra số lượng, chất lượng, đóng gói và ký mã hiệu của lô hàng tại nhà máy, kho hoặc cảng." },
      { title: "Lấy Mẫu Và Thử Nghiệm", desc: "Lấy mẫu đại diện, niêm phong và gửi phòng thử nghiệm theo hợp đồng hoặc tiêu chuẩn." },
      { title: "Báo Cáo Hoặc Chứng Thư", desc: "Báo cáo hoặc chứng thư giám định theo yêu cầu của nhà xuất khẩu, nhà nhập khẩu, bằng ngôn ngữ theo yêu cầu của khách hàng." },
    ],
  },
  en: {
    overview: "Overview", services: "Services", chooseType: "Choose An Inspection Type", process: "Process",
    processTitle: "How Inspection Works", lookup: "Lookup", byCountry: "Inspection Items By Country",
    colCountry: "Importing Country", colItem: "Item", colGoods: "Goods", viewDetail: "View Details ›",
    statement: "CERINS does not provide consultancy on items within its Type A accredited inspection scope or similar competitive items, and does not certify products on which it has provided consultancy. For details, please contact inquiry@cerins.net.",
    steps: [
      { title: "Inspection Booking", desc: "Agree the inspection scope under the service contract signed with CERINS." },
      { title: "On-Site Inspection", desc: "Check the quantity, quality, packing and marking of the shipment at the factory, warehouse or port." },
      { title: "Sampling And Testing", desc: "Take representative samples, seal them and send them to the laboratory as per the contract or standard." },
      { title: "Report Or Certificate", desc: "Inspection report or certificate as required by the exporter or importer, in the language requested by the customer." },
    ],
  },
  ko: {
    overview: "개요", services: "서비스", chooseType: "검사 유형 선택", process: "절차",
    processTitle: "검사 진행 방식", lookup: "조회", byCountry: "국가별 검사 항목",
    colCountry: "수입국", colItem: "항목", colGoods: "대상 품목", viewDetail: "자세히 보기 ›",
    statement: "CERINS는 공인된 독립 A형 검사 범위에 해당하는 대상 또는 이와 유사한 경쟁 제품에 대해 컨설팅을 제공하지 않으며, CERINS가 컨설팅한 제품은 인증하지 않습니다. 자세한 내용은 inquiry@cerins.net으로 문의해 주십시오.",
    steps: [
      { title: "검사 신청", desc: "CERINS와 체결한 서비스 계약에 따라 검사 범위를 확정합니다." },
      { title: "현장 검사", desc: "공장, 창고 또는 항만에서 화물의 수량, 품질, 포장 및 화인을 검사합니다." },
      { title: "샘플링 및 시험", desc: "대표 샘플을 채취·봉인하여 계약 또는 표준에 따라 시험소로 보냅니다." },
      { title: "보고서 또는 증명서", desc: "수출자·수입자의 요청에 따라 고객이 요청한 언어로 검사 보고서 또는 증명서를 발행합니다." },
    ],
  },
  zh: {
    overview: "概览", services: "服务", chooseType: "选择检验类型", process: "流程",
    processTitle: "检验如何进行", lookup: "查询", byCountry: "按国家查询检验项目",
    colCountry: "进口国", colItem: "项目", colGoods: "货物", viewDetail: "查看详情 ›",
    steps: [
      { title: "申请检验", desc: "按照与CERINS签订的服务合同确定检验范围。" },
      { title: "现场检验", desc: "在工厂、仓库或港口检查货物的数量、质量、包装和唛头。" },
      { title: "抽样与测试", desc: "抽取代表性样品，封样后按合同或标准送实验室测试。" },
      { title: "报告或证书", desc: "按出口商、进口商的要求，以客户要求的语言出具检验报告或证书。" },
    ],
  },
  ru: {
    overview: "Обзор", services: "Услуги", chooseType: "Выберите вид инспекции", process: "Процесс",
    processTitle: "Как проходит инспекция", lookup: "Справочник", byCountry: "Виды инспекции по странам",
    colCountry: "Страна импорта", colItem: "Вид", colGoods: "Товары", viewDetail: "Подробнее ›",
    steps: [
      { title: "Заявка на инспекцию", desc: "Согласование объёма инспекции по договору оказания услуг с CERINS." },
      { title: "Инспекция на месте", desc: "Проверка количества, качества, упаковки и маркировки партии на заводе, складе или в порту." },
      { title: "Отбор проб и испытания", desc: "Отбор представительных проб, опломбирование и направление в лабораторию согласно договору или стандарту." },
      { title: "Отчёт или сертификат", desc: "Отчёт или сертификат инспекции по требованию экспортёра, импортёра на языке по выбору клиента." },
    ],
  },
  kk: {
    overview: "Шолу", services: "Қызметтер", chooseType: "Инспекция түрін таңдаңыз", process: "Процесс",
    processTitle: "Инспекция қалай жүргізіледі", lookup: "Анықтама", byCountry: "Елдер бойынша инспекция түрлері",
    colCountry: "Импорттаушы ел", colItem: "Түрі", colGoods: "Тауарлар", viewDetail: "Толығырақ ›",
    steps: [
      { title: "Инспекцияға өтінім", desc: "CERINS-пен жасалған қызмет көрсету шарты бойынша инспекция көлемін келісу." },
      { title: "Орнында инспекция", desc: "Зауытта, қоймада немесе портта партияның саны, сапасы, қаптамасы мен таңбалануын тексеру." },
      { title: "Сынама алу және сынақ", desc: "Өкілді сынамаларды алу, пломбалау және шартқа не стандартқа сәйкес зертханаға жіберу." },
      { title: "Есеп немесе сертификат", desc: "Экспорттаушының, импорттаушының талабы бойынша, клиент сұраған тілде инспекция есебі немесе сертификаты." },
    ],
  },
  ja: {
    overview: "概要", services: "サービス", chooseType: "検査の種類を選ぶ", process: "プロセス",
    processTitle: "検査の流れ", lookup: "一覧", byCountry: "国別の検査項目",
    colCountry: "輸入国", colItem: "項目", colGoods: "対象貨物", viewDetail: "詳しく見る ›",
    steps: [
      { title: "検査の申込", desc: "CERINSと締結したサービス契約に基づき検査範囲を確定します。" },
      { title: "現地検査", desc: "工場、倉庫または港で貨物の数量、品質、梱包、荷印を検査します。" },
      { title: "サンプリングと試験", desc: "代表サンプルを採取・封印し、契約または規格に従って試験所へ送ります。" },
      { title: "報告書または証明書", desc: "輸出者・輸入者の要請に応じ、お客様指定の言語で検査報告書または証明書を発行します。" },
    ],
  },
};

export function inspectionText(locale: LocaleCode): InspectionText {
  return INSPECTION_TEXT[locale] ?? INSPECTION_TEXT.en;
}

// Thanh menu dưới (điện thoại, máy tính bảng) + nhóm menu Chứng Nhận.
export type MobileNavText = { home: string; menu: string; search: string; byRegion: string; byType: string; pickMarket: string; isoLine: string; viewAll: string };
const MOBILE_NAV_TEXT: Record<string, MobileNavText> = {
  vi: { home: "Trang Chủ", menu: "Menu", search: "Tìm Kiếm", byRegion: "Theo Khu Vực", byType: "Theo Loại Dịch Vụ", pickMarket: "Chọn thị trường xuất khẩu", isoLine: "Tư vấn áp dụng ISO", viewAll: "Xem Tất Cả" },
  en: { home: "Home", menu: "Menu", search: "Search", byRegion: "By Region", byType: "By Service Type", pickMarket: "Choose your export market", isoLine: "ISO implementation consulting", viewAll: "View All" },
  ko: { home: "홈", menu: "메뉴", search: "검색", byRegion: "지역별", byType: "서비스 유형별", pickMarket: "수출 시장을 선택하세요", isoLine: "ISO 도입 컨설팅", viewAll: "전체 보기" },
  zh: { home: "首页", menu: "菜单", search: "搜索", byRegion: "按地区", byType: "按服务类型", pickMarket: "选择出口市场", isoLine: "ISO体系建立咨询", viewAll: "查看全部" },
  ru: { home: "Главная", menu: "Меню", search: "Поиск", byRegion: "По регионам", byType: "По видам услуг", pickMarket: "Выберите рынок экспорта", isoLine: "Консалтинг по внедрению ISO", viewAll: "Смотреть все" },
  kk: { home: "Басты бет", menu: "Мәзір", search: "Іздеу", byRegion: "Аймақ бойынша", byType: "Қызмет түрі бойынша", pickMarket: "Экспорт нарығын таңдаңыз", isoLine: "ISO енгізу бойынша кеңес", viewAll: "Барлығын көру" },
  ja: { home: "ホーム", menu: "メニュー", search: "検索", byRegion: "地域別", byType: "サービス別", pickMarket: "輸出先の市場を選択", isoLine: "ISO導入コンサルティング", viewAll: "すべて見る" },
};
export function mobileNavText(locale: LocaleCode): MobileNavText {
  return MOBILE_NAV_TEXT[locale] ?? MOBILE_NAV_TEXT.en;
}

/** Nhóm "Theo Loại Dịch Vụ" trong menu Chứng Nhận: nhóm có link chứa product-certification hoặc management-systems (chưa có trang thì link "#management-systems" = chữ mờ). */
export const CERT_TYPE_HREF = /(product-certification|management-systems)/;

/** Dịch vụ chưa mở: nhãn "Sắp Ra Mắt" ở menu và thẻ trang chủ. 0162: trang Logistics đã gỡ (Brian 17/12) → hiện không có dịch vụ nào (regex không khớp gì). */
export const COMING_SOON_HREF = /(?!)/;
const COMING_SOON_LABEL: Record<LocaleCode, string> = {
  vi: "Sắp Ra Mắt", en: "Coming Soon", ko: "준비 중", ru: "Скоро", kk: "Жақында", zh: "即将开放", ja: "準備中",
};
export function comingSoonLabel(locale: LocaleCode): string {
  return COMING_SOON_LABEL[locale] ?? COMING_SOON_LABEL.en;
}
