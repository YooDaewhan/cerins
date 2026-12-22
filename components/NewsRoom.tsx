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

/** Ảnh thẻ: ảnh đại diện → ảnh đầu tiên trong bài (giống trang Tin Tức). */
function cardImage(p: Post): string | null {
  if (p.thumbnail) return p.thumbnail;
  const m = p.content?.match(/<img[^>]+src=["']([^"']+)["']/i);
  return m ? m[1] : null;
}

/** 0174 (Brian duyệt 18/12): Tin Tức Mới Nhất trang chủ = hàng thẻ ảnh chạy chậm từ phải sang trái (dừng khi rê chuột),
 *  nền sáng, phủ navy dưới thẻ; khối cao vừa nội dung để footer nằm ngay sau (bỏ khoảng trống). */
export default function NewsRoom({ posts, locale }: NewsRoomProps) {
  const latest = posts.slice(0, 8);
  const t = siteText(locale).news;
  if (latest.length === 0) return null;

  const cards = (dup: boolean) =>
    latest.map((item) => {
      const mk = marketLabel(item.market, locale);
      const img = cardImage(item);
      return (
        <Link
          key={(dup ? "b" : "a") + item.id}
          href={localized(`/news/${item.slug}`, locale)}
          className="nt-card"
          aria-hidden={dup || undefined}
          tabIndex={dup ? -1 : undefined}
        >
          {img && <img src={img} alt={dup ? "" : item.title} loading="lazy" />}
          <div className="nt-ov">
            {mk && <span className={`nt-mk${item.market === "global" ? " g" : ""}`}>{mk}</span>}
            <b>{mk ? stripMarketPrefix(item.title, mk) : item.title}</b>
          </div>
        </Link>
      );
    });

  return (
    <section className="nt">
      <div className="nt-hd">
        <h2>{t.latest}</h2>
        <Link href={localized("/news", locale)} className="nt-more">
          {t.more} ›
        </Link>
      </div>
      <div className="nt-vp">
        <div className="nt-tr">
          {cards(false)}
          {cards(true)}
        </div>
      </div>
    </section>
  );
}
