import type { Metadata } from "next";
import PostsAdminClient from "../posts/PostsAdminClient";
import ConsentsAdminClient from "./ConsentsAdminClient";

export const metadata: Metadata = {
  title: "관리자 - Tuyển Dụng - CERINS",
};

export const dynamic = "force-dynamic";

interface Props {
  params: Promise<{ locale: string }>;
}

export default async function AdminJobssPage({ params }: Props) {
  const { locale } = await params;
  const isPrimary = locale === "ko";
  return (
    <div>
      <h2 className="text-lg font-semibold text-gray-800 mb-4">Tuyển Dụng</h2>
      <PostsAdminClient
        locale={locale}
        isPrimary={isPrimary}
        apiBase="/api/admin/jobs"
        listSlug="jobs"
      />
      {/* 0135: mã đồng ý ứng viên (chỉ dùng cho trang Tuyển Dụng vi/en) */}
      {(locale === "vi" || locale === "en" || isPrimary) && <ConsentsAdminClient />}
    </div>
  );
}
