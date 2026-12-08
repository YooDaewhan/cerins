import { getDefaultHeroImage } from "@/src/lib/mockRepository";
import HeroSlides from "./HeroSlides";

// Đặt true nếu muốn hiện lại dòng chữ nhỏ trên tiêu đề banner.
const SHOW_BREADCRUMB = false;

interface PageHeroProps {
  title: string;
  subtitle?: string;
  breadcrumb?: string;
  image?: string | null;
  /** Show the title in capitals (certification country pages) */
  upper?: boolean;
  /** Banner lớn, chữ căn giữa (trang nước dạng landing) */
  large?: boolean;
  /** Chỉ hiện tiêu đề: bỏ chữ nhỏ phía trên và dòng phụ (trang Giới Thiệu, 0097) */
  plain?: boolean;
  /** Banner cao hơn, giữ chữ nhỏ và dòng phụ (trang Hỗ Trợ: Hỏi Đáp, Tra Cứu, Khiếu Nại – 0114) */
  tall?: boolean;
}

export default async function PageHero({ title, subtitle: sub, breadcrumb: crumb, image, upper, large, plain, tall }: PageHeroProps) {
  const subtitle = plain ? undefined : sub;
  // 0125: Brian 07–08/12/2026 – bỏ dòng chữ nhỏ trên tiêu đề banner ở mọi trang con.
  const breadcrumb: string | undefined = SHOW_BREADCRUMB && !plain ? crumb : undefined;
  const bg = image && image.length > 0 ? image : await getDefaultHeroImage();
  // Several images separated by "|" (or new lines) = sliding banner.
  const slides = bg.split(/\s*\|\s*|\n+/).map((s) => s.trim()).filter(Boolean);

  if (large) {
    return (
      <div className="cl-hero relative flex items-center justify-center overflow-hidden text-center">
        {slides.length > 1 ? (
          <HeroSlides images={slides} />
        ) : (
          <div
            className="hero-zoom absolute inset-0 bg-cover"
            style={{ backgroundImage: `url('${slides[0] ?? bg}')`, backgroundPosition: "center 55%" }}
          />
        )}
        <div className="absolute inset-0 bg-[#0a1f44]/50" />
        <div className="relative z-10 px-4">
          <h1
            className={`rise-in text-4xl sm:text-5xl lg:text-[56px] font-extrabold text-white${upper ? " uppercase tracking-wide" : ""}`}
            style={{ animationDelay: "0.15s", textShadow: "0 2px 12px rgba(0,0,0,.35)" }}
          >
            {title}
          </h1>
          {subtitle && (
            <p className="rise-in mt-3 text-base sm:text-xl text-white/95" style={{ animationDelay: "0.3s" }}>
              {subtitle}
            </p>
          )}
        </div>
      </div>
    );
  }

  return (
    <div
      className="relative flex items-center overflow-hidden"
      // 0099: trang Giới Thiệu (plain) cao hơn để ảnh banner rõ hơn.
      style={plain || tall ? { height: tall ? "clamp(240px, 38vh, 380px)" : "clamp(220px, 34vh, 340px)" } : { height: "20vh", minHeight: "140px" }}
    >
      {slides.length > 1 ? (
        <HeroSlides images={slides} />
      ) : (
        <div
          className="hero-zoom absolute inset-0 bg-cover bg-center"
          style={{ backgroundImage: `url('${slides[0] ?? bg}')` }}
        />
      )}
      {slides.length > 1 ? (
        // Sliding photos: soft dark shadow on the left only, so the photos keep their own colours.
        <div className="absolute inset-0 bg-gradient-to-r from-black/45 via-black/15 to-transparent" />
      ) : (
        // 0097: lớp phủ xanh navy thay cho màu hồng thương hiệu.
        <div className="absolute inset-0" style={{ background: "linear-gradient(90deg, rgba(10,31,68,.88), rgba(10,31,68,.55) 45%, rgba(10,31,68,.12))" }} />
      )}

      <div className="relative z-10 max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 w-full">
        {breadcrumb && (
          <p className="rise-in text-xs text-(--brand) tracking-widest uppercase font-bold mb-2 flex items-center gap-2">
            <span className="line-grow w-5 h-0.5 bg-(--brand) inline-block" style={{ animationDelay: "0.3s" }} />
            {breadcrumb}
          </p>
        )}
        <h1 style={{ animationDelay: "0.15s", textShadow: slides.length > 1 ? "0 2px 10px rgba(0,0,0,.45)" : undefined }} className={`rise-in text-2xl sm:text-3xl lg:text-4xl font-bold text-white${upper ? " uppercase tracking-wide" : ""}`}>{title}</h1>
        {subtitle && <p className={`rise-in mt-2 ${upper ? "text-base sm:text-lg" : "text-sm"} ${slides.length > 1 ? "text-white/95" : "text-gray-300"}`} style={{ animationDelay: "0.3s", textShadow: slides.length > 1 ? "0 1px 6px rgba(0,0,0,.5)" : undefined }}>{subtitle}</p>}
      </div>
    </div>
  );
}
