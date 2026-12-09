import type { Metadata } from "next";
import { notFound } from "next/navigation";
import { buildLocalizedPath, getEnabledLocales, getHeroVideo, getPosts } from "@/src/lib/mockRepository";
import { isLocale } from "@/src/lib/i18n";
import type { LocaleCode } from "@/src/lib/types";
import { libraryText } from "@/src/lib/libraryText";
import LibraryClient, { type LibraryVideo } from "@/components/LibraryClient";

interface Props {
  params: Promise<{ locale: string }>;
  searchParams: Promise<{ tab?: string }>;
}

export const dynamic = "force-dynamic";

export async function generateMetadata({ params }: Props): Promise<Metadata> {
  const { locale } = await params;
  if (!isLocale(locale)) return {};
  const t = libraryText(locale as LocaleCode);
  const locales = await getEnabledLocales();
  return {
    title: `${t.title} | CERINS`,
    description: t.intro,
    alternates: { languages: Object.fromEntries(locales.map((l) => [l.code, buildLocalizedPath(l.code, "/library")])) },
  };
}

// 0138: Brian 09/12/2026 – tạm tắt video giới thiệu công ty (đang làm video mới). Đặt lại true để hiện.
const SHOW_INTRO_VIDEO = false;

const isVideo = (u: string) => /\.(mp4|webm|ogg)(\?|$)/i.test(u);

export default async function LibraryPage({ params, searchParams }: Props) {
  const { locale } = await params;
  const { tab } = await searchParams;
  if (!isLocale(locale)) notFound();
  const code = locale as LocaleCode;
  const t = libraryText(code);

  // Video: bài trong mục "Thư Viện" của admin (board media, ô ảnh đại diện = file video).
  // Chưa có bài nào → dùng video đang đặt cho trang chủ.
  const [posts, heroVideo] = await Promise.all([getPosts("media", code).catch(() => []), getHeroVideo()]);
  let videos: LibraryVideo[] = posts
    .filter((p) => p.thumbnail && isVideo(p.thumbnail))
    .map((p) => ({ id: p.slug, src: p.thumbnail as string, title: p.title }));
  if (SHOW_INTRO_VIDEO && videos.length === 0 && heroVideo) videos = [{ id: "intro", src: heroVideo, title: t.introVideo }];

  return (
    <LibraryClient
      locale={code}
      t={t}
      videos={videos}
      initialTab={tab === "docs" ? "docs" : videos.length ? "video" : "docs"}
    />
  );
}
