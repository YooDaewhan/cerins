// Chữ cho trang Thư Viện (/library), Cơ Hội Nghề Nghiệp (/careers) và nút xem video ở banner trang chủ.
import type { LocaleCode } from "@/src/lib/types";

export const CAREERS_EMAIL = "hr@cerins.net";

export interface LibraryText {
  title: string;
  intro: string;
  tabVideo: string;
  tabPhotos: string;
  tabDocs: string;
  introVideo: string; // tiêu đề video trang chủ khi chưa có video nào trong admin
  fullscreen: string;
  watchVideo: string; // nút ở banner trang chủ
  docsLink: string; // link ở trang Giới Thiệu
  careers: string;
  noJobsTitle: string;
  noJobsText: string;
  jobsIntro: string;
  apply: string;
}

const T: Record<string, LibraryText> = {
  vi: {
    title: "Thư Viện",
    intro: "Video, hình ảnh và tài liệu về CERINS.",
    tabVideo: "Video",
    tabPhotos: "Hình Ảnh",
    tabDocs: "Tài Liệu",
    introVideo: "Giới Thiệu CERINS",
    fullscreen: "Xem Toàn Màn Hình",
    watchVideo: "Xem Video Giới Thiệu",
    docsLink: "Hồ sơ năng lực công ty",
    careers: "Cơ Hội Nghề Nghiệp",
    noJobsTitle: "Hiện Chưa Có Vị Trí Tuyển Dụng",
    noJobsText: "Anh/chị quan tâm làm việc tại CERINS có thể gửi CV về địa chỉ email bên dưới.",
    jobsIntro: "Gửi CV về địa chỉ email bên dưới, ghi rõ vị trí ứng tuyển.",
    apply: "Ứng Tuyển",
  },
  en: {
    title: "Library",
    intro: "Videos, photos and documents about CERINS.",
    tabVideo: "Videos",
    tabPhotos: "Photos",
    tabDocs: "Documents",
    introVideo: "Introducing CERINS",
    fullscreen: "Watch Full Screen",
    watchVideo: "Watch Our Video",
    docsLink: "Company profile",
    careers: "Careers",
    noJobsTitle: "No Open Positions At The Moment",
    noJobsText: "If you are interested in working at CERINS, please send your CV to the email address below.",
    jobsIntro: "Send your CV to the email address below, stating the position you are applying for.",
    apply: "Apply",
  },
  ko: {
    title: "자료실",
    intro: "CERINS 동영상, 사진 및 자료.",
    tabVideo: "동영상",
    tabPhotos: "사진",
    tabDocs: "자료",
    introVideo: "CERINS 소개",
    fullscreen: "전체 화면으로 보기",
    watchVideo: "소개 영상 보기",
    docsLink: "회사 소개서",
    careers: "채용",
    noJobsTitle: "현재 채용 중인 포지션이 없습니다",
    noJobsText: "CERINS 입사에 관심이 있으시면 아래 이메일로 이력서를 보내 주십시오.",
    jobsIntro: "지원 포지션을 명시하여 아래 이메일로 이력서를 보내 주십시오.",
    apply: "지원하기",
  },
  zh: {
    title: "资料库",
    intro: "CERINS的视频、图片和资料。",
    tabVideo: "视频",
    tabPhotos: "图片",
    tabDocs: "资料",
    introVideo: "CERINS介绍",
    fullscreen: "全屏观看",
    watchVideo: "观看介绍视频",
    docsLink: "公司简介",
    careers: "招聘",
    noJobsTitle: "目前暂无招聘职位",
    noJobsText: "如有意加入CERINS，请将简历发送至以下邮箱。",
    jobsIntro: "请将简历发送至以下邮箱，并注明应聘职位。",
    apply: "应聘",
  },
  ru: {
    title: "Медиатека",
    intro: "Видео, фотографии и документы о CERINS.",
    tabVideo: "Видео",
    tabPhotos: "Фото",
    tabDocs: "Документы",
    introVideo: "О компании CERINS",
    fullscreen: "Смотреть на весь экран",
    watchVideo: "Смотреть видео о компании",
    docsLink: "Презентация компании",
    careers: "Карьера",
    noJobsTitle: "Сейчас открытых вакансий нет",
    noJobsText: "Если вы хотите работать в CERINS, отправьте резюме на адрес ниже.",
    jobsIntro: "Отправьте резюме на адрес ниже, указав вакансию.",
    apply: "Откликнуться",
  },
  kk: {
    title: "Медиатека",
    intro: "CERINS туралы бейнелер, суреттер және құжаттар.",
    tabVideo: "Бейне",
    tabPhotos: "Суреттер",
    tabDocs: "Құжаттар",
    introVideo: "CERINS туралы",
    fullscreen: "Толық экранда көру",
    watchVideo: "Компания туралы бейнені көру",
    docsLink: "Компания туралы буклет",
    careers: "Мансап",
    noJobsTitle: "Қазір бос орын жоқ",
    noJobsText: "CERINS-те жұмыс істегіңіз келсе, түйіндемеңізді төмендегі мекенжайға жіберіңіз.",
    jobsIntro: "Түйіндемеңізді лауазымды көрсетіп, төмендегі мекенжайға жіберіңіз.",
    apply: "Өтінім беру",
  },
  ja: {
    title: "ライブラリー",
    intro: "CERINSの動画、写真、資料。",
    tabVideo: "動画",
    tabPhotos: "写真",
    tabDocs: "資料",
    introVideo: "CERINSのご紹介",
    fullscreen: "全画面で見る",
    watchVideo: "紹介動画を見る",
    docsLink: "会社案内",
    careers: "採用情報",
    noJobsTitle: "現在募集中の職種はありません",
    noJobsText: "CERINSでの勤務にご関心のある方は、下記のメールアドレスに履歴書をお送りください。",
    jobsIntro: "応募職種を明記のうえ、下記のメールアドレスに履歴書をお送りください。",
    apply: "応募する",
  },
};

// Khối "Luôn tuyển cộng tác viên" ở đầu trang /careers – chỉ VI và EN (Brian 08/12/2026).
// Ngôn ngữ không có ở đây = không hiện khối.
export const COLLAB_PHONE = { zalo: "https://zalo.me/84976355425", whatsapp: "https://wa.me/84976355425", display: "+84 976 355 425" };

export interface CollabText {
  title: string;
  text: string;
  roles: string[];
  contact: string;
}

export const COLLAB_TEXT: Partial<Record<string, CollabText>> = {
  vi: {
    title: "Luôn Tuyển Cộng Tác Viên",
    text: "CERINS luôn tìm kiếm cộng tác viên có kinh nghiệm cho các vị trí dưới đây. Vui lòng liên hệ để trao đổi.",
    roles: [
      "Giám Định Viên Cộng Tác",
      "Chuyên Gia Chứng Nhận Sản Phẩm Cộng Tác",
      "Chuyên Gia Tư Vấn ISO Cộng Tác",
    ],
    contact: "Liên Hệ Trao Đổi",
  },
  en: {
    title: "Always Recruiting Freelance Associates",
    text: "CERINS is always looking for experienced freelance associates for the roles below. Please contact us to discuss.",
    roles: ["Freelance Inspector", "Freelance Product Certification Expert", "Freelance ISO Consultant"],
    contact: "Contact Us To Discuss",
  },
};

export function libraryText(locale: LocaleCode): LibraryText {
  return T[locale] ?? T.en;
}
