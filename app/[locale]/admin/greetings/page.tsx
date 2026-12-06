import type { Metadata } from "next";
import PostsAdminClient from "../posts/PostsAdminClient";

export const metadata: Metadata = {
  title: "관리자 - Video Chúc Mừng - CERINS",
};

export const dynamic = "force-dynamic";

interface Props {
  params: Promise<{ locale: string }>;
}

export default async function AdminGreetingssPage({ params }: Props) {
  const { locale } = await params;
  const isPrimary = locale === "ko";
  return (
    <div>
      <h2 className="text-lg font-semibold text-gray-800 mb-4">Video Chúc Mừng</h2>
      <PostsAdminClient
        locale={locale}
        isPrimary={isPrimary}
        apiBase="/api/admin/greetings"
        listSlug="greetings"
      />
    </div>
  );
}
