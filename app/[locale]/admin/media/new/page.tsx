import type { Metadata } from "next";
import PostEditorClient from "@/components/admin/PostEditorClient";

export const metadata: Metadata = {
  title: "관리자 - Thư Viện (Video) - CERINS",
};

export const dynamic = "force-dynamic";

interface Props {
  params: Promise<{ locale: string }>;
}

export default async function AdminMediasNewPage({ params }: Props) {
  const { locale } = await params;
  const isPrimary = locale === "ko";
  return (
    <PostEditorClient
      locale={locale}
      isPrimary={isPrimary}
      mode="new"
      apiBase="/api/admin/media"
      listSlug="media"
      noun="Video"
      thumbAccept="video/mp4,video/webm"
      thumbLabel="File video (mp4) – Tải lên hoặc dán link"
    />
  );
}
