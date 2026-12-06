// Ảnh chụp chữ thẻ dịch vụ trên các trang nước (Dịch Vụ Của CERINS), 7 ngôn ngữ – dùng cho trang Chứng Nhận Sản Phẩm.
// [tên, mô tả]. Sửa chữ trên trang nước thì cập nhật lại ở đây.
export const SERVICE_CARDS: Record<string, Record<string, [string, string]>> = {
  "ko": {
    "russia-trcu": [
      "TR CU / EAC",
      "EAEU 기술규정에 따른 인증 및 적합성 선언 등록으로 러시아와 EAEU 회원국 내 유통 지원."
    ],
    "russia-trcu-ex": [
      "TR CU Ex",
      "TR CU 012/2011에 따른 폭발 위험 환경용 설비 인증."
    ],
    "russia-gost-r": [
      "GOST R",
      "TR CU 적용 범위 밖의 제품에 대한 자율 인증을 포함한 러시아 국가 표준 체계 인증."
    ],
    "kazakhstan-gost-k": [
      "GOST K",
      "해당 제품에 대한 카자흐스탄 국가 표준 체계 인증."
    ],
    "cemark": [
      "CE 마킹 컨설팅",
      "제품군별로 적용되는 EU 지침·규정(기계 규정, EMC, LVD, RoHS 등)과 CE 마킹 로드맵을 확인합니다."
    ],
    "eu-technical-file": [
      "기술문서 & EU DoC",
      "법령별로 올바른 양식과 내용에 맞게 기술문서(Technical File)와 EU 적합성 선언서 작성을 안내합니다."
    ],
    "ccc": [
      "CCC 인증 자문",
      "CCC 목록에 따른 제품 검토, 서류 안내, 형식시험 및 공장심사 준비."
    ],
    "india-bis-isi": [
      "BIS 자문 – ISI 마크",
      "품질관리명령(QCO) 대상 제품: 서류, 시험, 공장심사 준비 안내."
    ],
    "india-bis-crs": [
      "BIS 자문 – CRS 등록",
      "전자·IT 제품: BIS 인정 시험소 시험 및 등록 안내."
    ],
    "vietnam-lotrinh": [
      "기술규정 적합성 인증",
      "국내 생산품 및 수입품의 QCVN 적합성 인증 및 선언 자문, 올바른 평가 방식 적용."
    ],
    "vietnam-lotrinh-hopchuan": [
      "표준 적합성 인증",
      "기업이 필요하거나 법령에서 인용하는 경우 TCVN/사내표준 적합성 인증 및 선언 자문."
    ],
    "vietnam-cr": [
      "CR 적합성 마크",
      "시행규칙 14/2026/TT-BKHCN 부록 I에 따른 CR 마크 사용 조건·절차, 형태 및 표시 위치 자문."
    ],
    "russia-ise": [
      "산업안전 심사",
      "산업안전 관리 대상 설비, 기계, 시설에 대한 안전 평가 및 심사."
    ],
    "russia-fire-safety": [
      "소방안전 인증",
      "제품 및 설비의 소방안전 요건 적합성 평가 및 인증."
    ],
    "russia-metrology": [
      "계량기 형식승인",
      "러시아 계량 규정에 따른 계량기 형식승인 및 등록 지원."
    ],
    "russia-hygiene": [
      "위생역학 등록",
      "위생역학 관리 대상 제품의 국가 등록(SGR)."
    ],
    "russia-medical": [
      "의료기기 등록",
      "로스즈드라브나드조르 의료기기 등록 지원."
    ]
  },
  "en": {
    "russia-trcu": [
      "TR CU / EAC",
      "Certification and registration of declarations of conformity under EAEU technical regulations for circulation in Russia and all EAEU member states."
    ],
    "russia-trcu-ex": [
      "TR CU Ex",
      "Certification of equipment for use in explosive atmospheres under TR CU 012/2011."
    ],
    "russia-gost-r": [
      "GOST R",
      "Certification under the Russian national standards system, including voluntary certification for products outside the scope of TR CU."
    ],
    "kazakhstan-gost-k": [
      "GOST K",
      "Certification under the Kazakhstan national standards system for applicable products."
    ],
    "cemark": [
      "CE Marking Consulting",
      "Identify the applicable EU directives and regulations (Machinery Regulation, EMC, LVD, RoHS…) and the CE marking roadmap for each product line."
    ],
    "eu-technical-file": [
      "Technical File & EU DoC",
      "Guidance on preparing the Technical File and the EU Declaration of Conformity in the correct format and content for each piece of legislation."
    ],
    "ccc": [
      "CCC Certification Consulting",
      "Product review against the CCC catalogue, documentation guidance, type testing and factory audit preparation."
    ],
    "india-bis-isi": [
      "BIS Consulting – ISI Mark",
      "Products under Quality Control Orders (QCO): guidance on documentation, testing and factory audit preparation."
    ],
    "india-bis-crs": [
      "BIS Consulting – CRS Registration",
      "Electronics and IT products: guidance on testing at BIS-recognised laboratories and registration."
    ],
    "vietnam-lotrinh": [
      "Technical Regulation Conformity Certification",
      "Advice on certification and declaration of conformity with QCVN for domestically manufactured and imported products, using the correct assessment method."
    ],
    "vietnam-lotrinh-hopchuan": [
      "Standard Conformity Certification",
      "Advice on certification and declaration of conformity with TCVN / company standards when needed by the business or required by regulations."
    ],
    "vietnam-cr": [
      "CR Conformity Mark",
      "Advice on the conditions and procedure for using the CR mark, its shape and placement under Annex I of Circular 14/2026/TT-BKHCN."
    ],
    "russia-ise": [
      "Industrial Safety Expertise",
      "Assessment and safety expertise for equipment, machinery and facilities subject to industrial safety regulation."
    ],
    "russia-fire-safety": [
      "Fire Safety Certification",
      "Assessment and certification of conformity with fire safety requirements for products and equipment."
    ],
    "russia-metrology": [
      "Measuring Instrument Type Approval",
      "Support for type approval and registration of measuring instruments under Russian metrology regulations."
    ],
    "russia-hygiene": [
      "Sanitary-Epidemiological Registration",
      "State registration (SGR) for products subject to sanitary-epidemiological control."
    ],
    "russia-medical": [
      "Medical Device Registration",
      "Support for medical device registration with Roszdravnadzor."
    ]
  },
  "vi": {
    "russia-trcu": [
      "TR CU / EAC",
      "Chứng nhận và đăng ký công bố hợp chuẩn theo Quy chuẩn kỹ thuật EAEU, giúp sản phẩm lưu thông tại Nga và các nước thành viên EAEU."
    ],
    "russia-trcu-ex": [
      "TR CU Ex",
      "Chứng nhận thiết bị sử dụng trong môi trường có nguy cơ cháy nổ theo TR CU 012/2011."
    ],
    "russia-gost-r": [
      "GOST R",
      "Chứng nhận theo hệ thống tiêu chuẩn quốc gia Nga, gồm chứng nhận tự nguyện cho sản phẩm ngoài phạm vi TR CU."
    ],
    "kazakhstan-gost-k": [
      "GOST K",
      "Chứng nhận theo hệ thống tiêu chuẩn quốc gia Kazakhstan cho các sản phẩm thuộc diện áp dụng."
    ],
    "cemark": [
      "Tư Vấn Dấu CE",
      "Xác định chỉ thị, quy định EU áp dụng (Quy định Máy, EMC, LVD, RoHS…) và lộ trình gắn dấu CE cho từng dòng sản phẩm."
    ],
    "eu-technical-file": [
      "Hồ Sơ Kỹ Thuật & EU DoC",
      "Hướng dẫn lập Technical File và Tuyên bố Phù hợp EU đúng mẫu, đúng nội dung theo từng văn bản."
    ],
    "ccc": [
      "Tư Vấn Chứng Nhận CCC",
      "Rà soát sản phẩm theo danh mục CCC, hướng dẫn hồ sơ, thử nghiệm mẫu và chuẩn bị đánh giá nhà máy."
    ],
    "india-bis-isi": [
      "Tư Vấn BIS – Dấu ISI",
      "Sản phẩm thuộc Lệnh kiểm soát chất lượng (QCO): hướng dẫn hồ sơ, thử nghiệm và chuẩn bị đánh giá nhà máy."
    ],
    "india-bis-crs": [
      "Tư Vấn BIS – Đăng Ký CRS",
      "Sản phẩm điện tử, công nghệ thông tin: hướng dẫn thử nghiệm tại phòng thử nghiệm được BIS công nhận và đăng ký."
    ],
    "vietnam-lotrinh": [
      "Chứng Nhận Hợp Quy",
      "Tư vấn chứng nhận và công bố hợp quy theo QCVN cho sản phẩm sản xuất trong nước và hàng nhập khẩu, đúng phương thức đánh giá."
    ],
    "vietnam-lotrinh-hopchuan": [
      "Chứng Nhận Hợp Chuẩn",
      "Tư vấn chứng nhận và công bố hợp chuẩn theo TCVN / tiêu chuẩn cơ sở khi doanh nghiệp cần hoặc khi văn bản viện dẫn."
    ],
    "vietnam-cr": [
      "Dấu Hợp Quy CR",
      "Tư vấn điều kiện và quy trình sử dụng dấu CR, hình dạng và vị trí thể hiện theo Phụ lục I Thông tư 14/2026/TT-BKHCN."
    ],
    "russia-ise": [
      "Thẩm Định An Toàn Công Nghiệp",
      "Đánh giá, thẩm định an toàn cho thiết bị, máy móc và công trình thuộc diện quản lý an toàn công nghiệp."
    ],
    "russia-fire-safety": [
      "Chứng Nhận An Toàn Phòng Cháy Chữa Cháy",
      "Đánh giá và chứng nhận sự phù hợp với yêu cầu an toàn phòng cháy chữa cháy cho sản phẩm, thiết bị."
    ],
    "russia-metrology": [
      "Phê Duyệt Mẫu Phương Tiện Đo",
      "Hỗ trợ phê duyệt mẫu và đăng ký phương tiện đo theo quy định đo lường của Nga."
    ],
    "russia-hygiene": [
      "Đăng Ký Vệ Sinh Dịch Tễ",
      "Đăng ký nhà nước (SGR) cho sản phẩm thuộc diện kiểm soát vệ sinh dịch tễ."
    ],
    "russia-medical": [
      "Đăng Ký Trang Thiết Bị Y Tế",
      "Hỗ trợ đăng ký thiết bị y tế tại Roszdravnadzor."
    ]
  },
  "ru": {
    "russia-trcu": [
      "ТР ТС / EAC",
      "Сертификация и регистрация деклараций о соответствии по техническим регламентам ЕАЭС для обращения в России и странах ЕАЭС."
    ],
    "russia-trcu-ex": [
      "ТР ТС Ex",
      "Сертификация оборудования для взрывоопасных сред по ТР ТС 012/2011."
    ],
    "russia-gost-r": [
      "ГОСТ Р",
      "Сертификация в национальной системе стандартизации России, включая добровольную сертификацию продукции вне области ТР ТС."
    ],
    "kazakhstan-gost-k": [
      "ГОСТ К",
      "Сертификация в национальной системе стандартизации Казахстана для соответствующей продукции."
    ],
    "cemark": [
      "Консультации по маркировке CE",
      "Определение применимых директив и регламентов ЕС (Регламент о машинах, EMC, LVD, RoHS…) и дорожной карты маркировки CE для каждой линейки продукции."
    ],
    "eu-technical-file": [
      "Техническое досье и EU DoC",
      "Помощь в подготовке технического досье и Декларации соответствия ЕС по правильной форме и содержанию для каждого акта."
    ],
    "ccc": [
      "Консультации по сертификации CCC",
      "Проверка продукции по перечню CCC, документы, испытания образцов и подготовка к аудиту производства."
    ],
    "india-bis-isi": [
      "Консультации BIS – знак ISI",
      "Продукция по приказам о контроле качества (QCO): документы, испытания и подготовка к аудиту производства."
    ],
    "india-bis-crs": [
      "Консультации BIS – регистрация CRS",
      "Электроника и ИТ-продукция: испытания в признанных BIS лабораториях и регистрация."
    ],
    "vietnam-lotrinh": [
      "Сертификация соответствия",
      "Консультации по сертификации и декларированию соответствия QCVN для продукции местного производства и импортных товаров с применением правильной схемы оценки."
    ],
    "vietnam-lotrinh-hopchuan": [
      "Сертификация соответствия стандартам",
      "Консультации по сертификации и декларированию соответствия TCVN / стандартам организации, когда это нужно предприятию или требуется нормативными актами."
    ],
    "vietnam-cr": [
      "Знак CR",
      "Консультации по условиям и порядку использования знака CR, его форме и месту нанесения согласно Приложению I Циркуляра 14/2026/TT-BKHCN."
    ],
    "russia-ise": [
      "Экспертиза промышленной безопасности",
      "Оценка безопасности оборудования, машин и объектов, подлежащих надзору в области промышленной безопасности."
    ],
    "russia-fire-safety": [
      "Сертификация пожарной безопасности",
      "Оценка и сертификация продукции и оборудования на соответствие требованиям пожарной безопасности."
    ],
    "russia-metrology": [
      "Утверждение типа средств измерений",
      "Утверждение типа и внесение средств измерений в реестр по правилам метрологии России."
    ],
    "russia-hygiene": [
      "Санитарно-эпидемиологическая регистрация",
      "Государственная регистрация (СГР) продукции, подлежащей санитарно-эпидемиологическому контролю."
    ],
    "russia-medical": [
      "Регистрация медицинских изделий",
      "Сопровождение регистрации медицинских изделий в Росздравнадзоре."
    ]
  },
  "kk": {
    "russia-trcu": [
      "КО ТР / EAC",
      "Ресей мен ЕАЭО елдерінде айналым үшін ЕАЭО техникалық регламенттері бойынша сертификаттау және сәйкестік декларацияларын тіркеу."
    ],
    "russia-trcu-ex": [
      "КО ТР Ex",
      "TR CU 012/2011 бойынша жарылыс қаупі бар ортада қолданылатын жабдықты сертификаттау."
    ],
    "russia-gost-r": [
      "ГОСТ Р",
      "Ресейдің ұлттық стандарттар жүйесі бойынша сертификаттау, оның ішінде КО ТР аясынан тыс өнімдерге ерікті сертификаттау."
    ],
    "kazakhstan-gost-k": [
      "ГОСТ К",
      "Қолданылатын өнімдерге Қазақстанның ұлттық стандарттар жүйесі бойынша сертификаттау."
    ],
    "cemark": [
      "CE таңбалау бойынша кеңес",
      "Әр өнім желісі үшін қолданылатын ЕО директивалары мен регламенттерін (Машиналар туралы регламент, EMC, LVD, RoHS…) және CE таңбалау жол картасын анықтау."
    ],
    "eu-technical-file": [
      "Техникалық құжаттама және EU DoC",
      "Әр акт бойынша техникалық құжаттаманы және ЕО сәйкестік декларациясын дұрыс нысан мен мазмұнда дайындауға нұсқау беру."
    ],
    "ccc": [
      "CCC сертификаттау бойынша кеңес",
      "Өнімді CCC тізімі бойынша тексеру, құжаттар, үлгілерді сынау және өндіріс аудитіне дайындық."
    ],
    "india-bis-isi": [
      "BIS кеңесі – ISI таңбасы",
      "Сапаны бақылау бұйрықтарындағы (QCO) өнім: құжаттар, сынақ және өндіріс аудитіне дайындық."
    ],
    "india-bis-crs": [
      "BIS кеңесі – CRS тіркеу",
      "Электроника және АТ өнімдері: BIS мойындаған зертханаларда сынақ және тіркеу."
    ],
    "vietnam-lotrinh": [
      "Техникалық регламентке сәйкестікті сертификаттау",
      "Отандық өндіріс өнімдері мен импорттық тауарлар үшін QCVN-ге сәйкестікті сертификаттау және жариялау бойынша дұрыс бағалау схемасын қолдана отырып кеңес беру."
    ],
    "vietnam-lotrinh-hopchuan": [
      "Стандарттарға сәйкестікті сертификаттау",
      "Кәсіпорынға қажет болғанда немесе нормативтік актілер талап еткенде TCVN / ұйым стандарттарына сәйкестікті сертификаттау және жариялау бойынша кеңес беру."
    ],
    "vietnam-cr": [
      "CR белгісі",
      "14/2026/TT-BKHCN Циркулярының I қосымшасына сәйкес CR белгісін пайдалану шарттары мен тәртібі, оның пішіні мен орналасуы бойынша кеңес беру."
    ],
    "russia-ise": [
      "Өнеркәсіптік қауіпсіздік сараптамасы",
      "Өнеркәсіптік қауіпсіздік бақылауындағы жабдықтарды, машиналарды және нысандарды бағалау мен сараптау."
    ],
    "russia-fire-safety": [
      "Өрт қауіпсіздігі сертификаттауы",
      "Өнімдер мен жабдықтардың өрт қауіпсіздігі талаптарына сәйкестігін бағалау және сертификаттау."
    ],
    "russia-metrology": [
      "Өлшем құралдарының түрін бекіту",
      "Ресейдің метрологиялық ережелері бойынша өлшем құралдарының түрін бекіту және тіркеу бойынша қолдау."
    ],
    "russia-hygiene": [
      "Санитариялық-эпидемиологиялық тіркеу",
      "Санитариялық-эпидемиологиялық бақылаудағы өнімдерді мемлекеттік тіркеу (SGR)."
    ],
    "russia-medical": [
      "Медициналық бұйымдарды тіркеу",
      "Росздравнадзорда медициналық бұйымдарды тіркеуге көмек."
    ]
  },
  "zh": {
    "russia-trcu": [
      "TR CU / EAC",
      "依据EAEU技术法规进行认证和符合性声明注册，使产品可在俄罗斯及EAEU各成员国流通。"
    ],
    "russia-trcu-ex": [
      "TR CU Ex",
      "依据 TR CU 012/2011 对爆炸性环境用设备进行认证。"
    ],
    "russia-gost-r": [
      "GOST R",
      "俄罗斯国家标准体系认证，包括 TR CU 范围以外产品的自愿认证。"
    ],
    "kazakhstan-gost-k": [
      "GOST K",
      "对适用产品依据哈萨克斯坦国家标准体系进行认证。"
    ],
    "cemark": [
      "CE标志咨询",
      "确定适用的欧盟指令和法规（机械法规、EMC、LVD、RoHS等）以及各产品线的CE标志路线图。"
    ],
    "eu-technical-file": [
      "技术文件与EU DoC",
      "指导按各项法规的正确格式和内容编制技术文件（Technical File）和欧盟符合性声明。"
    ],
    "ccc": [
      "CCC认证咨询",
      "按CCC目录审查产品，指导文件准备、型式试验及工厂检查准备。"
    ],
    "india-bis-isi": [
      "BIS咨询——ISI标志",
      "质量控制令（QCO）范围内的产品：指导文件、测试及工厂审核准备。"
    ],
    "india-bis-crs": [
      "BIS咨询——CRS注册",
      "电子和IT产品：指导在BIS认可实验室测试及注册。"
    ],
    "vietnam-lotrinh": [
      "技术法规符合性认证",
      "为国内生产和进口产品提供QCVN符合性认证与声明咨询，采用正确的评定方式。"
    ],
    "vietnam-lotrinh-hopchuan": [
      "标准符合性认证",
      "在企业需要或法规引用时，提供TCVN/企业标准符合性认证与声明咨询。"
    ],
    "vietnam-cr": [
      "CR合规标志",
      "依据第14/2026/TT-BKHCN号通知附录I，就CR标志的使用条件和程序、形状及标示位置提供咨询。"
    ],
    "russia-ise": [
      "工业安全评审",
      "对受工业安全监管的设备、机械和设施进行评估与安全评审。"
    ],
    "russia-fire-safety": [
      "消防安全认证",
      "对产品和设备进行消防安全要求符合性评估与认证。"
    ],
    "russia-metrology": [
      "计量器具型式批准",
      "协助依据俄罗斯计量法规办理计量器具型式批准和注册。"
    ],
    "russia-hygiene": [
      "卫生防疫注册",
      "对受卫生防疫监管的产品进行国家注册（SGR）。"
    ],
    "russia-medical": [
      "医疗器械注册",
      "协助在俄罗斯联邦卫生监督局（Roszdravnadzor）办理医疗器械注册。"
    ]
  },
  "ja": {
    "russia-trcu": [
      "TR CU / EAC",
      "EAEU技術規則に基づく認証と適合宣言の登録により、ロシアおよびEAEU加盟国での流通を可能にします。"
    ],
    "russia-trcu-ex": [
      "TR CU Ex",
      "TR CU 012/2011に基づく爆発性雰囲気で使用する機器の認証。"
    ],
    "russia-gost-r": [
      "GOST R",
      "TR CUの対象外製品の任意認証を含む、ロシア国家規格体系の認証。"
    ],
    "kazakhstan-gost-k": [
      "GOST K",
      "対象製品に対するカザフスタン国家規格体系の認証。"
    ],
    "cemark": [
      "CEマーキング・コンサルティング",
      "製品ラインごとに適用されるEU指令・規則（機械規則、EMC、LVD、RoHSなど）とCEマーキングのロードマップを特定します。"
    ],
    "eu-technical-file": [
      "技術文書とEU DoC",
      "法令ごとに正しい書式と内容で技術文書（Technical File）とEU適合宣言書を作成できるよう指導します。"
    ],
    "ccc": [
      "CCC認証コンサルティング",
      "CCC目録に基づく製品の確認、書類案内、型式試験、工場審査の準備。"
    ],
    "india-bis-isi": [
      "BISコンサルティング – ISIマーク",
      "品質管理令（QCO）対象製品：書類、試験、工場審査準備の案内。"
    ],
    "india-bis-crs": [
      "BISコンサルティング – CRS登録",
      "電子・IT製品：BIS認定試験所での試験と登録の案内。"
    ],
    "vietnam-lotrinh": [
      "適合性認証（技術規則）",
      "国内生産品および輸入品のQCVN適合性認証・適合性公表について、正しい評価方式に基づき助言します。"
    ],
    "vietnam-lotrinh-hopchuan": [
      "適合性認証（規格）",
      "企業が必要とする場合や法令で引用される場合に、TCVN／企業規格への適合性認証・公表について助言します。"
    ],
    "vietnam-cr": [
      "CRマーク",
      "通達14/2026/TT-BKHCN付録Iに基づくCRマークの使用条件・手続き、形状および表示位置について助言します。"
    ],
    "russia-ise": [
      "産業安全審査",
      "産業安全規制の対象となる設備、機械、施設の安全評価と審査。"
    ],
    "russia-fire-safety": [
      "消防安全認証",
      "製品・設備の消防安全要件への適合性評価と認証。"
    ],
    "russia-metrology": [
      "計量器の型式承認",
      "ロシアの計量規則に基づく計量器の型式承認と登録を支援します。"
    ],
    "russia-hygiene": [
      "衛生疫学登録",
      "衛生疫学管理の対象となる製品の国家登録（SGR）。"
    ],
    "russia-medical": [
      "医療機器登録",
      "ロスズドラヴナドゾルでの医療機器登録を支援します。"
    ]
  }
};
