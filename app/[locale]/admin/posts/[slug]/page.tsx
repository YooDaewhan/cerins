import type { Metadata } from "next";
import { notFound } from "next/navigation";
import PostEditorClient, {
  type PostEditorInitial,
} from "@/components/admin/PostEditorClient";
import { getAdminPostGroup } from "@/src/lib/posts";

export const metadata: Metadata = {
  title: "관리자 - 뉴스 편집 - CERINS",
};

export const dynamic = "force-dynamic";

interface Props {
  params: Promise<{ locale: string; slug: string }>;
}

export default async function AdminPostEditPage({ params }: Props) {
  const { locale, slug } = await params;
  const group = await getAdminPostGroup("news", slug);
  if (!group) notFound();

  const initial: PostEditorInitial = {
    slug: group.slug,
    translations: {},
  };
  for (const [code, t] of Object.entries(group.translations)) {
    if (!t) continue;
    initial.translations[code] = {
      title: t.title,
      summary: t.summary,
      content: t.content,
      author: t.author,
      thumbnail: t.thumbnail,
      is_published: t.is_published,
      is_popup: t.is_popup,
      popup_type: t.popup_type,
      popup_start: t.popup_start,
      popup_end: t.popup_end,
      category: t.category,
      market: t.market,
      published_at: t.published_at,
    };
  }

  const isPrimary = locale === "ko";
  return (
    <PostEditorClient
      locale={locale}
      isPrimary={isPrimary}
      mode="edit"
      initial={initial}
    />
  );
}
