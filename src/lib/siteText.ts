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
      "certification" | "inspection" | "ndt" | "documentation" | "pm" | "customs",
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
    about: "표준과 시장, 신뢰를 잇는 글로벌 인증·검사 파트너.",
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
    eyebrow: "CERINS Services",
    title: { pre: "글로벌 진출에 필요한 ", hi: "모든 것", post: "." },
    intro: "검사, 비파괴 검사, 인증, 프로젝트 관리, 문서 작성, 통관 대행까지 하나의 창구로...",
    viewMore: "자세히 보기",
    items: {
      certification: {
        title: "인증",
        eyebrow: "시장 진입",
        description: "러시아·CIS·유럽·아시아 시장을 위한 EAC, GOST-R, CE, BIS 원스톱 인증.",
      },
      inspection: {
        title: "선적 전 검사",
        eyebrow: "품질",
        description: "30개국 이상 공인 검사원의 현장 품질검사 및 선적전 검사.",
      },
      ndt: {
        title: "NDT & 실험실 시험",
        eyebrow: "엔지니어링",
        description: "초음파·방사선·자기 — 파괴 및 비파괴 검사.",
      },
      documentation: {
        title: "서류 작성",
        eyebrow: "컴플라이언스",
        description: "목적국 기준에 맞춘 서류 작성·번역·공증.",
      },
      pm: {
        title: "프로젝트 관리",
        eyebrow: "조율",
        description: "다국가·다업체 무역 프로젝트 일괄 관리.",
      },
      customs: {
        title: "통관 대리",
        eyebrow: "통관",
        description: "러시아·CIS·베트남·한국 자체 면허 통관사 운영.",
      },
    },
  },
  process: {
    eyebrow: "인증 서비스 국가",
    certItems: "인증 항목",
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
    slides: {
      speed: {
        eyebrow: "신속성",
        title: { pre: "시장 출시 기간을 ", hi: "몇 달", post: " 단축하세요." },
        desc: "인증·시험·서류를 병렬로 진행 — 품질 타협 없이 기간을 압축합니다.",
        metric: "EAC + GOST-R 평균 6~8주 처리",
      },
      coverage: {
        eyebrow: "커버리지",
        title: { pre: "하나의 창구. ", hi: "러시아부터 베트남까지.", post: "" },
        desc: "서울·모스크바·호치민 직영 사무소 — CIS·EU·걸프·남아시아 공인 파트너 네트워크.",
        metric: "30개국 이상 · 직영 사무소 3개",
      },
      compliance: {
        eyebrow: "컴플라이언스",
        title: { pre: "감사 수준의 ", hi: "모든 인증서.", post: "" },
        desc: "TR CU·GOST-R·CE·BIS 인증기관 직접 계약. 재판매 없이, 통관에서 놀랄 일 없습니다.",
        metric: "2024년 통관 거절 0건",
      },
      trust: {
        eyebrow: "신뢰",
        title: { pre: "15년. ", hi: "1,000건 이상의 프로젝트.", post: "" },
        desc: "현대급 OEM 수출부터 첫 수출 중소기업까지 — 2009년부터 동일한 전문 팀이 함께합니다.",
        metric: "2009년 설립 · 서울 본사",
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
    about: "Global certification and inspection partner, connecting standards, markets and trust.",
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
    eyebrow: "CERINS Services",
    title: { pre: "Everything you need to ", hi: "go global", post: "." },
    intro: "One point of contact for inspection, non-destructive testing, certification, project management, documentation and customs brokerage...",
    viewMore: "View Details",
    items: {
      certification: {
        title: "Certification",
        eyebrow: "Market Access",
        description: "One-stop EAC, GOST-R, CE and BIS certification for Russia, CIS, Europe and Asia.",
      },
      inspection: {
        title: "Pre-Shipment Inspection",
        eyebrow: "Quality",
        description: "On-site quality and pre-shipment inspection by accredited inspectors in 30+ countries.",
      },
      ndt: {
        title: "NDT & Laboratory Testing",
        eyebrow: "Engineering",
        description: "Ultrasonic, radiographic and magnetic — destructive and non-destructive testing.",
      },
      documentation: {
        title: "Documentation",
        eyebrow: "Compliance",
        description: "Document preparation, translation and notarization to destination-country rules.",
      },
      pm: {
        title: "Project Management",
        eyebrow: "Coordination",
        description: "End-to-end management of multi-country, multi-supplier trade projects.",
      },
      customs: {
        title: "Customs Brokerage",
        eyebrow: "Customs",
        description: "Licensed in-house customs brokers in Russia, CIS, Vietnam and Korea.",
      },
    },
  },
  process: {
    eyebrow: "Certification Countries",
    certItems: "Certification Items",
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
    slides: {
      speed: {
        eyebrow: "Speed",
        title: { pre: "Cut ", hi: "months", post: " from your time to market." },
        desc: "Certification, testing and documents run in parallel — shorter timelines without compromising quality.",
        metric: "EAC + GOST-R in 6–8 weeks on average",
      },
      coverage: {
        eyebrow: "Coverage",
        title: { pre: "One point of contact. ", hi: "From Russia to Vietnam.", post: "" },
        desc: "Own offices in Seoul, Moscow and Ho Chi Minh City — an accredited partner network across CIS, EU, the Gulf and South Asia.",
        metric: "30+ countries · 3 own offices",
      },
      compliance: {
        eyebrow: "Compliance",
        title: { pre: "Every certificate, ", hi: "audit-ready.", post: "" },
        desc: "Direct contracts with TR CU, GOST-R, CE and BIS certification bodies. No resellers, no surprises at customs.",
        metric: "Zero customs rejections in 2024",
      },
      trust: {
        eyebrow: "Trust",
        title: { pre: "15 years. ", hi: "1,000+ projects.", post: "" },
        desc: "From large OEM exporters to first-time SME exporters — the same expert team since 2009.",
        metric: "Founded 2009 · Headquartered in Seoul",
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
    about: "Đối tác chứng nhận và giám định toàn cầu, kết nối tiêu chuẩn, thị trường và niềm tin.",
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
    eyebrow: "CERINS Services",
    title: { pre: "Mọi thứ bạn cần để ", hi: "vươn ra toàn cầu", post: "." },
    intro: "Một đầu mối cho giám định, kiểm tra không phá hủy, chứng nhận, quản lý dự án, lập hồ sơ và đại lý hải quan...",
    viewMore: "Xem Chi Tiết",
    items: {
      certification: {
        title: "Chứng Nhận",
        eyebrow: "Tiếp Cận Thị Trường",
        description: "Chứng nhận EAC, GOST-R, CE, BIS trọn gói cho thị trường Nga, CIS, châu Âu và châu Á.",
      },
      inspection: {
        title: "Giám Định Trước Khi Xếp Hàng",
        eyebrow: "Chất Lượng",
        description: "Giám định chất lượng tại hiện trường và trước khi xếp hàng bởi giám định viên tại hơn 30 quốc gia.",
      },
      ndt: {
        title: "Kiểm Tra Không Phá Hủy",
        eyebrow: "Kỹ Thuật",
        description: "Siêu âm, chụp ảnh phóng xạ, từ tính — thử nghiệm phá hủy và không phá hủy tại phòng thí nghiệm.",
      },
      documentation: {
        title: "Lập Hồ Sơ",
        eyebrow: "Tuân Thủ",
        description: "Lập hồ sơ, dịch thuật và công chứng theo quy định của nước nhập khẩu.",
      },
      pm: {
        title: "Quản Lý Dự Án",
        eyebrow: "Điều Phối",
        description: "Quản lý trọn gói các dự án thương mại nhiều quốc gia, nhiều nhà cung cấp.",
      },
      customs: {
        title: "Đại Lý Hải Quan",
        eyebrow: "Thông Quan",
        description: "Đại lý hải quan có giấy phép tại Nga, CIS, Việt Nam và Hàn Quốc.",
      },
    },
  },
  process: {
    eyebrow: "Quốc Gia Chứng Nhận",
    certItems: "Hạng Mục Chứng Nhận",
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
    slides: {
      speed: {
        eyebrow: "Tốc Độ",
        title: { pre: "Rút ngắn ", hi: "nhiều tháng", post: " để đưa sản phẩm ra thị trường." },
        desc: "Chứng nhận, thử nghiệm và hồ sơ được triển khai song song — rút ngắn thời gian mà không đánh đổi chất lượng.",
        metric: "EAC + GOST-R trung bình 6–8 tuần",
      },
      coverage: {
        eyebrow: "Phạm Vi",
        title: { pre: "Một đầu mối. ", hi: "Từ Nga đến Việt Nam.", post: "" },
        desc: "Văn phòng trực tiếp tại Seoul, Moscow và TP. Hồ Chí Minh — mạng lưới đối tác được công nhận tại CIS, EU, vùng Vịnh và Nam Á.",
        metric: "Hơn 30 quốc gia · 3 văn phòng trực tiếp",
      },
      compliance: {
        eyebrow: "Tuân Thủ",
        title: { pre: "Mọi chứng chỉ ", hi: "đều sẵn sàng cho đánh giá.", post: "" },
        desc: "Hợp đồng trực tiếp với các tổ chức chứng nhận TR CU, GOST-R, CE và BIS. Không qua trung gian, không bất ngờ khi thông quan.",
        metric: "Không lô hàng nào bị từ chối thông quan năm 2024",
      },
      trust: {
        eyebrow: "Uy Tín",
        title: { pre: "15 năm. ", hi: "Hơn 1,000 dự án.", post: "" },
        desc: "Từ các nhà xuất khẩu OEM lớn đến doanh nghiệp nhỏ và vừa lần đầu xuất khẩu — cùng một đội ngũ chuyên gia từ năm 2009.",
        metric: "Thành lập năm 2009 · Trụ sở tại Seoul",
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
const NEWS_LABELS: Partial<Record<LocaleCode, Pick<SiteText["news"], "filterAll" | "catCompany" | "catRegulation" | "catOther" | "colCategory" | "colTitle" | "colDate">>> = {
  ru: { filterAll: "Все", catCompany: "Новости компании", catRegulation: "Новости рынка", catOther: "Другие новости", colCategory: "Категория", colTitle: "Заголовок", colDate: "Дата" },
  kk: { filterAll: "Барлығы", catCompany: "Компания жаңалықтары", catRegulation: "Нарық жаңалықтары", catOther: "Басқа жаңалықтар", colCategory: "Санат", colTitle: "Тақырып", colDate: "Күні" },
  zh: { filterAll: "全部", catCompany: "公司新闻", catRegulation: "市场动态", catOther: "其他资讯", colCategory: "类别", colTitle: "标题", colDate: "日期" },
  ja: { filterAll: "すべて", catCompany: "会社ニュース", catRegulation: "市場ニュース", catOther: "その他のお知らせ", colCategory: "カテゴリー", colTitle: "タイトル", colDate: "日付" },
};

// Mega menu links for locales without their own dictionary.
const MENU_LABELS: Partial<Record<LocaleCode, { viewAll: string; viewDetail: string }>> = {
  ru: { viewAll: "Смотреть все", viewDetail: "Подробнее" },
  kk: { viewAll: "Барлығын көру", viewDetail: "Толығырақ" },
  zh: { viewAll: "查看全部", viewDetail: "查看详情" },
  ja: { viewAll: "すべて見る", viewDetail: "詳しく見る" },
};

type BentoLabels = { title: SiteText["bento"]["title"]; intro: string; items: Record<keyof SiteText["bento"]["items"], string> };
const BENTO_LABELS: Partial<Record<LocaleCode, BentoLabels>> = {
  ru: { title: { pre: "Всё, что нужно, чтобы ", hi: "выйти на мировой рынок", post: "." }, intro: "Единое контактное лицо для инспекции, неразрушающего контроля, сертификации, управления проектами, подготовки документации и таможенного представительства...", items: { certification: "Сертификация", inspection: "Предотгрузочная Инспекция", ndt: "Неразрушающий Контроль (НК)", documentation: "Техническая документация", pm: "Управление проектами", customs: "Логистика и таможенное оформление" } },
  kk: { title: { pre: "Әлемдік нарыққа ", hi: "шығуға қажеттінің бәрі", post: "." }, intro: "Инспекция, бұзбайтын бақылау, сертификаттау, жобаларды басқару, құжаттама дайындау және кеден өкілдігі үшін бір байланыс орталығы...", items: { certification: "Сертификаттау", inspection: "Тиеу Алдындағы Инспекция", ndt: "Бұзбайтын Бақылау (ББ)", documentation: "Техникалық құжаттама", pm: "Жобаларды басқару", customs: "Логистика және кедендік рәсімдеу" } },
  zh: { title: { pre: "走向", hi: "全球市场", post: "所需的一切。" }, intro: "检验、无损检测、认证、项目管理、文件编制和报关代理，一个窗口全部对接……", items: { certification: "认证", inspection: "装运前检验", ndt: "无损检测（NDT）", documentation: "技术文件", pm: "项目管理", customs: "物流与报关" } },
  ja: { title: { pre: "", hi: "グローバル展開", post: "に必要なすべてを。" }, intro: "検査、非破壊検査、認証、プロジェクト管理、書類作成、通関代理まで、ひとつの窓口で……", items: { certification: "認証", inspection: "船積前検査", ndt: "非破壊検査（NDT）", documentation: "技術文書作成", pm: "プロジェクト管理", customs: "物流・通関" } },
};
function bentoWith(b: SiteText["bento"], l: BentoLabels): SiteText["bento"] {
  const items = { ...b.items };
  for (const k of Object.keys(items) as (keyof typeof items)[]) items[k] = { ...items[k], title: l.items[k] };
  return { ...b, title: l.title, intro: l.intro, items };
}

export function siteText(locale: LocaleCode): SiteText {
  const base = DICTS[locale] ?? en;
  if (DICTS[locale]) return base;
  const nl = NEWS_LABELS[locale];
  const ml = MENU_LABELS[locale];
  const bl = BENTO_LABELS[locale];
  return {
    ...base,
    news: nl ? { ...base.news, ...nl } : base.news,
    header: ml ? { ...base.header, ...ml } : base.header,
    bento: bl ? bentoWith(base.bento, bl) : base.bento,
  };
}
