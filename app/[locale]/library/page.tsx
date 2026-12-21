import type { Metadata } from "next";
import { notFound } from "next/navigation";
import { buildLocalizedPath, getEnabledLocales, getPosts } from "@/src/lib/mockRepository";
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
// 0157: Brian 15/12/2026 – bật lại với video giới thiệu mới theo ngôn ngữ (file chép thẳng lên server, không nằm trong git).
const SHOW_INTRO_VIDEO = true;

// 0157: video giới thiệu theo ngôn ngữ. 0194: bản mới từ Dropbox "Video/Final" (Brian 21/12) cho VI/KO/RU/KK/ZH/JA
// (tên mới intro-2026b-* để trình duyệt không dùng bản cũ trong bộ nhớ đệm); EN chưa có bản mới → giữ bản 0157.
const INTRO_VIDEO: Record<LocaleCode, string> = {
  vi: "/uploads/intro-2026b-vi.mp4",
  en: "/uploads/intro-2026-en.mp4",
  ko: "/uploads/intro-2026b-ko.mp4",
  ru: "/uploads/intro-2026b-ru.mp4",
  kk: "/uploads/intro-2026b-kk.mp4",
  zh: "/uploads/intro-2026b-zh.mp4",
  ja: "/uploads/intro-2026b-ja.mp4",
};

const isVideo = (u: string) => /\.(mp4|webm|ogg)(\?|$)/i.test(u);

export default async function LibraryPage({ params, searchParams }: Props) {
  const { locale } = await params;
  const { tab } = await searchParams;
  if (!isLocale(locale)) notFound();
  const code = locale as LocaleCode;
  const t = libraryText(code);

  // Video: bài trong mục "Thư Viện" của admin (board media, ô ảnh đại diện = file video).
  // Chưa có bài nào → dùng video giới thiệu theo ngôn ngữ (INTRO_VIDEO).
  const posts = await getPosts("media", code).catch(() => []);
  let videos: LibraryVideo[] = posts
    .filter((p) => p.thumbnail && isVideo(p.thumbnail))
    .map((p) => ({ id: p.slug, src: p.thumbnail as string, title: p.title }));
  if (SHOW_INTRO_VIDEO && videos.length === 0 && INTRO_VIDEO[code]) videos = [{ id: "intro", src: INTRO_VIDEO[code], title: t.introVideo }];

  return (
    <LibraryClient
      locale={code}
      t={t}
      videos={videos}
      initialTab={tab === "docs" ? "docs" : videos.length ? "video" : "docs"}
    />
  );
}
