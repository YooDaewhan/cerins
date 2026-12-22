import { NextResponse, type NextRequest } from "next/server";
import { DEFAULT_LOCALE } from "@/src/lib/i18n";
import { locales } from "@/src/mocks/locales";

const NON_DEFAULT_PREFIXES = locales
  .filter((l) => l.is_enabled && l.code !== DEFAULT_LOCALE)
  .map((l) => `/${l.code}`);

function hasLocalePrefix(pathname: string): boolean {
  return NON_DEFAULT_PREFIXES.some(
    (prefix) => pathname === prefix || pathname.startsWith(prefix + "/"),
  );
}

// Standalone pages that live outside the localized [locale] tree.
const STANDALONE_PREFIXES = ["/process", "/photo-report"];

function isStandalone(pathname: string): boolean {
  return STANDALONE_PREFIXES.some(
    (prefix) => pathname === prefix || pathname.startsWith(prefix + "/"),
  );
}

// Trang đã ẩn → chuyển hẳn (301) sang trang thay thế, giữ tiền tố ngôn ngữ. 0133: trang Phương Thức Đánh Giá Sự Phù Hợp (nội dung đã có ở trang Việt Nam).
const MOVED_PAGES: Record<string, string> = {
  "/certification/vietnam/vietnm-cr-methods": "/certification/vietnam",
  // 0162: gỡ dịch vụ thông quan (Brian 17/12) – trang Logistics đã ẩn; Quản Lý Dự Án đổi đường dẫn
  "/services/logistics-customs-brokerage": "/training",
  // 0169: Lập Hồ Sơ Kỹ Thuật thành mục đào tạo (Brian 18/12, tổ chức chứng nhận không tư vấn)
  "/services/documentation": "/training",
  "/services/project-management-custom-brokerage": "/services/project-management",
  // 0166: bỏ CCC, BIS (Brian 18/12) – ẩn trang Trung Quốc, Ấn Độ; Thượng Hải làm giám định, Ấn Độ có giám định bắt buộc (CEC, PSIC)
  "/certification/china": "/inspection",
  "/certification/china/ccc": "/inspection",
  "/certification/indiacerti": "/inspection/mandatory-inspection",
  "/certification/indiacerti/india-bis-isi": "/inspection/mandatory-inspection",
  "/certification/indiacerti/india-bis-crs": "/inspection/mandatory-inspection",
  // 0214 (Brian 22/12): ẩn 3 trang Châu Âu gần như trống
  "/certification/europe/eu-technical-file": "/certification/europe",
  "/certification/europe/eu-notified-body": "/certification/europe",
  "/certification/europe/eu-ce-training": "/training",
};

export function proxy(request: NextRequest) {
  const { pathname } = request.nextUrl;

  const prefix = hasLocalePrefix(pathname) ? "/" + pathname.split("/")[1] : "";
  const moved = MOVED_PAGES[pathname.slice(prefix.length).replace(/\/$/, "")];
  if (moved) {
    const to = request.nextUrl.clone();
    to.pathname = prefix + moved;
    return NextResponse.redirect(to, 301);
  }

  // Ngôn ngữ trang -> header x-locale, để layout gốc ghi <html lang="..">
  const headers = new Headers(request.headers);
  const seg = pathname.split("/")[1] ?? "";
  headers.set("x-locale", hasLocalePrefix(pathname) ? seg : DEFAULT_LOCALE);
  // 0205: đường dẫn đang xem (trước khi rewrite /about → /ko/about) → layout gốc ghi <link rel="canonical">
  headers.set("x-pathname", pathname);

  if (hasLocalePrefix(pathname) || isStandalone(pathname)) {
    return NextResponse.next({ request: { headers } });
  }

  // Rewrite "/about" → "/ko/about" (URL bar keeps "/about").
  const rewritten = pathname === "/" ? `/${DEFAULT_LOCALE}` : `/${DEFAULT_LOCALE}${pathname}`;
  const url = request.nextUrl.clone();
  url.pathname = rewritten;
  return NextResponse.rewrite(url, { request: { headers } });
}

export const config = {
  // Run on all paths except Next internals, the API folder, and any path with
  // a file extension (favicon, robots.txt, sitemap.xml, images, etc.).
  matcher: ["/((?!_next/|api/|.*\\..*).*)"],
};
