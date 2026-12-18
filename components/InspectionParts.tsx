import Link from "next/link";
import { getDefaultHeroImage } from "@/src/lib/mockRepository";
import { inspectionText } from "@/src/lib/siteText";
import type { LocaleCode } from "@/src/lib/types";

/** Ảnh dự phòng cho thẻ loại giám định khi trang con chưa có ảnh riêng (side_image). */
export const INSPECTION_CARD_IMAGES: Record<string, string> = {
  "general-inspection": "https://images.unsplash.com/photo-1565793298595-6a879b1d9492?w=900&q=80&auto=format&fit=crop",
  "mandatory-inspection": "/images/hero/inspection-catlai-port.jpg",
  "other-inspection": "https://images.unsplash.com/photo-1486406146926-c627a92ad1ab?w=900&q=80&auto=format&fit=crop",
};

export function allImages(raw?: string | null): string[] {
  return (raw || "")
    .split(/\s*\|\s*|\n+/)
    .map((s) => s.trim())
    .filter(Boolean);
}

export function firstImage(raw?: string | null): string {
  return allImages(raw)[0] ?? "";
}

type Tab = { label: string; href: string; on: boolean };
type Crumb = { label: string; href?: string };

/** Banner trang Giám Định: chữ bên trái trên nền xanh dầu, ảnh bên phải có góc viền cam.
 *  hero_image có nhiều link cách nhau bằng "|" → các ảnh lần lượt đổi qua lại (mờ dần, mỗi ảnh khoảng 6 giây; tối đa 6 ảnh).
 *  Bên dưới: thanh mục (tabs) hoặc dải đường dẫn (crumbs). */
export async function InspectionHero({
  title,
  subtitle,
  lead,
  image,
  tabs,
  crumbs,
}: {
  title: string;
  subtitle?: string;
  lead?: string | null;
  image?: string | null;
  tabs?: Tab[];
  crumbs?: Crumb[];
}) {
  const list = allImages(image);
  const imgs = list.length ? list.slice(0, 6) : [firstImage(await getDefaultHeroImage())];
  // 2 ảnh: giữ kiểu cũ (gd-fade). 3–6 ảnh (0089): ảnh 1 nằm dưới, các ảnh sau lần lượt hiện lên rồi mờ đi.
  const n = imgs.length;
  const T = n * 6;
  const pct = (sec: number) => `${((sec / T) * 100).toFixed(2)}%`;
  const multi =
    n > 2
      ? `@keyframes gdFade${n}{0%,${pct(6)}{opacity:0}${pct(7.5)},${pct(12)}{opacity:1}${pct(13.5)},100%{opacity:0}}`
      : "";
  return (
    <>
      <section className="gd-hero">
        <div className="gd-hero-tx">
          <h1 className="rise-in" style={{ animationDelay: "0.1s" }}>{title}</h1>
          {subtitle && <p className="gd-hero-sub">{subtitle}</p>}
          {lead && <div className="gd-hero-lead" dangerouslySetInnerHTML={{ __html: lead }} />}
        </div>
        <div className="gd-hero-im">
          {multi && <style>{multi}</style>}
          {imgs.map((src, k) => (
            <span
              key={src + k}
              className={k > 0 && n === 2 ? "gd-fade" : undefined}
              style={{
                // Link ảnh kết thúc bằng "#top": giữ phần trên ảnh khi khung rộng (không cắt mất đầu người).
                backgroundImage: `url('${src.replace(/#top$/, "")}')`,
                ...(src.endsWith("#top") ? { backgroundPosition: "center top" } : {}),
                ...(k > 0 && n > 2
                  ? { opacity: 0, animation: `gdFade${n} ${T}s ease-in-out ${(k - 1) * 6}s infinite` }
                  : {}),
              }}
            />
          ))}
          <i />
        </div>
      </section>
      {tabs && (
        <nav className="gd-tabs" aria-label={title}>
          {tabs.map((t) => (
            <Link key={t.href} href={t.href} className={t.on ? "on" : undefined} aria-current={t.on ? "page" : undefined}>
              {t.label}
            </Link>
          ))}
        </nav>
      )}
      {crumbs && (
        <nav className="gd-crumb" aria-label="Breadcrumb">
          <div className="gd-w">
            {crumbs.map((c, k) => (
              <span key={k}>
                {k > 0 && <i>›</i>}
                {c.href ? <Link href={c.href}>{c.label}</Link> : <b>{c.label}</b>}
              </span>
            ))}
          </div>
        </nav>
      )}
    </>
  );
}

/** Lưu đồ dọc 4 bước "Giám Định Diễn Ra Thế Nào". */
export function InspectionProcess({ locale }: { locale: LocaleCode }) {
  const t = inspectionText(locale);
  return (
    <section className="gd-sec">
      <div className="gd-w">
        <span className="gd-eb">{t.process}</span>
        <h2 className="gd-h2">{t.processTitle}</h2>
        <ol className="gd-flow">
          {t.steps.map((s, i) => (
            <li key={s.title}>
              <span className="n">{String(i + 1).padStart(2, "0")}</span>
              <div className="c">
                <h3>{s.title}</h3>
                <p>{s.desc}</p>
              </div>
            </li>
          ))}
        </ol>
      </div>
    </section>
  );
}

/** Nội dung trang chi tiết: mỗi <h2> cùng phần theo sau thành một thẻ có số thứ tự 01, 02… */
export function splitBlocks(html: string): string[] {
  const parts = (html || "").split(/(?=<h2[\s>])/).filter((p) => p.replace(/<[^>]+>/g, "").trim());
  let n = 0;
  return parts.map((p) => {
    if (!/^<h2[\s>]/.test(p)) return p;
    n += 1;
    // 0166: id="phan-N" để menu trỏ thẳng tới từng phần (vd. Đánh Giá Nhà Máy › #phan-1, #phan-2)
    const id = /\sid=/.test(p.slice(0, p.indexOf(">"))) ? "" : ` id="phan-${n}"`;
    return p.replace(/^<h2([^>]*)>/, `<h2$1${id}><span class="gd-num">${String(n).padStart(2, "0")}</span>`);
  });
}
