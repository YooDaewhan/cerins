// Official CERINS social pages shown in the top bar (and footer).
// Leave a link empty ("") to hide its icon. CERINS has no YouTube channel.
export const SOCIAL_LINKS: { key: "facebook" | "linkedin" | "youtube"; label: string; href: string }[] = [
  { key: "facebook", label: "Facebook", href: "https://www.facebook.com/profile.php?id=61590936615208" },
  { key: "linkedin", label: "LinkedIn", href: "https://www.linkedin.com/company/cerins/" },
];

// Floating chat buttons per language (icon only, no text).
// vi → Zalo + WhatsApp (Vietnam number) · en → WhatsApp (India number) · zh → WeChat · other languages → none.
export type ChatKind = "zalo" | "whatsapp" | "wechat";
export type ChatContact = { kind: ChatKind; phone: string; display: string };
const VN_PHONE = { phone: "84976355425", display: "+84 976 355 425" };
export const CHAT_CONTACTS: Partial<Record<string, ChatContact[]>> = {
  vi: [{ kind: "zalo", ...VN_PHONE }, { kind: "whatsapp", ...VN_PHONE }],
  en: [{ kind: "whatsapp", phone: "919033790007", display: "+91 90337 90007" }],
  zh: [{ kind: "wechat", phone: "8613661868430", display: "+86 136 6186 8430" }],
};

// Tiêu đề "Kết Nối Cùng CERINS" ở chân trang. Ngôn ngữ không có ở đây (zh, ru) = ẩn Facebook/LinkedIn
// vì hai mạng này bị chặn ở Trung Quốc và Nga.
export const SOCIAL_CONNECT_LABEL: Partial<Record<string, string>> = {
  vi: "Kết Nối Cùng CERINS",
  en: "Connect With CERINS",
  ko: "CERINS와 소통하기",
  kk: "CERINS әлеуметтік желілерде",
  ja: "CERINSとつながる",
};
