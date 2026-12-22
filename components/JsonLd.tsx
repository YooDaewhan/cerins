import { SITE_URL } from "@/src/lib/site";
import { SOCIAL_LINKS } from "@/src/lib/social";

// 0208: dữ liệu có cấu trúc (schema.org) cho Google. Chỉ dùng thông tin đang hiện trên web.
export default function JsonLd({ data }: { data: object | object[] }) {
  // "<" → < để chữ trong bài không đóng được thẻ <script>
  const json = JSON.stringify(data).replace(/</g, "\\u003c");
  return <script type="application/ld+json" dangerouslySetInnerHTML={{ __html: json }} />;
}

export const abs = (path: string) => (/^https?:\/\//.test(path) ? path : SITE_URL + (path.startsWith("/") ? path : "/" + path));

// Thông tin ở chân trang: trụ sở Seoul, điện thoại, email chung, Facebook/LinkedIn
export const ORGANIZATION = {
  "@type": "Organization",
  "@id": SITE_URL + "/#organization",
  name: "CERINS",
  url: SITE_URL + "/",
  logo: SITE_URL + "/cerins_logo.png",
  email: "inquiry@cerins.net",
  telephone: "+82 2 337 4611",
  address: { "@type": "PostalAddress", addressLocality: "Seoul", addressCountry: "KR" },
  sameAs: SOCIAL_LINKS.map((l) => l.href).filter(Boolean),
};

export function breadcrumbList(items: { name: string; path?: string }[]) {
  return {
    "@type": "BreadcrumbList",
    itemListElement: items.map((it, i) => ({
      "@type": "ListItem",
      position: i + 1,
      name: it.name,
      ...(it.path ? { item: abs(it.path) } : {}),
    })),
  };
}

export const plainText = (html: string | null | undefined) =>
  (html ?? "")
    .replace(/<(script|style)[\s\S]*?<\/\1>/gi, " ")
    .replace(/<br\s*\/?>|<\/(p|li|h\d|div|tr)>/gi, "\n")
    .replace(/<[^>]+>/g, " ")
    .replace(/&nbsp;/g, " ")
    .replace(/&amp;/g, "&")
    .replace(/&lt;/g, "<")
    .replace(/&gt;/g, ">")
    .replace(/&quot;/g, '"')
    .replace(/&#39;/g, "'")
    .replace(/[ \t]+/g, " ")
    .replace(/\s*\n\s*/g, "\n")
    .trim();
