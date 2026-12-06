import Link from "next/link";
import { getDefaultHeroImage } from "@/src/lib/mockRepository";
import { inspectionText } from "@/src/lib/siteText";
import type { LocaleCode } from "@/src/lib/types";

/** Ảnh dự phòng cho thẻ loại giám định khi trang con chưa có ảnh (hero_image). */
export const INSPECTION_CARD_IMAGES: Record<string, string> = {
  "general-inspection": "https://images.unsplash.com/photo-1565793298595-6a879b1d9492?w=900&q=80&auto=format&fit=crop",
  "mandatory-inspection": "https://images.unsplash.com/photo-1494412574643-ff11b0a5c1c3?w=900&q=80&auto=format&fit=crop",
  "other-inspection": "https://images.unsplash.com/photo-1486406146926-c627a92ad1ab?w=900&q=80&auto=format&fit=crop",
};

export function firstImage(raw?: string | null): string {
  return (raw || "").split(/\s*\|\s*|\n+/).map((s) => s.trim()).filter(Boolean)[0] ?? "";
}

type Tab = { label: string; href: string; on: boolean };

/** Banner trang Giám Định: chữ bên trái trên nền xanh dầu, ảnh bên phải có góc viền cam; thanh mục bên dưới. */
export async function InspectionHero({
  title,
  subtitle,
  lead,
  image,
  tabs,
}: {
  title: string;
  subtitle?: string;
  lead?: string | null;
  image?: string | null;
  tabs: Tab[];
}) {
  const bg = firstImage(image) || firstImage(await getDefaultHeroImage());
  return (
    <>
      <section className="gd-hero">
        <div className="gd-hero-tx">
          <h1 className="rise-in" style={{ animationDelay: "0.1s" }}>{title}</h1>
          {subtitle && <p className="gd-hero-sub">{subtitle}</p>}
          {lead && <div className="gd-hero-lead" dangerouslySetInnerHTML={{ __html: lead }} />}
        </div>
        <div className="gd-hero-im" style={{ backgroundImage: `url('${bg}')` }}>
          <i />
        </div>
      </section>
      <nav className="gd-tabs" aria-label={title}>
        {tabs.map((t) => (
          <Link key={t.href} href={t.href} className={t.on ? "on" : undefined} aria-current={t.on ? "page" : undefined}>
            {t.label}
          </Link>
        ))}
      </nav>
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
