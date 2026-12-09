import Link from "next/link";
import type { LocaleCode, Post } from "@/src/lib/types";
import { siteText } from "@/src/lib/siteText";
import { marketLabel, stripMarketPrefix } from "@/src/lib/markets";

const DEFAULT_LOCALE: LocaleCode = "ko";

interface NewsRoomProps {
  posts: Post[];
  locale: LocaleCode;
}

function localized(path: string, locale: LocaleCode): string {
  if (locale === DEFAULT_LOCALE) return path;
  return "/" + locale + path;
}

export default function NewsRoom({ posts, locale }: NewsRoomProps) {
  const latest = posts.slice(0, 4);
  const t = siteText(locale).news;

  return (
    <section className="relative py-20 overflow-hidden">
      <video
        className="absolute inset-0 w-full h-full object-cover"
        src="/videos/news-bg.mp4"
        poster="/videos/news-bg.jpg"
        autoPlay
        muted
        loop
        playsInline
        preload="auto"
        disableRemotePlayback
      />
      <div aria-hidden className="absolute inset-0 bg-black/30" />
      <div className="relative max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
        <div className="reveal flex flex-col sm:flex-row sm:items-end sm:justify-between mb-10 gap-4">
          <div className="flex items-center gap-3">
            <div className="w-8 h-0.5 bg-(--brand)" />
            <h2 className="text-3xl font-bold text-white">{t.latest}</h2>
          </div>
          <Link
            href={localized("/news", locale)}
            className="inline-flex items-center gap-1.5 text-sm font-semibold text-white border border-white/50 rounded px-4 py-2 hover:bg-white hover:text-(--brand) transition"
          >
            {t.more}
            <svg className="w-4 h-4" fill="none" viewBox="0 0 24 24" stroke="currentColor">
              <path strokeLinecap="round" strokeLinejoin="round" strokeWidth={2} d="M9 5l7 7-7 7" />
            </svg>
          </Link>
        </div>

        <div className="divide-y divide-white/15 border-t border-white/15">
          {latest.map((item) => (
            <Link
              key={item.id}
              href={localized(`/news/${item.slug}`, locale)}
              className="reveal flex flex-col sm:flex-row sm:items-center sm:justify-between gap-2 py-5 group"
            >
              <div>
                <h3 className="text-base lg:text-lg font-semibold text-[#f3c969] [text-shadow:0_1px_6px_rgba(0,0,0,.6)] group-hover:text-white group-hover:translate-x-1 transition duration-500 ease-out">
                  {(() => {
                    const mk = marketLabel(item.market, locale);
                    if (!mk) return item.title;
                    return (
                      <>
                        <span className={`news-mk news-mk-dark${item.market === "global" ? " g" : ""}`}>{mk}</span>
                        {stripMarketPrefix(item.title, mk)}
                      </>
                    );
                  })()}
                </h3>
                <p className="text-sm lg:text-[15px] text-white/90 mt-1 [text-shadow:0_1px_6px_rgba(0,0,0,.6)]">{item.summary}</p>
              </div>
              <span className="text-sm text-white/90 flex-shrink-0 [text-shadow:0_1px_6px_rgba(0,0,0,.6)]">{item.published_at}</span>
            </Link>
          ))}
        </div>
      </div>
    </section>
  );
}
